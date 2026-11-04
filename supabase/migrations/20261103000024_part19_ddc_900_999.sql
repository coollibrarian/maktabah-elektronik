-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [915.98521104 … 923.5598] (Bagian 19 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98521104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98521104',
            'Perjalanan Wisata di Buru',
            NULL,
            '915.98521104 Perjalanan Wisata di Buru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985211' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Namlea, Air Buaya, Waeapo, Waplau, Batabual, Lolong Guba, Waelata, Fena Leisela, Teluk Kaiely,"},{"type":"note","text":"Lilialy"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":155,"raw_title":"915.98521104 Perjalanan Wisata di Buru"}]'::jsonb,
            155,
            'Begitu juga tempat wisata/pariwisata Namlea, Air Buaya, Waeapo, Waplau, Batabual, Lolong Guba, Waelata, Fena Leisela, Teluk Kaiely,
Lilialy'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98521204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98521204',
            'Perjalanan Wisata di Buru Selatan',
            NULL,
            '915.98521204 Perjalanan Wisata di Buru Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985212' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Namrole, Waesama, Ambalau, Kepala Madan, Leksula, Fena Fafan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":155,"raw_title":"915.98521204 Perjalanan Wisata di Buru Selatan"}]'::jsonb,
            155,
            'Begitu juga tempat wisata/pariwisata Namrole, Waesama, Ambalau, Kepala Madan, Leksula, Fena Fafan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98522104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98522104',
            'Perjalanan Wisata di Seram Bagian Barat',
            NULL,
            '915.98522104 Perjalanan Wisata di Seram Bagian Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kairatu, Seram Barat, Taniwel, Huamual Belakang, Amalatu, Inamosol, Kairatu Barat, Huamual,"},{"type":"note","text":"Kepulauan Manipa, Taniwel Timur, Elpaputih"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":155,"raw_title":"915.98522104 Perjalanan Wisata di Seram Bagian Barat"}]'::jsonb,
            155,
            'Begitu juga tempat wisata/pariwisata Kairatu, Seram Barat, Taniwel, Huamual Belakang, Amalatu, Inamosol, Kairatu Barat, Huamual,
Kepulauan Manipa, Taniwel Timur, Elpaputih'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98522204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98522204',
            'Perjalanan Wisata di Ambon',
            NULL,
            '915.98522204 Perjalanan Wisata di Ambon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Nusaniwe, Sirimau, Baguala, Teluk Ambon, Leitimur Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":155,"raw_title":"915.98522204 Perjalanan Wisata di Ambon"}]'::jsonb,
            155,
            'Begitu juga tempat wisata/pariwisata Nusaniwe, Sirimau, Baguala, Teluk Ambon, Leitimur Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98522304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98522304',
            'Perjalanan Wisata di Maluku Tengah',
            NULL,
            '915.98522304 Perjalanan Wisata di Maluku Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985223' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Amahai, Teon Nila Serua, Seram Utara, Banda, Tehoru, Saparua, Pulau Haruku, Salahutu, Leihitu,"},{"type":"note","text":"Nusa Laut, Kota Masohi, Seram Utara Barat, Teluk Elpaputih, Leihitu Barat, Telutih, Seram Utara Timur Seti, Seram Utara Timur Kobi,"},{"type":"note","text":"Saparua Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":155,"raw_title":"915.98522304 Perjalanan Wisata di Maluku Tengah"}]'::jsonb,
            155,
            'Begitu juga tempat wisata/pariwisata Amahai, Teon Nila Serua, Seram Utara, Banda, Tehoru, Saparua, Pulau Haruku, Salahutu, Leihitu,
Nusa Laut, Kota Masohi, Seram Utara Barat, Teluk Elpaputih, Leihitu Barat, Telutih, Seram Utara Timur Seti, Seram Utara Timur Kobi,
Saparua Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98522404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98522404',
            'Perjalanan Wisata di Seram Bagian Timur',
            NULL,
            '915.98522404 Perjalanan Wisata di Seram Bagian Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bula, Seram Timur, Werinama, Pulau Gorong, Wakate, Tutuk Tolu, Siwalalat, Kilmury, Pulau"},{"type":"note","text":"Panjang, Teor, Gorom Timur, Bula Barat, Kian Darat, Siriatun Wida Timur, Teluk Waru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":155,"raw_title":"915.98522404 Perjalanan Wisata di Seram Bagian Timur"}]'::jsonb,
            155,
            'Begitu juga tempat wisata/pariwisata Bula, Seram Timur, Werinama, Pulau Gorong, Wakate, Tutuk Tolu, Siwalalat, Kilmury, Pulau
Panjang, Teor, Gorom Timur, Bula Barat, Kian Darat, Siriatun Wida Timur, Teluk Waru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98523104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98523104',
            'Perjalanan Wisata di Maluku Barat Daya',
            NULL,
            '915.98523104 Perjalanan Wisata di Maluku Barat Daya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Moa Lakor, Damer, Mndona Hiera, Pulau-Pulau Babar, Pulau-Pulau Babar Timur, Wetar, Pulau-"},{"type":"note","text":"pulau Terselatan, Pulau Leti, Pulau Masela, Dawelor Dawera, Pulau Wetang, Pulau Lakor, Wetar Utara, Wetar Barat, Wetar Timur,"},{"type":"note","text":"Kepulauan Romang, Kisar Utama"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":156,"raw_title":"915.98523104 Perjalanan Wisata di Maluku Barat Daya"}]'::jsonb,
            156,
            'Begitu juga tempat wisata/pariwisata Moa Lakor, Damer, Mndona Hiera, Pulau-Pulau Babar, Pulau-Pulau Babar Timur, Wetar, Pulau-
pulau Terselatan, Pulau Leti, Pulau Masela, Dawelor Dawera, Pulau Wetang, Pulau Lakor, Wetar Utara, Wetar Barat, Wetar Timur,
Kepulauan Romang, Kisar Utama'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98523204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98523204',
            'Perjalanan Wisata di Maluku Tenggara Barat',
            NULL,
            '915.98523204 Perjalanan Wisata di Maluku Tenggara Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tanimbar Selatan, Selaru, Wer Tamrian, Wer Maktian, Tanimbar Utara, Yaru, Wuar Labobar,"},{"type":"note","text":"Kormomolin, Nirunmas, Molu Maru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":156,"raw_title":"915.98523204 Perjalanan Wisata di Maluku Tenggara Barat"}]'::jsonb,
            156,
            'Begitu juga tempat wisata/pariwisata Tanimbar Selatan, Selaru, Wer Tamrian, Wer Maktian, Tanimbar Utara, Yaru, Wuar Labobar,
Kormomolin, Nirunmas, Molu Maru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98524104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98524104',
            'Perjalanan Wisata di Maluku Tenggara',
            NULL,
            '915.98524104 Perjalanan Wisata di Maluku Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kei Kecil, Kei Besar, Kei Besar Selatan, Kei Besar Utara Timur, Kei Kecil Timur, Kei Kecil Barat,"},{"type":"note","text":"Manyeuw, Hoat Sorbay, Kei Besar Utara Barat, Kei Besar Selatan Barat, Kei Kecil Timur Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":156,"raw_title":"915.98524104 Perjalanan Wisata di Maluku Tenggara"}]'::jsonb,
            156,
            'Begitu juga tempat wisata/pariwisata Kei Kecil, Kei Besar, Kei Besar Selatan, Kei Besar Utara Timur, Kei Kecil Timur, Kei Kecil Barat,
Manyeuw, Hoat Sorbay, Kei Besar Utara Barat, Kei Besar Selatan Barat, Kei Kecil Timur Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98524204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98524204',
            'Perjalanan Wisata di Tual',
            NULL,
            '915.98524204 Perjalanan Wisata di Tual',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pulau Dullah Utara, Pulau Dullah Selatan, Tayando Tam, Pulau-Pulau Kur, Kur Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":156,"raw_title":"915.98524204 Perjalanan Wisata di Tual"}]'::jsonb,
            156,
            'Begitu juga tempat wisata/pariwisata Pulau Dullah Utara, Pulau Dullah Selatan, Tayando Tam, Pulau-Pulau Kur, Kur Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98524304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98524304',
            'Perjalanan Wisata di Kepulauan Aru',
            NULL,
            '915.98524304 Perjalanan Wisata di Kepulauan Aru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pulau-Pulau Aru, Aru Selatan, Aru Tengah, Aru Utara, Aru Utara Timur Batuley, Sir-Sir, Aru Tengah"},{"type":"note","text":"Timur, Aru Tengah Selatan, Aru Selatan Timur, Aru Selatan Utara"},{"type":"note","text":"Geografi Maluku Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":156,"raw_title":"915.98524304 Perjalanan Wisata di Kepulauan Aru"}]'::jsonb,
            156,
            'Begitu juga tempat wisata/pariwisata Pulau-Pulau Aru, Aru Selatan, Aru Tengah, Aru Utara, Aru Utara Timur Batuley, Sir-Sir, Aru Tengah
Timur, Aru Tengah Selatan, Aru Selatan Timur, Aru Selatan Utara
Geografi Maluku Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98541104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98541104',
            'Perjalanan Wisata di Kepulauan Sula',
            NULL,
            '915.98541104 Perjalanan Wisata di Kepulauan Sula',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985411' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mangoli Timur, Sanana, Sulabesi Barat, Mangoli Barat, Sulabesi Tengah, Sulabesi Timur, Sulabesi"},{"type":"note","text":"Selatan, Mangoli Utara Timur, Mangoli Tengah, Mangoli Selatan, Mangoli Utara, Taliabu Timur, Taliabu Selatan, Sanana Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":159,"raw_title":"915.98541104 Perjalanan Wisata di Kepulauan Sula"}]'::jsonb,
            159,
            'Begitu juga tempat wisata/pariwisata Mangoli Timur, Sanana, Sulabesi Barat, Mangoli Barat, Sulabesi Tengah, Sulabesi Timur, Sulabesi
Selatan, Mangoli Utara Timur, Mangoli Tengah, Mangoli Selatan, Mangoli Utara, Taliabu Timur, Taliabu Selatan, Sanana Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98541204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98541204',
            'Perjalanan Wisata di Pulau Taliabu',
            NULL,
            '915.98541204 Perjalanan Wisata di Pulau Taliabu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985412' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Taliabu Barat, Taliabu Barat Laut, Lede, Taliabu Utara, Taliabu Timur Selatan, Taliabu, Tabona"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":159,"raw_title":"915.98541204 Perjalanan Wisata di Pulau Taliabu"}]'::jsonb,
            159,
            'Begitu juga tempat wisata/pariwisata Taliabu Barat, Taliabu Barat Laut, Lede, Taliabu Utara, Taliabu Timur Selatan, Taliabu, Tabona'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98542104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98542104',
            'Perjalanan Wisata di Halmahera Selatan',
            NULL,
            '915.98542104 Perjalanan Wisata di Halmahera Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985421' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pulau Makian, Kayoa, Gane Timur, Gane Barat, Obi Selatan, Obi, Bacan Timur, Bacan, Bacan"},{"type":"note","text":"Barat, Makian Barat, Kayoa Barat, Kayoa Selatan, Kayoa Utara, Bacan Barat Utara, Kasiruta Barat, Kasiruta Timur, Bacan Selatan,"},{"type":"note","text":"Kepulauan Botanglomang, Mandioli Selatan, Mandioli Utara, Bacan Timur Selatan, Bacan Timur Tengah, Gane Barat Selatan, Gane"},{"type":"note","text":"Barat Utara, Kepulauan Jorongga, Gane Timur Selatan, Gane Timur Tengah, Obi Barat, Obi Timur, Obi Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":159,"raw_title":"915.98542104 Perjalanan Wisata di Halmahera Selatan"}]'::jsonb,
            159,
            'Begitu juga tempat wisata/pariwisata Pulau Makian, Kayoa, Gane Timur, Gane Barat, Obi Selatan, Obi, Bacan Timur, Bacan, Bacan
Barat, Makian Barat, Kayoa Barat, Kayoa Selatan, Kayoa Utara, Bacan Barat Utara, Kasiruta Barat, Kasiruta Timur, Bacan Selatan,
Kepulauan Botanglomang, Mandioli Selatan, Mandioli Utara, Bacan Timur Selatan, Bacan Timur Tengah, Gane Barat Selatan, Gane
Barat Utara, Kepulauan Jorongga, Gane Timur Selatan, Gane Timur Tengah, Obi Barat, Obi Timur, Obi Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98542204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98542204',
            'Perjalanan Wisata di Tidore',
            NULL,
            '915.98542204 Perjalanan Wisata di Tidore',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985422' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tidore, Oba Utara, Oba, Tidore Selatan, Tidore Utara, Oba Tengah, Oba Selatan, Tidore Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":159,"raw_title":"915.98542204 Perjalanan Wisata di Tidore"}]'::jsonb,
            159,
            'Begitu juga tempat wisata/pariwisata Tidore, Oba Utara, Oba, Tidore Selatan, Tidore Utara, Oba Tengah, Oba Selatan, Tidore Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98542304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98542304',
            'Perjalanan Wisata di Ternate',
            NULL,
            '915.98542304 Perjalanan Wisata di Ternate',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985423' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pulau Ternate, Kota Ternate Selatan, Kota Ternate Utara, Pulau Moti, Pulau Batang Dua, Kota"},{"type":"note","text":"Ternate Tengah, Pulau Hiri"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":159,"raw_title":"915.98542304 Perjalanan Wisata di Ternate"}]'::jsonb,
            159,
            'Begitu juga tempat wisata/pariwisata Pulau Ternate, Kota Ternate Selatan, Kota Ternate Utara, Pulau Moti, Pulau Batang Dua, Kota
Ternate Tengah, Pulau Hiri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98543104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98543104',
            'Perjalanan Wisata di Halmahera Timur',
            NULL,
            '915.98543104 Perjalanan Wisata di Halmahera Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985431' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wasile, Maba, Maba Selatan, Wasile Selatan, Wasile Tengah, Wasile Utara, Wasile Timur, Maba"},{"type":"note","text":"Tengah, Maba Utara, Kota Maba"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":160,"raw_title":"915.98543104 Perjalanan Wisata di Halmahera Timur"}]'::jsonb,
            160,
            'Begitu juga tempat wisata/pariwisata Wasile, Maba, Maba Selatan, Wasile Selatan, Wasile Tengah, Wasile Utara, Wasile Timur, Maba
Tengah, Maba Utara, Kota Maba'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98543204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98543204',
            'Perjalanan Wisata di Halmahera Tengah',
            NULL,
            '915.98543204 Perjalanan Wisata di Halmahera Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985432' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Weda, Patani, Pulau Gebe, Weda Utara, Weda Selatan, Patani Utara, Weda Tengah, Patani Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":160,"raw_title":"915.98543204 Perjalanan Wisata di Halmahera Tengah"}]'::jsonb,
            160,
            'Begitu juga tempat wisata/pariwisata Weda, Patani, Pulau Gebe, Weda Utara, Weda Selatan, Patani Utara, Weda Tengah, Patani Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98544104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98544104',
            'Perjalanan Wisata di Halmahera Barat',
            NULL,
            '915.98544104 Perjalanan Wisata di Halmahera Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985441' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Jailolo, Loloda, Ibu, Sahu, Jailolo Selatan, Jailolo Timur, Ibu Utara, Ibu Selatan, Sahu Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":160,"raw_title":"915.98544104 Perjalanan Wisata di Halmahera Barat"}]'::jsonb,
            160,
            'Begitu juga tempat wisata/pariwisata Jailolo, Loloda, Ibu, Sahu, Jailolo Selatan, Jailolo Timur, Ibu Utara, Ibu Selatan, Sahu Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98544204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98544204',
            'Perjalanan Wisata di Halmahera Utara',
            NULL,
            '915.98544204 Perjalanan Wisata di Halmahera Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985442' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Galela, Tobelo, Tobelo Selatan, Kao, Malifut, Loloda Utara, Tobelo Utara, Tobelo Tengah, Tobelo"},{"type":"note","text":"Timur, Tobelo Barat, Galela Barat, Galela Utara, Galela Selatan, Loloda Kepulauan, Kao Utara, Kao Barat, Kao Teluk"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":160,"raw_title":"915.98544204 Perjalanan Wisata di Halmahera Utara"}]'::jsonb,
            160,
            'Begitu juga tempat wisata/pariwisata Galela, Tobelo, Tobelo Selatan, Kao, Malifut, Loloda Utara, Tobelo Utara, Tobelo Tengah, Tobelo
Timur, Tobelo Barat, Galela Barat, Galela Utara, Galela Selatan, Loloda Kepulauan, Kao Utara, Kao Barat, Kao Teluk'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98544304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98544304',
            'Perjalanan Wisata di Pulau Morotai',
            NULL,
            '915.98544304 Perjalanan Wisata di Pulau Morotai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985443' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Morotai Selatan, Morotai Selatan Barat, Morotai Jaya, Morotai Utara, Morotai Timur"},{"type":"note","text":"Geografi dan Perjalanan Wisata di Kepulauan Nusa Tenggara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":160,"raw_title":"915.98544304 Perjalanan Wisata di Pulau Morotai"}]'::jsonb,
            160,
            'Begitu juga tempat wisata/pariwisata Morotai Selatan, Morotai Selatan Barat, Morotai Jaya, Morotai Utara, Morotai Timur
Geografi dan Perjalanan Wisata di Kepulauan Nusa Tenggara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98621104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98621104',
            'Perjalanan Wisata di Jembrana',
            NULL,
            '915.98621104 Perjalanan Wisata di Jembrana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986211' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Negara, Mendoyo, Pekutatan, Melaya, Jembrana"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":162,"raw_title":"915.98621104 Perjalanan Wisata di Jembrana"}]'::jsonb,
            162,
            'Begitu juga tempat wisata/pariwisata Negara, Mendoyo, Pekutatan, Melaya, Jembrana'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98621204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98621204',
            'Perjalanan Wisata di Buleleng',
            NULL,
            '915.98621204 Perjalanan Wisata di Buleleng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986212' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Gerokgak, Seririt, Busung biu, Banjar, Sukasada, Buleleng, Sawan, Kubutambahan, Tejakula"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":162,"raw_title":"915.98621204 Perjalanan Wisata di Buleleng"}]'::jsonb,
            162,
            'Begitu juga tempat wisata/pariwisata Gerokgak, Seririt, Busung biu, Banjar, Sukasada, Buleleng, Sawan, Kubutambahan, Tejakula'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98622104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98622104',
            'Perjalanan Wisata di Denpasar',
            NULL,
            '915.98622104 Perjalanan Wisata di Denpasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Denpasar Selatan, Denpasar Timur, Denpasar Barat, Denpasar Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":163,"raw_title":"915.98622104 Perjalanan Wisata di Denpasar"}]'::jsonb,
            163,
            'Begitu juga tempat wisata/pariwisata Denpasar Selatan, Denpasar Timur, Denpasar Barat, Denpasar Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98622204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98622204',
            'Perjalanan Wisata di Tabanan',
            NULL,
            '915.98622204 Perjalanan Wisata di Tabanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Selemadeg, Salamadeg Timur, Salemadeg Barat, Kerambitan, Tabanan, Kediri, Marga, Penebel,"},{"type":"note","text":"Baturiti, Pupuan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":163,"raw_title":"915.98622204 Perjalanan Wisata di Tabanan"}]'::jsonb,
            163,
            'Begitu juga tempat wisata/pariwisata Selemadeg, Salamadeg Timur, Salemadeg Barat, Kerambitan, Tabanan, Kediri, Marga, Penebel,
Baturiti, Pupuan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98623104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98623104',
            'Perjalanan Wisata di Badung',
            NULL,
            '915.98623104 Perjalanan Wisata di Badung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kuta, Mengwi, Abiansemal, Petang, KutaSelatan, Kuta Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":163,"raw_title":"915.98623104 Perjalanan Wisata di Badung"}]'::jsonb,
            163,
            'Begitu juga tempat wisata/pariwisata Kuta, Mengwi, Abiansemal, Petang, KutaSelatan, Kuta Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98623204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98623204',
            'Perjalanan Wisata di Gianyar',
            NULL,
            '915.98623204 Perjalanan Wisata di Gianyar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sukawati, Blahbatuh, Gianyar, Tampaksiring, Ubud, Tegalallang, Payangan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":163,"raw_title":"915.98623204 Perjalanan Wisata di Gianyar"}]'::jsonb,
            163,
            'Begitu juga tempat wisata/pariwisata Sukawati, Blahbatuh, Gianyar, Tampaksiring, Ubud, Tegalallang, Payangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98624104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98624104',
            'Perjalanan Wisata di Klungkung',
            NULL,
            '915.98624104 Perjalanan Wisata di Klungkung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Nusa Penida, Banjarangkan, Klungkung, Dawan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":163,"raw_title":"915.98624104 Perjalanan Wisata di Klungkung"}]'::jsonb,
            163,
            'Begitu juga tempat wisata/pariwisata Nusa Penida, Banjarangkan, Klungkung, Dawan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98624204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98624204',
            'Perjalanan Wisata di Karangasem',
            NULL,
            '915.98624204 Perjalanan Wisata di Karangasem',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Rendang, Sidemen, Manggis, Karangasem, Abang, Bebandem, Selat, Kubu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":163,"raw_title":"915.98624204 Perjalanan Wisata di Karangasem"}]'::jsonb,
            163,
            'Begitu juga tempat wisata/pariwisata Rendang, Sidemen, Manggis, Karangasem, Abang, Bebandem, Selat, Kubu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98624304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98624304',
            'Perjalanan Wisata di Bangli',
            NULL,
            '915.98624304 Perjalanan Wisata di Bangli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Susut, Bangli, Tembuku, Kintamani"},{"type":"note","text":"Geografi Nusa Tenggara Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":163,"raw_title":"915.98624304 Perjalanan Wisata di Bangli"}]'::jsonb,
            163,
            'Begitu juga tempat wisata/pariwisata Susut, Bangli, Tembuku, Kintamani
Geografi Nusa Tenggara Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98651104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98651104',
            'Perjalanan Wisata di Mataram',
            NULL,
            '915.98651104 Perjalanan Wisata di Mataram',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986511' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Ampenan, Mataram, Cakranegara, Sekarbela, Selaprang, Sandubaya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":165,"raw_title":"915.98651104 Perjalanan Wisata di Mataram"}]'::jsonb,
            165,
            'Begitu juga tempat wisata/pariwisata Ampenan, Mataram, Cakranegara, Sekarbela, Selaprang, Sandubaya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98651204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98651204',
            'Perjalanan Wisata di Lombok Barat',
            NULL,
            '915.98651204 Perjalanan Wisata di Lombok Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986512' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Gerung, Kediri, Narmada, Sekotong, Labuapi, Gunungsari, Lingsar, Lembar, Batu Layar, Kuripan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":166,"raw_title":"915.98651204 Perjalanan Wisata di Lombok Barat"}]'::jsonb,
            166,
            'Begitu juga tempat wisata/pariwisata Gerung, Kediri, Narmada, Sekotong, Labuapi, Gunungsari, Lingsar, Lembar, Batu Layar, Kuripan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98651304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98651304',
            'Perjalanan Wisata di Lombok Tengah',
            NULL,
            '915.98651304 Perjalanan Wisata di Lombok Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986513' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Praya, Jonggat, Batukliang, Pujut, Praya Barat, Praya Timur, Janapria, Pringgarata, Kopang, Praya"},{"type":"note","text":"Tengah, Praya Barat Daya, Batukliang Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":166,"raw_title":"915.98651304 Perjalanan Wisata di Lombok Tengah"}]'::jsonb,
            166,
            'Begitu juga tempat wisata/pariwisata Praya, Jonggat, Batukliang, Pujut, Praya Barat, Praya Timur, Janapria, Pringgarata, Kopang, Praya
Tengah, Praya Barat Daya, Batukliang Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98651404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98651404',
            'Perjalanan Wisata di Lombok Utara',
            NULL,
            '915.98651404 Perjalanan Wisata di Lombok Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986514' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tanjung, Gangga, Kayangan, Bayan, Pemenang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":166,"raw_title":"915.98651404 Perjalanan Wisata di Lombok Utara"}]'::jsonb,
            166,
            'Begitu juga tempat wisata/pariwisata Tanjung, Gangga, Kayangan, Bayan, Pemenang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98651504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98651504',
            'Perjalanan Wisata di Lombok Timur',
            NULL,
            '915.98651504 Perjalanan Wisata di Lombok Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986515' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Keruak, Sakra, Terara, Sikur, Masbagik, Sukamulia, Selong, Pringgabaya, Aikmel, Sambelia,"},{"type":"note","text":"Montong Gading, Pringgasela, Suralaga, Wanasaba, Sembalun, Suwela, Labuhan Haji, Sakra Timur, Sakra Barat, Jerowaru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":166,"raw_title":"915.98651504 Perjalanan Wisata di Lombok Timur"}]'::jsonb,
            166,
            'Begitu juga tempat wisata/pariwisata Keruak, Sakra, Terara, Sikur, Masbagik, Sukamulia, Selong, Pringgabaya, Aikmel, Sambelia,
Montong Gading, Pringgasela, Suralaga, Wanasaba, Sembalun, Suwela, Labuhan Haji, Sakra Timur, Sakra Barat, Jerowaru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98652104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98652104',
            'Perjalanan Wisata di Sumbawa',
            NULL,
            '915.98652104 Perjalanan Wisata di Sumbawa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986521' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lunyuk, Alas, Utan, Batu Lanteh, Sumbawa, Moyo Hilir, Moyo Hulu, Ropang, Lape, Plampang,"},{"type":"note","text":"Empang, Alas Barat, Labuhan Badas, Labangka, Buer, Rhee, Unter Iwes, Moyo Utara, Maronge, Tarano, Lopok, Lenangguar, Orong"},{"type":"note","text":"Telu, Lantung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":166,"raw_title":"915.98652104 Perjalanan Wisata di Sumbawa"}]'::jsonb,
            166,
            'Begitu juga tempat wisata/pariwisata Lunyuk, Alas, Utan, Batu Lanteh, Sumbawa, Moyo Hilir, Moyo Hulu, Ropang, Lape, Plampang,
Empang, Alas Barat, Labuhan Badas, Labangka, Buer, Rhee, Unter Iwes, Moyo Utara, Maronge, Tarano, Lopok, Lenangguar, Orong
Telu, Lantung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98652204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98652204',
            'Perjalanan Wisata di Sumbawa Barat',
            NULL,
            '915.98652204 Perjalanan Wisata di Sumbawa Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Jereweh, Taliwang, Seteluk, Sekongkang, Brang Rea, Poto Tano, Brang Ene, Maluk"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":166,"raw_title":"915.98652204 Perjalanan Wisata di Sumbawa Barat"}]'::jsonb,
            166,
            'Begitu juga tempat wisata/pariwisata Jereweh, Taliwang, Seteluk, Sekongkang, Brang Rea, Poto Tano, Brang Ene, Maluk'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98653104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98653104',
            'Perjalanan Wisata di Dompu',
            NULL,
            '915.98653104 Perjalanan Wisata di Dompu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986531' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Dompu, Kempo, Hu''u, Kilo, Woja, Pekat, Manggalewa, Pajo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":167,"raw_title":"915.98653104 Perjalanan Wisata di Dompu"}]'::jsonb,
            167,
            'Begitu juga tempat wisata/pariwisata Dompu, Kempo, Hu''u, Kilo, Woja, Pekat, Manggalewa, Pajo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98653204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98653204',
            'Perjalanan Wisata di Kota Bima',
            NULL,
            '915.98653204 Perjalanan Wisata di Kota Bima',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Rasanae Barat, Rasanae Timur, Asakota, Raba, Mpunda"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":167,"raw_title":"915.98653204 Perjalanan Wisata di Kota Bima"}]'::jsonb,
            167,
            'Begitu juga tempat wisata/pariwisata Rasanae Barat, Rasanae Timur, Asakota, Raba, Mpunda'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98653304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98653304',
            'Perjalanan Wisata di Kabupaten Bima',
            NULL,
            '915.98653304 Perjalanan Wisata di Kabupaten Bima',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986533' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Monta, Bolo, Woha, Belo, Wawo, Sape, Wera, Donggo, Sanggar, Ambalawi, Langgudu, Lambu,"},{"type":"note","text":"Madapangga, Tambora, Soromandi, Parado, Lambitu, Palibelo"},{"type":"note","text":"Geografi Nusa Tenggara Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":167,"raw_title":"915.98653304 Perjalanan Wisata di Kabupaten Bima"}]'::jsonb,
            167,
            'Begitu juga tempat wisata/pariwisata Monta, Bolo, Woha, Belo, Wawo, Sape, Wera, Donggo, Sanggar, Ambalawi, Langgudu, Lambu,
Madapangga, Tambora, Soromandi, Parado, Lambitu, Palibelo
Geografi Nusa Tenggara Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98681104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98681104',
            'Perjalanan Wisata di Sumba Barat',
            NULL,
            '915.98681104 Perjalanan Wisata di Sumba Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tana Righu, Loli, Wanokaka, Lamboya, Kota Waikabubak, Laboya Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":171,"raw_title":"915.98681104 Perjalanan Wisata di Sumba Barat"}]'::jsonb,
            171,
            'Begitu juga tempat wisata/pariwisata Tana Righu, Loli, Wanokaka, Lamboya, Kota Waikabubak, Laboya Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98681204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98681204',
            'Perjalanan Wisata di Sumba Tengah',
            NULL,
            '915.98681204 Perjalanan Wisata di Sumba Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Katiku Tana, Umbu Ratu Nggay Barat, Mamboro, Umbu Ratu Nggay, Katiku Tana Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":171,"raw_title":"915.98681204 Perjalanan Wisata di Sumba Tengah"}]'::jsonb,
            171,
            'Begitu juga tempat wisata/pariwisata Katiku Tana, Umbu Ratu Nggay Barat, Mamboro, Umbu Ratu Nggay, Katiku Tana Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98681304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98681304',
            'Perjalanan Wisata di Sumba Barat Daya',
            NULL,
            '915.98681304 Perjalanan Wisata di Sumba Barat Daya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Loura, Wewewa Utara, Wewewa Timur, Wewewa Barat, Wewewa Selatan, Kodi Bangedo, Kodi,"},{"type":"note","text":"Kodi Utara, Kota Tambolaka, Wewewa Tengah, Kodi Balaghar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":171,"raw_title":"915.98681304 Perjalanan Wisata di Sumba Barat Daya"}]'::jsonb,
            171,
            'Begitu juga tempat wisata/pariwisata Loura, Wewewa Utara, Wewewa Timur, Wewewa Barat, Wewewa Selatan, Kodi Bangedo, Kodi,
Kodi Utara, Kota Tambolaka, Wewewa Tengah, Kodi Balaghar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98681404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98681404',
            'Perjalanan Wisata di Sumba Timur',
            NULL,
            '915.98681404 Perjalanan Wisata di Sumba Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Waingapu, Haharu, Lewa, Nggaha Ori Angu, Tabundung, Pinu Pahar, Pandawai, Umalulu,"},{"type":"note","text":"Rindi, Pahunga Lodu, Wulla Waijelu, Paberiwai, Karera, Kahungu Eti, Matawai La Pawu, Kambera, Kambata Mapambuhang, Lewa"},{"type":"note","text":"Tidahu, Katala Hamu Lingu, Kanatang, Ngadu Ngala, Mahu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":171,"raw_title":"915.98681404 Perjalanan Wisata di Sumba Timur"}]'::jsonb,
            171,
            'Begitu juga tempat wisata/pariwisata Kota Waingapu, Haharu, Lewa, Nggaha Ori Angu, Tabundung, Pinu Pahar, Pandawai, Umalulu,
Rindi, Pahunga Lodu, Wulla Waijelu, Paberiwai, Karera, Kahungu Eti, Matawai La Pawu, Kambera, Kambata Mapambuhang, Lewa
Tidahu, Katala Hamu Lingu, Kanatang, Ngadu Ngala, Mahu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98682104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98682104',
            'Perjalanan Wisata di Manggarai',
            NULL,
            '915.98682104 Perjalanan Wisata di Manggarai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986821' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wae Rii, Ruteng, Satar Mese, Cibal, Reok, Langke Rembong, Satar Mese Barat, Rahong Utara,"},{"type":"note","text":"Lelak, Reok Barat, Cibal Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":172,"raw_title":"915.98682104 Perjalanan Wisata di Manggarai"}]'::jsonb,
            172,
            'Begitu juga tempat wisata/pariwisata Wae Rii, Ruteng, Satar Mese, Cibal, Reok, Langke Rembong, Satar Mese Barat, Rahong Utara,
Lelak, Reok Barat, Cibal Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98682204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98682204',
            'Perjalanan Wisata di Manggarai Barat',
            NULL,
            '915.98682204 Perjalanan Wisata di Manggarai Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Macang Pacar, Kuwus, Lembor, Sano Nggoang, Komodo, Boleng, Welak, Ndoso, Lembor Selatan,"},{"type":"note","text":"Mbeliling"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":172,"raw_title":"915.98682204 Perjalanan Wisata di Manggarai Barat"}]'::jsonb,
            172,
            'Begitu juga tempat wisata/pariwisata Macang Pacar, Kuwus, Lembor, Sano Nggoang, Komodo, Boleng, Welak, Ndoso, Lembor Selatan,
Mbeliling'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98682304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98682304',
            'Perjalanan Wisata di Manggarai Timur',
            NULL,
            '915.98682304 Perjalanan Wisata di Manggarai Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986823' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Borong, Poco Ranaka, Lamba Leda, Sambi Rampas, Elar, Kota Komba, Rana Mese, Poco"},{"type":"note","text":"Ranaka Timur, Elar Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":172,"raw_title":"915.98682304 Perjalanan Wisata di Manggarai Timur"}]'::jsonb,
            172,
            'Begitu juga tempat wisata/pariwisata Borong, Poco Ranaka, Lamba Leda, Sambi Rampas, Elar, Kota Komba, Rana Mese, Poco
Ranaka Timur, Elar Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98683104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98683104',
            'Perjalanan Wisata di Ngada',
            NULL,
            '915.98683104 Perjalanan Wisata di Ngada',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Aimere, Golewa, Bajawa, Soa, Riung, Jerebuu, Riung Barat, Bajawa Utara, Wolomeze, Golewa"},{"type":"note","text":"Selatan, Golewa Barat, Inerie"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":172,"raw_title":"915.98683104 Perjalanan Wisata di Ngada"}]'::jsonb,
            172,
            'Begitu juga tempat wisata/pariwisata Aimere, Golewa, Bajawa, Soa, Riung, Jerebuu, Riung Barat, Bajawa Utara, Wolomeze, Golewa
Selatan, Golewa Barat, Inerie'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98683204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98683204',
            'Perjalanan Wisata di Nagekeo',
            NULL,
            '915.98683204 Perjalanan Wisata di Nagekeo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Aesesa, Nangaroro, Boawae, Mauponggo, Wolowae, Keo Tengah, Aesesa Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":172,"raw_title":"915.98683204 Perjalanan Wisata di Nagekeo"}]'::jsonb,
            172,
            'Begitu juga tempat wisata/pariwisata Aesesa, Nangaroro, Boawae, Mauponggo, Wolowae, Keo Tengah, Aesesa Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98683304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98683304',
            'Perjalanan Wisata di Ende',
            NULL,
            '915.98683304 Perjalanan Wisata di Ende',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986833' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Nangapanda, Pulau Ende, Ende, Ende Selatan, Ndona, Detusoko, Wewaria, Wolowaru, Wolojita,"},{"type":"note","text":"Maurole, Maukaro, Lio Timur, Kota Baru, Kelimutu, Detukeli, Ndona Timur, Ndori, Ende Utara, Ende Tengah, Ende Timur, Lepembusu,"},{"type":"note","text":"Kelisoke"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":173,"raw_title":"915.98683304 Perjalanan Wisata di Ende"}]'::jsonb,
            173,
            'Begitu juga tempat wisata/pariwisata Nangapanda, Pulau Ende, Ende, Ende Selatan, Ndona, Detusoko, Wewaria, Wolowaru, Wolojita,
Maurole, Maukaro, Lio Timur, Kota Baru, Kelimutu, Detukeli, Ndona Timur, Ndori, Ende Utara, Ende Tengah, Ende Timur, Lepembusu,
Kelisoke'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98684104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98684104',
            'Perjalanan Wisata di Sikka',
            NULL,
            '915.98684104 Perjalanan Wisata di Sikka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986841' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Paga, Mego, Lela, Nita, Alok, Palue, Nelle, Talibura, Waigete, Kewapante, Bola, Magepanda,"},{"type":"note","text":"Waiblama, Alok Barat, Alok Timur, Koting, Tana Wawo, Hewokloang, Kangae, Doreng, Mapitara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":173,"raw_title":"915.98684104 Perjalanan Wisata di Sikka"}]'::jsonb,
            173,
            'Begitu juga tempat wisata/pariwisata Paga, Mego, Lela, Nita, Alok, Palue, Nelle, Talibura, Waigete, Kewapante, Bola, Magepanda,
Waiblama, Alok Barat, Alok Timur, Koting, Tana Wawo, Hewokloang, Kangae, Doreng, Mapitara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98684204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98684204',
            'Perjalanan Wisata di Flores Timur',
            NULL,
            '915.98684204 Perjalanan Wisata di Flores Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wulanggitang, Titehena, Larantuka, Ile Mandiri, Tanjung Bunga, Solor Barat, Solor Timur, Adonara"},{"type":"note","text":"Barat, Wotan Ulumando, Adonara Timur, Kelubagolit, Witihama, Ile Boleng, Demon Pagong, Lewolema, Ile Bura, Adonara, Adonara"},{"type":"note","text":"Tengah, Solor Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":173,"raw_title":"915.98684204 Perjalanan Wisata di Flores Timur"}]'::jsonb,
            173,
            'Begitu juga tempat wisata/pariwisata Wulanggitang, Titehena, Larantuka, Ile Mandiri, Tanjung Bunga, Solor Barat, Solor Timur, Adonara
Barat, Wotan Ulumando, Adonara Timur, Kelubagolit, Witihama, Ile Boleng, Demon Pagong, Lewolema, Ile Bura, Adonara, Adonara
Tengah, Solor Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98685104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98685104',
            'Perjalanan Wisata di Lembata',
            NULL,
            '915.98685104 Perjalanan Wisata di Lembata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986851' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Naga Wutung, Atadei, Ile Ape, Lebatukan, Nubatukan, Omesuri, Buyasuri, Wulandoni, Ile Ape"},{"type":"note","text":"Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":173,"raw_title":"915.98685104 Perjalanan Wisata di Lembata"}]'::jsonb,
            173,
            'Begitu juga tempat wisata/pariwisata Naga Wutung, Atadei, Ile Ape, Lebatukan, Nubatukan, Omesuri, Buyasuri, Wulandoni, Ile Ape
Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98685204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98685204',
            'Perjalanan Wisata di Alor',
            NULL,
            '915.98685204 Perjalanan Wisata di Alor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Teluk Mutiara, Alor Barat Laut, Alor Barat Daya, Alor Selatan, Alor Timur, Pantar, Alor Tengah"},{"type":"note","text":"Utara, Alor Timur Laut, Pantar Barat, Kabola, Pulau Pura, Mataru, Pureman, Pantar Timur, Lembur, Pantar Tengah, Pantar Baru Laut"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":173,"raw_title":"915.98685204 Perjalanan Wisata di Alor"}]'::jsonb,
            173,
            'Begitu juga tempat wisata/pariwisata Teluk Mutiara, Alor Barat Laut, Alor Barat Daya, Alor Selatan, Alor Timur, Pantar, Alor Tengah
Utara, Alor Timur Laut, Pantar Barat, Kabola, Pulau Pura, Mataru, Pureman, Pantar Timur, Lembur, Pantar Tengah, Pantar Baru Laut'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98686104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98686104',
            'Perjalanan Wisata di Rote Ndao',
            NULL,
            '915.98686104 Perjalanan Wisata di Rote Ndao',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986861' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Rote Barat Daya, Rote Barat Laut, Lobalain, Rote Tengah, Pantai Baru, Rote Timur, Rote Barat,"},{"type":"note","text":"Rote Selatan, Ndao Nuse, Landu Leko"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":174,"raw_title":"915.98686104 Perjalanan Wisata di Rote Ndao"}]'::jsonb,
            174,
            'Begitu juga tempat wisata/pariwisata Rote Barat Daya, Rote Barat Laut, Lobalain, Rote Tengah, Pantai Baru, Rote Timur, Rote Barat,
Rote Selatan, Ndao Nuse, Landu Leko'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98686204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98686204',
            'Perjalanan Wisata di Kabupaten Kupang',
            NULL,
            '915.98686204 Perjalanan Wisata di Kabupaten Kupang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Semau, Kupang Barat, Kupang Timur, Sulamu, Kupang Tengah, Amarasi, Fatuleu, Takari,"},{"type":"note","text":"Amfoang Selatan, Amfoang Utara, Nekamese, Amarasi Barat, Amarasi Selatan, Amarasi Timur, Amabi Oefeto Timur, Amfoang Barat"},{"type":"note","text":"Daya, Amfoang Barat Laut, Semau Selatan, Taebenu, Amabi Oefeto, Amfoang Timur, Fatuleu Barat, Fatuleu Tengah, Amfoang Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":174,"raw_title":"915.98686204 Perjalanan Wisata di Kabupaten Kupang"}]'::jsonb,
            174,
            'Begitu juga tempat wisata/pariwisata Semau, Kupang Barat, Kupang Timur, Sulamu, Kupang Tengah, Amarasi, Fatuleu, Takari,
Amfoang Selatan, Amfoang Utara, Nekamese, Amarasi Barat, Amarasi Selatan, Amarasi Timur, Amabi Oefeto Timur, Amfoang Barat
Daya, Amfoang Barat Laut, Semau Selatan, Taebenu, Amabi Oefeto, Amfoang Timur, Fatuleu Barat, Fatuleu Tengah, Amfoang Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98686304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98686304',
            'Perjalanan Wisata di Kota Kupang',
            NULL,
            '915.98686304 Perjalanan Wisata di Kota Kupang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986863' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Alak, Maulafa, Kelapa Lima, Oebobo, Kota Raja, Kota Lama"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":174,"raw_title":"915.98686304 Perjalanan Wisata di Kota Kupang"}]'::jsonb,
            174,
            'Begitu juga tempat wisata/pariwisata Alak, Maulafa, Kelapa Lima, Oebobo, Kota Raja, Kota Lama'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98686404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98686404',
            'Perjalanan Wisata di Sabu Raijua',
            NULL,
            '915.98686404 Perjalanan Wisata di Sabu Raijua',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986864' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sabu Barat, Sabu Tengah, Sabu Timur, Sabu Liae, Hawu Mehara, Raijua"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":174,"raw_title":"915.98686404 Perjalanan Wisata di Sabu Raijua"}]'::jsonb,
            174,
            'Begitu juga tempat wisata/pariwisata Sabu Barat, Sabu Tengah, Sabu Timur, Sabu Liae, Hawu Mehara, Raijua'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98687104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98687104',
            'Perjalanan Wisata di Timor Tengah Selatan',
            NULL,
            '915.98687104 Perjalanan Wisata di Timor Tengah Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986871' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Soe, Mollo Selatan, Mollo Utara, Amanuban Timur, Amanuban Tengah, Amanuban Selatan,"},{"type":"note","text":"Amanuba Barat, Amanatun Utara, KI''E, Kuanfatu, Fatumnasi, Polen, Batu Putih, Boking, Toianas, Nunkolo, Oenino, Kolbano, Kotolin,"},{"type":"note","text":"Kualin, Mollo Barat, Kok Baun, Noebana, Santian, Noebeba, Kuatnana, Fautmolo, Fatukopa, Mollo Tengah, Tobu, Numbena"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":174,"raw_title":"915.98687104 Perjalanan Wisata di Timor Tengah Selatan"}]'::jsonb,
            174,
            'Begitu juga tempat wisata/pariwisata Kota Soe, Mollo Selatan, Mollo Utara, Amanuban Timur, Amanuban Tengah, Amanuban Selatan,
Amanuba Barat, Amanatun Utara, KI''E, Kuanfatu, Fatumnasi, Polen, Batu Putih, Boking, Toianas, Nunkolo, Oenino, Kolbano, Kotolin,
Kualin, Mollo Barat, Kok Baun, Noebana, Santian, Noebeba, Kuatnana, Fautmolo, Fatukopa, Mollo Tengah, Tobu, Numbena'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98687204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98687204',
            'Perjalanan Wisata di Timor Tengah Utara',
            NULL,
            '915.98687204 Perjalanan Wisata di Timor Tengah Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986872' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Miomafo Timur, Miomafo Barat, Biboki Selatan, Noemuti, Kota Kefamenanu, Biboki Utara, Biboki"},{"type":"note","text":"Anleu, Insana, Insana Utara, Noemuti Timur, Miomaffo Tengah, Musi, Mutis, Bikomi Selatan, Bikomi Tengah, Bikomi Nilulat, Bikomi"},{"type":"note","text":"Utara, Naibenu, Insana Fafinesu, Insana Barat, Insana Tengah, Biboki Tan Pah, Biboki Moenleu, Biboki Feotleu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":174,"raw_title":"915.98687204 Perjalanan Wisata di Timor Tengah Utara"}]'::jsonb,
            174,
            'Begitu juga tempat wisata/pariwisata Miomafo Timur, Miomafo Barat, Biboki Selatan, Noemuti, Kota Kefamenanu, Biboki Utara, Biboki
Anleu, Insana, Insana Utara, Noemuti Timur, Miomaffo Tengah, Musi, Mutis, Bikomi Selatan, Bikomi Tengah, Bikomi Nilulat, Bikomi
Utara, Naibenu, Insana Fafinesu, Insana Barat, Insana Tengah, Biboki Tan Pah, Biboki Moenleu, Biboki Feotleu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98687304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98687304',
            'Perjalanan Wisata di Belu',
            NULL,
            '915.98687304 Perjalanan Wisata di Belu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986873' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lamaknen, Tasifeto Timur, Raihat, Tasifeto Barat, Kakuluk Mesak, Kota Atambua, Raimanuk, Laen"},{"type":"note","text":"Manen, Lasiolat, Lamaknen Selatan, Atambua Barat, Atambua Selatan, Nanaet Duabesi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":175,"raw_title":"915.98687304 Perjalanan Wisata di Belu"}]'::jsonb,
            175,
            'Begitu juga tempat wisata/pariwisata Lamaknen, Tasifeto Timur, Raihat, Tasifeto Barat, Kakuluk Mesak, Kota Atambua, Raimanuk, Laen
Manen, Lasiolat, Lamaknen Selatan, Atambua Barat, Atambua Selatan, Nanaet Duabesi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98687404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98687404',
            'Perjalanan Wisata di Malaka',
            NULL,
            '915.98687404 Perjalanan Wisata di Malaka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986874' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Malaka Timur, Kobalimal, Malaka Tengah, Sasitamean, Malaka Barat, Reinhart, Wewiku, Weliman,"},{"type":"note","text":"Lo Kufeu, Botin Leo Bele, Kobalima Timur"},{"type":"note","text":"Geografi dan Perjalanan Wisata di Irian Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":175,"raw_title":"915.98687404 Perjalanan Wisata di Malaka"}]'::jsonb,
            175,
            'Begitu juga tempat wisata/pariwisata Malaka Timur, Kobalimal, Malaka Tengah, Sasitamean, Malaka Barat, Reinhart, Wewiku, Weliman,
Lo Kufeu, Botin Leo Bele, Kobalima Timur
Geografi dan Perjalanan Wisata di Irian Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98811104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98811104',
            'Perjalanan Wisata di Mimika',
            NULL,
            '915.98811104 Perjalanan Wisata di Mimika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mimika Baru, Agimuga, Mimika Timur, Mimika Barat, Jita, Jila, Mimika Timur Jauh, Mimika Timur"},{"type":"note","text":"Tengah, Kuala Kencana, Tembagapura, Mimika Barat Jauh, Mimika Barat Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":181,"raw_title":"915.98811104 Perjalanan Wisata di Mimika"}]'::jsonb,
            181,
            'Begitu juga tempat wisata/pariwisata Mimika Baru, Agimuga, Mimika Timur, Mimika Barat, Jita, Jila, Mimika Timur Jauh, Mimika Timur
Tengah, Kuala Kencana, Tembagapura, Mimika Barat Jauh, Mimika Barat Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98811204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98811204',
            'Perjalanan Wisata di Nabire',
            NULL,
            '915.98811204 Perjalanan Wisata di Nabire',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Nabire, Napan, Yaur, Uwapa, Wanggar, Siriwo, Makimi, Teluk Umar, Teluk Kimi, Yaro, Wapoga,"},{"type":"note","text":"Nabire Barat, Moora, Dipa, Menou"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":181,"raw_title":"915.98811204 Perjalanan Wisata di Nabire"}]'::jsonb,
            181,
            'Begitu juga tempat wisata/pariwisata Nabire, Napan, Yaur, Uwapa, Wanggar, Siriwo, Makimi, Teluk Umar, Teluk Kimi, Yaro, Wapoga,
Nabire Barat, Moora, Dipa, Menou'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98811304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98811304',
            'Perjalanan Wisata di Dogiyai',
            NULL,
            '915.98811304 Perjalanan Wisata di Dogiyai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kamu, Mapia, Piyaiye, Kamu Utara, Sukikai Selatan, Mapia Barat, Kamu Selatan, Kamu Timur,"},{"type":"note","text":"Mapia Tengah, Dogiyai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":181,"raw_title":"915.98811304 Perjalanan Wisata di Dogiyai"}]'::jsonb,
            181,
            'Begitu juga tempat wisata/pariwisata Kamu, Mapia, Piyaiye, Kamu Utara, Sukikai Selatan, Mapia Barat, Kamu Selatan, Kamu Timur,
Mapia Tengah, Dogiyai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98812104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98812104',
            'Perjalanan Wisata di Paniai',
            NULL,
            '915.98812104 Perjalanan Wisata di Paniai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Paniai Timur, Paniai Barat, Aradide, Bogabaida, Bibida, Dumadama, Siriwo, Kebo, Yatamo,"},{"type":"note","text":"Ekadide"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":181,"raw_title":"915.98812104 Perjalanan Wisata di Paniai"}]'::jsonb,
            181,
            'Begitu juga tempat wisata/pariwisata Paniai Timur, Paniai Barat, Aradide, Bogabaida, Bibida, Dumadama, Siriwo, Kebo, Yatamo,
Ekadide'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98812204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98812204',
            'Perjalanan Wisata di Intan Jaya',
            NULL,
            '915.98812204 Perjalanan Wisata di Intan Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988122' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sugapa, Homeyo, Wandai, Biandoga, Agisiga, Hitadipa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":181,"raw_title":"915.98812204 Perjalanan Wisata di Intan Jaya"}]'::jsonb,
            181,
            'Begitu juga tempat wisata/pariwisata Sugapa, Homeyo, Wandai, Biandoga, Agisiga, Hitadipa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98812304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98812304',
            'Perjalanan Wisata di Deiyai',
            NULL,
            '915.98812304 Perjalanan Wisata di Deiyai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tigi, Tigi Timur, Bowobado, Tigi Barat, Kapiraya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":182,"raw_title":"915.98812304 Perjalanan Wisata di Deiyai"}]'::jsonb,
            182,
            'Begitu juga tempat wisata/pariwisata Tigi, Tigi Timur, Bowobado, Tigi Barat, Kapiraya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98813104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98813104',
            'Perjalanan Wisata di Biak Numfor',
            NULL,
            '915.98813104 Perjalanan Wisata di Biak Numfor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988131' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Biak Kota, Biak Utara, Biak Timur, Numfor Barat, Numfor Timur, Biak Barat, Warsa, Padaido,"},{"type":"note","text":"Yendidori, Samofa, Yawosi, Andey, Swandiwe, Bruyadori, Orkeri, Poiru, Aimando Padaido, Oridek, Bondifuar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":182,"raw_title":"915.98813104 Perjalanan Wisata di Biak Numfor"}]'::jsonb,
            182,
            'Begitu juga tempat wisata/pariwisata Biak Kota, Biak Utara, Biak Timur, Numfor Barat, Numfor Timur, Biak Barat, Warsa, Padaido,
Yendidori, Samofa, Yawosi, Andey, Swandiwe, Bruyadori, Orkeri, Poiru, Aimando Padaido, Oridek, Bondifuar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98813204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98813204',
            'Perjalanan Wisata di Supiori',
            NULL,
            '915.98813204 Perjalanan Wisata di Supiori',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Supiori Selatan, Supiori Utara, Supiori Timur, Kepulauan Aruri, Supiori Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":182,"raw_title":"915.98813204 Perjalanan Wisata di Supiori"}]'::jsonb,
            182,
            'Begitu juga tempat wisata/pariwisata Supiori Selatan, Supiori Utara, Supiori Timur, Kepulauan Aruri, Supiori Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98814104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98814104',
            'Perjalanan Wisata di Waropen',
            NULL,
            '915.98814104 Perjalanan Wisata di Waropen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Waropen Bawah, Masirei, Risei Sayati, Urei Faisei, Inggerus, Kirihi, Oudate, Wapoga, Demba"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":182,"raw_title":"915.98814104 Perjalanan Wisata di Waropen"}]'::jsonb,
            182,
            'Begitu juga tempat wisata/pariwisata Waropen Bawah, Masirei, Risei Sayati, Urei Faisei, Inggerus, Kirihi, Oudate, Wapoga, Demba'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98814204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98814204',
            'Perjalanan Wisata di Kepulauan Yapen',
            NULL,
            '915.98814204 Perjalanan Wisata di Kepulauan Yapen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988142' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Yapen Selatan, Yapen Barat, Yapen Timur, Angkaisera, Poom, Kosiwo, Yapen Utara, Raimbawi,"},{"type":"note","text":"Teluk Ampimoi, Kepulauan Ambai, Wonawa, Windesi, Pulau Kurudu, Pulau Yerui"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":182,"raw_title":"915.98814204 Perjalanan Wisata di Kepulauan Yapen"}]'::jsonb,
            182,
            'Begitu juga tempat wisata/pariwisata Yapen Selatan, Yapen Barat, Yapen Timur, Angkaisera, Poom, Kosiwo, Yapen Utara, Raimbawi,
Teluk Ampimoi, Kepulauan Ambai, Wonawa, Windesi, Pulau Kurudu, Pulau Yerui'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98815104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98815104',
            'Perjalanan Wisata di Puncak Jaya',
            NULL,
            '915.98815104 Perjalanan Wisata di Puncak Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mulia, Ilu, Fawi, Mewoluk, Yamo, Jigonikme, Torere, Tingginambut"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":182,"raw_title":"915.98815104 Perjalanan Wisata di Puncak Jaya"}]'::jsonb,
            182,
            'Begitu juga tempat wisata/pariwisata Mulia, Ilu, Fawi, Mewoluk, Yamo, Jigonikme, Torere, Tingginambut'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98815204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98815204',
            'Perjalanan Wisata di Puncak',
            NULL,
            '915.98815204 Perjalanan Wisata di Puncak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988152' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Ilaga, Wangbe, Beoga, Doufo, Pogoma, Sinak, Agandugume, Gome"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":182,"raw_title":"915.98815204 Perjalanan Wisata di Puncak"}]'::jsonb,
            182,
            'Begitu juga tempat wisata/pariwisata Ilaga, Wangbe, Beoga, Doufo, Pogoma, Sinak, Agandugume, Gome'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98815304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98815304',
            'Perjalanan Wisata di Tolikara',
            NULL,
            '915.98815304 Perjalanan Wisata di Tolikara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988153' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Karubaga, Bokondini, Kanggime, Kembu, Goyage, Wunim, Wina, Umagi, Panaga, Woniki, Kubu,"},{"type":"note","text":"Konda/Kondaga, Nelawi, Kuari, Bokoneri, Bewani, Komboneri, Nabunage, Gilubandu, Nunggawi, Gundagi, Numba, Timori, Dundu,"},{"type":"note","text":"Geya, Egiam, Poganeri, Kamboneri, Airgaram, Wari/Taiyeve II, Dow, Tagineri, Yuneri, Wakuwo, Gika, Telenggeme, Anawi, Wenam,"},{"type":"note","text":"Wugi, Danime, Tagime, Kai, Aweku, Bogonuk, Li Anogomma, Biuk, Yuko"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":183,"raw_title":"915.98815304 Perjalanan Wisata di Tolikara"}]'::jsonb,
            183,
            'Begitu juga tempat wisata/pariwisata Karubaga, Bokondini, Kanggime, Kembu, Goyage, Wunim, Wina, Umagi, Panaga, Woniki, Kubu,
Konda/Kondaga, Nelawi, Kuari, Bokoneri, Bewani, Komboneri, Nabunage, Gilubandu, Nunggawi, Gundagi, Numba, Timori, Dundu,
Geya, Egiam, Poganeri, Kamboneri, Airgaram, Wari/Taiyeve II, Dow, Tagineri, Yuneri, Wakuwo, Gika, Telenggeme, Anawi, Wenam,
Wugi, Danime, Tagime, Kai, Aweku, Bogonuk, Li Anogomma, Biuk, Yuko'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98815404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98815404',
            'Perjalanan Wisata di Lanny Jaya',
            NULL,
            '915.98815404 Perjalanan Wisata di Lanny Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988154' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tiom, Pirime, Makki, Gamelia, Dimba, Melagineri, Balingga, Tiomneri, Kuyawage, Poga"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":183,"raw_title":"915.98815404 Perjalanan Wisata di Lanny Jaya"}]'::jsonb,
            183,
            'Begitu juga tempat wisata/pariwisata Tiom, Pirime, Makki, Gamelia, Dimba, Melagineri, Balingga, Tiomneri, Kuyawage, Poga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98816104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98816104',
            'Perjalanan Wisata di Jayawijaya',
            NULL,
            '915.98816104 Perjalanan Wisata di Jayawijaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wamena, Kurulu, Asologaima, Hubikosi, Bolakme, Walelagama, Musatfak, Wolo, Asolokobal,"},{"type":"note","text":"Pelebaga, Yalengga, Trikora, Napua, Walaik, Wouma, Hubikiak, Ibele, Taelarek, Itlay Hisage, Siepkosi, Usilimo, Wita Waya, Libarek,"},{"type":"note","text":"Wadangku, Pisugi, Koragi, Tagime, Molagalome, Tagineri, Silo Karno Doga, Piramid, Muliama, Bugi, Bpiri, Welesi, Asotipo, Maima,"},{"type":"note","text":"Popugoba, Wame, Wesaput"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":183,"raw_title":"915.98816104 Perjalanan Wisata di Jayawijaya"}]'::jsonb,
            183,
            'Begitu juga tempat wisata/pariwisata Wamena, Kurulu, Asologaima, Hubikosi, Bolakme, Walelagama, Musatfak, Wolo, Asolokobal,
Pelebaga, Yalengga, Trikora, Napua, Walaik, Wouma, Hubikiak, Ibele, Taelarek, Itlay Hisage, Siepkosi, Usilimo, Wita Waya, Libarek,
Wadangku, Pisugi, Koragi, Tagime, Molagalome, Tagineri, Silo Karno Doga, Piramid, Muliama, Bugi, Bpiri, Welesi, Asotipo, Maima,
Popugoba, Wame, Wesaput'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98816204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98816204',
            'Perjalanan Wisata di Mamberano Tengah',
            NULL,
            '915.98816204 Perjalanan Wisata di Mamberano Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988162' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kobagma, Kelila, Eragayam, Megambilis, Ilugwa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":183,"raw_title":"915.98816204 Perjalanan Wisata di Mamberano Tengah"}]'::jsonb,
            183,
            'Begitu juga tempat wisata/pariwisata Kobagma, Kelila, Eragayam, Megambilis, Ilugwa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98816304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98816304',
            'Perjalanan Wisata di Yalimo',
            NULL,
            '915.98816304 Perjalanan Wisata di Yalimo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988163' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Elelim, Apalapsili, Abenaho, Benawa, Welarek"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":183,"raw_title":"915.98816304 Perjalanan Wisata di Yalimo"}]'::jsonb,
            183,
            'Begitu juga tempat wisata/pariwisata Elelim, Apalapsili, Abenaho, Benawa, Welarek'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98816404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98816404',
            'Perjalanan Wisata di Nduga',
            NULL,
            '915.98816404 Perjalanan Wisata di Nduga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988164' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kenyam, Mapenduma, Yigi, Wosak, Geselma, Mugi, Mbuwa, Gearek, Koroptak, Kegayem, Paro,"},{"type":"note","text":"Mebarok, Yenggelo, Kilmid, Alama, Yal, Mam, Dai, Nirkuri, Inikgal, Iniye, Mbulmu Yalma, Mbua Tengah, Embetpen, Kora, Wusi, Pija,"},{"type":"note","text":"Moba, Wutpaga, Nenggeagin, Krepkuri, Pasir Putih"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":183,"raw_title":"915.98816404 Perjalanan Wisata di Nduga"}]'::jsonb,
            183,
            'Begitu juga tempat wisata/pariwisata Kenyam, Mapenduma, Yigi, Wosak, Geselma, Mugi, Mbuwa, Gearek, Koroptak, Kegayem, Paro,
Mebarok, Yenggelo, Kilmid, Alama, Yal, Mam, Dai, Nirkuri, Inikgal, Iniye, Mbulmu Yalma, Mbua Tengah, Embetpen, Kora, Wusi, Pija,
Moba, Wutpaga, Nenggeagin, Krepkuri, Pasir Putih'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98817104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98817104',
            'Perjalanan Wisata di Sarmi',
            NULL,
            '915.98817104 Perjalanan Wisata di Sarmi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sarmi, Tor Atas, Pantai Barat, Pantai Timur, Bonggo, Apawer Hulu, Sarmi Selatan, Sarmi Timur,"},{"type":"note","text":"Pantai Timur Bagian Barat, Bonggo Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":184,"raw_title":"915.98817104 Perjalanan Wisata di Sarmi"}]'::jsonb,
            184,
            'Begitu juga tempat wisata/pariwisata Sarmi, Tor Atas, Pantai Barat, Pantai Timur, Bonggo, Apawer Hulu, Sarmi Selatan, Sarmi Timur,
Pantai Timur Bagian Barat, Bonggo Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98817204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98817204',
            'Perjalanan Wisata di Mamberano Raya',
            NULL,
            '915.98817204 Perjalanan Wisata di Mamberano Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mamberamo Tengah, Mamberamo Hulu, Rufaer, Mamberamo Tengah Timur, Mamberamo Hilir,"},{"type":"note","text":"Waropen Atas, Benuki, Sawai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":184,"raw_title":"915.98817204 Perjalanan Wisata di Mamberano Raya"}]'::jsonb,
            184,
            'Begitu juga tempat wisata/pariwisata Mamberamo Tengah, Mamberamo Hulu, Rufaer, Mamberamo Tengah Timur, Mamberamo Hilir,
Waropen Atas, Benuki, Sawai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98817304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98817304',
            'Perjalanan Wisata di Kabupaten Jayapura',
            NULL,
            '915.98817304 Perjalanan Wisata di Kabupaten Jayapura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sentani, Sentani Timur, Depapre, Sentani Barat, Kemtuk, Kemtuk Gresi, Nimboran, Nimbokrang,"},{"type":"note","text":"Unurun Guay, Demta, Kaureh, Ebungfa, Waibu, Nambluong, Yapsi, Airu, Raveni Rara, Gresi Selatan, Yokari"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":184,"raw_title":"915.98817304 Perjalanan Wisata di Kabupaten Jayapura"}]'::jsonb,
            184,
            'Begitu juga tempat wisata/pariwisata Sentani, Sentani Timur, Depapre, Sentani Barat, Kemtuk, Kemtuk Gresi, Nimboran, Nimbokrang,
Unurun Guay, Demta, Kaureh, Ebungfa, Waibu, Nambluong, Yapsi, Airu, Raveni Rara, Gresi Selatan, Yokari'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98817404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98817404',
            'Perjalanan Wisata di Kota Jayapura',
            NULL,
            '915.98817404 Perjalanan Wisata di Kota Jayapura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988174' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Jayapura Utara, Jayapura Selatan, Abepura, Muara Tami, Heram"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":184,"raw_title":"915.98817404 Perjalanan Wisata di Kota Jayapura"}]'::jsonb,
            184,
            'Begitu juga tempat wisata/pariwisata Jayapura Utara, Jayapura Selatan, Abepura, Muara Tami, Heram'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98817504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98817504',
            'Perjalanan Wisata di Keerom',
            NULL,
            '915.98817504 Perjalanan Wisata di Keerom',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988175' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Waris, Arso, Senggi, Web, Skanto, Arso Timur, Towe"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":184,"raw_title":"915.98817504 Perjalanan Wisata di Keerom"}]'::jsonb,
            184,
            'Begitu juga tempat wisata/pariwisata Waris, Arso, Senggi, Web, Skanto, Arso Timur, Towe'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98818104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98818104',
            'Perjalanan Wisata di Asmat',
            NULL,
            '915.98818104 Perjalanan Wisata di Asmat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Agats, Atsj, Sawa Erma, Akat, Fayit, Pantai Kasuari, Suator, Suru-Suru, Kolf Braza, Unir Sirau,"},{"type":"note","text":"Joerat, Pulau Tiga, Jetsy, Der Koumur, Kopay, Safan, Sirets, Ayip, Betebamu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":185,"raw_title":"915.98818104 Perjalanan Wisata di Asmat"}]'::jsonb,
            185,
            'Begitu juga tempat wisata/pariwisata Agats, Atsj, Sawa Erma, Akat, Fayit, Pantai Kasuari, Suator, Suru-Suru, Kolf Braza, Unir Sirau,
Joerat, Pulau Tiga, Jetsy, Der Koumur, Kopay, Safan, Sirets, Ayip, Betebamu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98818204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98818204',
            'Perjalanan Wisata di Yahukimo',
            NULL,
            '915.98818204 Perjalanan Wisata di Yahukimo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kurima, Anggruk, Ninia, Silimo, Samenage, Nalca, Dekai, Obio, Suru Suru, Wusama, Amuma,"},{"type":"note","text":"Musaik, Pasema, Hogio, Mugi, Soba, Werima, Tangma, Ukha, Panggema, Kosarek, Nipsan, Ubahak, Pronggoli, Walma, Yahuliambut,"},{"type":"note","text":"Hereapini, Ubalihi, Talambo, Puldama, Endomen, Kona, Dirwemna, Holuon, Lolat, Soloikma, Sela, Korupun, Langda, Bomela,"},{"type":"note","text":"Suntamon, Seredela, Sobaham, Kabianggama, Kwelemdua, Kwikma, Hilipuk, Duram, Yogosem, Kayo, Sumo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":185,"raw_title":"915.98818204 Perjalanan Wisata di Yahukimo"}]'::jsonb,
            185,
            'Begitu juga tempat wisata/pariwisata Kurima, Anggruk, Ninia, Silimo, Samenage, Nalca, Dekai, Obio, Suru Suru, Wusama, Amuma,
Musaik, Pasema, Hogio, Mugi, Soba, Werima, Tangma, Ukha, Panggema, Kosarek, Nipsan, Ubahak, Pronggoli, Walma, Yahuliambut,
Hereapini, Ubalihi, Talambo, Puldama, Endomen, Kona, Dirwemna, Holuon, Lolat, Soloikma, Sela, Korupun, Langda, Bomela,
Suntamon, Seredela, Sobaham, Kabianggama, Kwelemdua, Kwikma, Hilipuk, Duram, Yogosem, Kayo, Sumo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98818304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98818304',
            'Perjalanan Wisata di Pegunungan Bintang',
            NULL,
            '915.98818304 Perjalanan Wisata di Pegunungan Bintang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Oksibil, Kiwirok, Okbibab, Iwur, Batom, Borme, Kiwirok Timur, Aboy, Pepera, Bime, Alemsom,"},{"type":"note","text":"Okbape, Kalomdol, Oksop, Serambakon, Ok Aom, Kawor, Awinbon, Tarup, Okhika, Oksamol, Oklip, Okbemtau, Oksebang, Okbab,"},{"type":"note","text":"Batani, Weime, Murkim, Mofinop, Jetfa, Teiraplu, Eipumek, Pamek, Nongme"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":185,"raw_title":"915.98818304 Perjalanan Wisata di Pegunungan Bintang"}]'::jsonb,
            185,
            'Begitu juga tempat wisata/pariwisata Oksibil, Kiwirok, Okbibab, Iwur, Batom, Borme, Kiwirok Timur, Aboy, Pepera, Bime, Alemsom,
Okbape, Kalomdol, Oksop, Serambakon, Ok Aom, Kawor, Awinbon, Tarup, Okhika, Oksamol, Oklip, Okbemtau, Oksebang, Okbab,
Batani, Weime, Murkim, Mofinop, Jetfa, Teiraplu, Eipumek, Pamek, Nongme'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98819104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98819104',
            'Perjalanan Wisata di Boven Digoel',
            NULL,
            '915.98819104 Perjalanan Wisata di Boven Digoel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988191' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mandobo, Mindiptana, Waropko, Kouh, Jair, Bomakia, Kombut, Iniyandit, Arimop, Fofi, Ambatkwi,"},{"type":"note","text":"Manggelum, Firiwage, Yaniruma, Subur, Kombay, Ninati, Sesnuk, Ki, Kawagit"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":185,"raw_title":"915.98819104 Perjalanan Wisata di Boven Digoel"}]'::jsonb,
            185,
            'Begitu juga tempat wisata/pariwisata Mandobo, Mindiptana, Waropko, Kouh, Jair, Bomakia, Kombut, Iniyandit, Arimop, Fofi, Ambatkwi,
Manggelum, Firiwage, Yaniruma, Subur, Kombay, Ninati, Sesnuk, Ki, Kawagit'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98819204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98819204',
            'Perjalanan Wisata di Mappi',
            NULL,
            '915.98819204 Perjalanan Wisata di Mappi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988192' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Obaa, Mambioman Bapai, Citak- Mitak, Edera, Haju, Assue, Kaibar, Passue, Minyamur, Venaha,"},{"type":"note","text":"Syahcame, Yakomi, Bamgi, Passue Bawah, Ti Zain"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":185,"raw_title":"915.98819204 Perjalanan Wisata di Mappi"}]'::jsonb,
            185,
            'Begitu juga tempat wisata/pariwisata Obaa, Mambioman Bapai, Citak- Mitak, Edera, Haju, Assue, Kaibar, Passue, Minyamur, Venaha,
Syahcame, Yakomi, Bamgi, Passue Bawah, Ti Zain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98819304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98819304',
            'Perjalanan Wisata di Merauke',
            NULL,
            '915.98819304 Perjalanan Wisata di Merauke',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988193' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Merauke, Muting, Okaba, Kimaam, Semangga, Tanah Miring, Jagebob, Sota, Ulilin, Elikobal, Kurik,"},{"type":"note","text":"Naukenjerai, Animha, Malind, Tubang, Ngguti, Kaptel, Tabonji, Waan, Ilwayab"},{"type":"note","text":"Geografi Papua Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":185,"raw_title":"915.98819304 Perjalanan Wisata di Merauke"}]'::jsonb,
            185,
            'Begitu juga tempat wisata/pariwisata Merauke, Muting, Okaba, Kimaam, Semangga, Tanah Miring, Jagebob, Sota, Ulilin, Elikobal, Kurik,
Naukenjerai, Animha, Malind, Tubang, Ngguti, Kaptel, Tabonji, Waan, Ilwayab
Geografi Papua Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98831104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98831104',
            'Perjalanan Wisata di Raja Ampat',
            NULL,
            '915.98831104 Perjalanan Wisata di Raja Ampat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988311' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Misool (Misool Utara), Waigeo Utara, Waigeo Selatan, Salawati Utara, Kepulauan Ayau, Misool"},{"type":"note","text":"Timur, Waigeo Barat, Waigeo Timur, Teluk Mayalibit, Kofiau, Meos Mansar, Selat Sagawin, Misool Selatan, Warwarbomi, Waigeo Barat,"},{"type":"note","text":"Kepulauan, Misool Barat, Kepulauan Sembilan, Kota Waisai, Tiplol Mayalibit, Batanta Utara, Salawati Barat, Salawati Tengah, Supnin,"},{"type":"note","text":"Ayau, Batanta Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":188,"raw_title":"915.98831104 Perjalanan Wisata di Raja Ampat"}]'::jsonb,
            188,
            'Begitu juga tempat wisata/pariwisata Misool (Misool Utara), Waigeo Utara, Waigeo Selatan, Salawati Utara, Kepulauan Ayau, Misool
Timur, Waigeo Barat, Waigeo Timur, Teluk Mayalibit, Kofiau, Meos Mansar, Selat Sagawin, Misool Selatan, Warwarbomi, Waigeo Barat,
Kepulauan, Misool Barat, Kepulauan Sembilan, Kota Waisai, Tiplol Mayalibit, Batanta Utara, Salawati Barat, Salawati Tengah, Supnin,
Ayau, Batanta Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98831204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98831204',
            'Perjalanan Wisata di Kabupaten Sorong',
            NULL,
            '915.98831204 Perjalanan Wisata di Kabupaten Sorong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988312' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Makbon, Beraur, Salawati, Seget, Aimas, Klamono, Sayosa, Segun, Mayamuk, Salawati Selatan,"},{"type":"note","text":"Klabot, Klawak, Kwoor, Maudus, Mariat, Klayili, Klaso, Moisegen"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":188,"raw_title":"915.98831204 Perjalanan Wisata di Kabupaten Sorong"}]'::jsonb,
            188,
            'Begitu juga tempat wisata/pariwisata Makbon, Beraur, Salawati, Seget, Aimas, Klamono, Sayosa, Segun, Mayamuk, Salawati Selatan,
Klabot, Klawak, Kwoor, Maudus, Mariat, Klayili, Klaso, Moisegen'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98831304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98831304',
            'Perjalanan Wisata di Kota Sorong',
            NULL,
            '915.98831304 Perjalanan Wisata di Kota Sorong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988313' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sorong, Sorong Timur, Sorong Barat, Sorong Kepulauan, Sorong Utara, Sorong Manoi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":189,"raw_title":"915.98831304 Perjalanan Wisata di Kota Sorong"}]'::jsonb,
            189,
            'Begitu juga tempat wisata/pariwisata Sorong, Sorong Timur, Sorong Barat, Sorong Kepulauan, Sorong Utara, Sorong Manoi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98831404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98831404',
            'Perjalanan Wisata di Tambraw',
            NULL,
            '915.98831404 Perjalanan Wisata di Tambraw',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988314' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Fef, Miyah, Yembun, Kwoor, Sausapor, Abun, Syujak, Moraid, Kebar, Amberbaken, Senopi,"},{"type":"note","text":"Mubrani"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":189,"raw_title":"915.98831404 Perjalanan Wisata di Tambraw"}]'::jsonb,
            189,
            'Begitu juga tempat wisata/pariwisata Fef, Miyah, Yembun, Kwoor, Sausapor, Abun, Syujak, Moraid, Kebar, Amberbaken, Senopi,
Mubrani'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98831504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98831504',
            'Perjalanan Wisata di Maybrat',
            NULL,
            '915.98831504 Perjalanan Wisata di Maybrat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988315' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Aifat, Aifat Utara, Aifat Timur, Aifat Selatan, Aitinyo Barat, Aitinyo, Aitinyo Utara, Ayamaru, Ayamaru"},{"type":"note","text":"Utara, Ayamaru Timur, Mare, Aifat Timur Tengah, Aifat Timur Jauh, Aifat Timur Selatan, Ayamaru Jaya, Ayamaru Selatan Jaya, Ayamaru"},{"type":"note","text":"Timur Selatan, Ayamaru Utara Timur, Ayamaru Tengah, Ayamaru Barat, Aitinyo Tengah, Aitinyo Raya, Mare Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":189,"raw_title":"915.98831504 Perjalanan Wisata di Maybrat"}]'::jsonb,
            189,
            'Begitu juga tempat wisata/pariwisata Aifat, Aifat Utara, Aifat Timur, Aifat Selatan, Aitinyo Barat, Aitinyo, Aitinyo Utara, Ayamaru, Ayamaru
Utara, Ayamaru Timur, Mare, Aifat Timur Tengah, Aifat Timur Jauh, Aifat Timur Selatan, Ayamaru Jaya, Ayamaru Selatan Jaya, Ayamaru
Timur Selatan, Ayamaru Utara Timur, Ayamaru Tengah, Ayamaru Barat, Aitinyo Tengah, Aitinyo Raya, Mare Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98831604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98831604',
            'Perjalanan Wisata di Sorong Selatan',
            NULL,
            '915.98831604 Perjalanan Wisata di Sorong Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988316' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Teminabuan, Inanwatan, Sawiat, Kokoda, Moswaren, Seremuk, Wayer, Kais, Konda, Matemani,"},{"type":"note","text":"Kokoda Utara, Saifi, Fokour"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":189,"raw_title":"915.98831604 Perjalanan Wisata di Sorong Selatan"}]'::jsonb,
            189,
            'Begitu juga tempat wisata/pariwisata Teminabuan, Inanwatan, Sawiat, Kokoda, Moswaren, Seremuk, Wayer, Kais, Konda, Matemani,
Kokoda Utara, Saifi, Fokour'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98832104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98832104',
            'Perjalanan Wisata di Fakfak',
            NULL,
            '915.98832104 Perjalanan Wisata di Fakfak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Fakfak, Fakfak Barat, Fakfak Timur, Kokas, Fakfak Tengah, Karas, Bomberay, Kramongmongga,"},{"type":"note","text":"Teluk Patipi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":189,"raw_title":"915.98832104 Perjalanan Wisata di Fakfak"}]'::jsonb,
            189,
            'Begitu juga tempat wisata/pariwisata Fakfak, Fakfak Barat, Fakfak Timur, Kokas, Fakfak Tengah, Karas, Bomberay, Kramongmongga,
Teluk Patipi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98832204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98832204',
            'Perjalanan Wisata di Teluk Bintuni',
            NULL,
            '915.98832204 Perjalanan Wisata di Teluk Bintuni',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bintuni, Merdey, Babo, Aranday, Moskona Selatan, Moskona Utara, Wamesa, Fafurwar, Tembuni,"},{"type":"note","text":"Kuri, Manimeri, Tuhiba, Dataran Beimes, Sumuri, Kaitaro, Aroba, Masyeta, Biscoop, Tomu, Kamundan, Weriagar, Moskona Barat,"},{"type":"note","text":"Meyado, Moskona Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":189,"raw_title":"915.98832204 Perjalanan Wisata di Teluk Bintuni"}]'::jsonb,
            189,
            'Begitu juga tempat wisata/pariwisata Bintuni, Merdey, Babo, Aranday, Moskona Selatan, Moskona Utara, Wamesa, Fafurwar, Tembuni,
Kuri, Manimeri, Tuhiba, Dataran Beimes, Sumuri, Kaitaro, Aroba, Masyeta, Biscoop, Tomu, Kamundan, Weriagar, Moskona Barat,
Meyado, Moskona Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98832304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98832304',
            'Perjalanan Wisata di Manokwari',
            NULL,
            '915.98832304 Perjalanan Wisata di Manokwari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Warmare, Prafi, Masni, Minyambouw, Manokwari Barat, Manokwari Timur, Manokwari Utara,"},{"type":"note","text":"Manokwari Selatan, Tanah Rubuh, Sidey, Hink"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":190,"raw_title":"915.98832304 Perjalanan Wisata di Manokwari"}]'::jsonb,
            190,
            'Begitu juga tempat wisata/pariwisata Warmare, Prafi, Masni, Minyambouw, Manokwari Barat, Manokwari Timur, Manokwari Utara,
Manokwari Selatan, Tanah Rubuh, Sidey, Hink'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98832404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98832404',
            'Perjalanan Wisata di Manokwari Selatan',
            NULL,
            '915.98832404 Perjalanan Wisata di Manokwari Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Ransiki, Oransbari, Neney, Dataran Isim, Momi Waren, Tohota"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":190,"raw_title":"915.98832404 Perjalanan Wisata di Manokwari Selatan"}]'::jsonb,
            190,
            'Begitu juga tempat wisata/pariwisata Ransiki, Oransbari, Neney, Dataran Isim, Momi Waren, Tohota'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98832504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98832504',
            'Perjalanan Wisata di Pegunungan Arfak',
            NULL,
            '915.98832504 Perjalanan Wisata di Pegunungan Arfak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Anggi, Anggi Gida, Membey, Sururey, Didohu, Taige, Catubouw, Testega"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":190,"raw_title":"915.98832504 Perjalanan Wisata di Pegunungan Arfak"}]'::jsonb,
            190,
            'Begitu juga tempat wisata/pariwisata Anggi, Anggi Gida, Membey, Sururey, Didohu, Taige, Catubouw, Testega'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98833104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98833104',
            'Perjalanan Wisata di Kaimana',
            NULL,
            '915.98833104 Perjalanan Wisata di Kaimana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kaimana, Buruway, Teluk Arguni Atas, Teluk Etna, Kambrau, Teluk Arguni Bawah, Yamor"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":190,"raw_title":"915.98833104 Perjalanan Wisata di Kaimana"}]'::jsonb,
            190,
            'Begitu juga tempat wisata/pariwisata Kaimana, Buruway, Teluk Arguni Atas, Teluk Etna, Kambrau, Teluk Arguni Bawah, Yamor'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98833204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98833204',
            'Perjalanan Wisata di Teluk Wondama',
            NULL,
            '915.98833204 Perjalanan Wisata di Teluk Wondama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wasior, Windesi, Teluk Duairi, Wondiboy, Wamesa, Rumberpon, Naikere, Rasici, Kuri Wamesa,"},{"type":"note","text":"Roon, Roswar, Nikiwar, Soug Jaya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":190,"raw_title":"915.98833204 Perjalanan Wisata di Teluk Wondama"}]'::jsonb,
            190,
            'Begitu juga tempat wisata/pariwisata Wasior, Windesi, Teluk Duairi, Wondiboy, Wamesa, Rumberpon, Naikere, Rasici, Kuri Wamesa,
Roon, Roswar, Nikiwar, Soug Jaya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.598323104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.598323104',
            'Perjalanan Wisata di Kabupaten Pontianak',
            NULL,
            '915.598323104 Perjalanan Wisata di Kabupaten Pontianak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.5983231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mempawah Hilir, Toho, Sungai Pinyuh, Siantan, Sungai Kunyit, Mempawah Timur, Anjongan,"},{"type":"note","text":"Sadaniang, Segedong"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":106,"raw_title":"915.598323104 Perjalanan Wisata di Kabupaten Pontianak"}]'::jsonb,
            106,
            'Begitu juga tempat wisata/pariwisata Mempawah Hilir, Toho, Sungai Pinyuh, Siantan, Sungai Kunyit, Mempawah Timur, Anjongan,
Sadaniang, Segedong'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981411104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981411104',
            'Perjalanan Wisata di Pekanbaru',
            NULL,
            '915.981411104 Perjalanan Wisata di Pekanbaru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9814111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sukajadi, Pekanbaru Kota, Sail, Lima Puluh, Senapelan, Rumbai, Bukit Raya, Tampan, Marpoyan"},{"type":"note","text":"Damai, Tenayan Raya, Payung Sekaki, Rumbai Pesisir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":31,"raw_title":"915.981411104 Perjalanan Wisata di Pekanbaru"}]'::jsonb,
            31,
            'Begitu juga tempat wisata/pariwisata Sukajadi, Pekanbaru Kota, Sail, Lima Puluh, Senapelan, Rumbai, Bukit Raya, Tampan, Marpoyan
Damai, Tenayan Raya, Payung Sekaki, Rumbai Pesisir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981411204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981411204',
            'Perjalanan Wisata di Kampar',
            NULL,
            '915.981411204 Perjalanan Wisata di Kampar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9814112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bangkinang, Kampar, Tambang, XIII Koto Kampar, Kuok, Siak Hulu, Kampar Kiri, Kampar Kiri Hilir,"},{"type":"note","text":"Kampar Kiri Hulu, Tapung, Tapung Hilir, Tapung Hulu, Salo, Rumbio Jaya, Bangkinang Seberang, Perhentian Raja, Kampar Timur,"},{"type":"note","text":"Kampar Utara, Kampar Kiri Tengah, Gunung Sahilan, Koto Kampar Hulu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":31,"raw_title":"915.981411204 Perjalanan Wisata di Kampar"}]'::jsonb,
            31,
            'Begitu juga tempat wisata/pariwisata Bangkinang, Kampar, Tambang, XIII Koto Kampar, Kuok, Siak Hulu, Kampar Kiri, Kampar Kiri Hilir,
Kampar Kiri Hulu, Tapung, Tapung Hilir, Tapung Hulu, Salo, Rumbio Jaya, Bangkinang Seberang, Perhentian Raja, Kampar Timur,
Kampar Utara, Kampar Kiri Tengah, Gunung Sahilan, Koto Kampar Hulu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981412104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981412104',
            'Perjalanan Wisata di Pelalawan',
            NULL,
            '915.981412104 Perjalanan Wisata di Pelalawan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9814121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Ukui, Pangkalan Kerinci, Pangkalan Kuras, Pangkalan Lesung, Langgam, Pelalawan, Kerumutan,"},{"type":"note","text":"Bunut, Teluk Meranti, Kuala Kampar, Bandar Sei Kijang, Bandar Petalangan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":31,"raw_title":"915.981412104 Perjalanan Wisata di Pelalawan"}]'::jsonb,
            31,
            'Begitu juga tempat wisata/pariwisata Ukui, Pangkalan Kerinci, Pangkalan Kuras, Pangkalan Lesung, Langgam, Pelalawan, Kerumutan,
Bunut, Teluk Meranti, Kuala Kampar, Bandar Sei Kijang, Bandar Petalangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981412204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981412204',
            'Perjalanan Wisata di Siak',
            NULL,
            '915.981412204 Perjalanan Wisata di Siak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9814122' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Siak, Sungai Apit, Minas, Tualang, Sungai Mandau, Dayun, Kerinci Kanan, Bunga Raya, Koto"},{"type":"note","text":"Gasib, Kandis, Lubuk Dalam, Sabak Auh, Mempura, Pusako"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":31,"raw_title":"915.981412204 Perjalanan Wisata di Siak"}]'::jsonb,
            31,
            'Begitu juga tempat wisata/pariwisata Siak, Sungai Apit, Minas, Tualang, Sungai Mandau, Dayun, Kerinci Kanan, Bunga Raya, Koto
Gasib, Kandis, Lubuk Dalam, Sabak Auh, Mempura, Pusako'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981413104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981413104',
            'Perjalanan Wisata di Bengkalis',
            NULL,
            '915.981413104 Perjalanan Wisata di Bengkalis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9814131' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bengkalis, Bantan, Bukit Batu, Mandau, Rupat, Rupat Utara, Siak Kecil, Pinggir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":32,"raw_title":"915.981413104 Perjalanan Wisata di Bengkalis"}]'::jsonb,
            32,
            'Begitu juga tempat wisata/pariwisata Bengkalis, Bantan, Bukit Batu, Mandau, Rupat, Rupat Utara, Siak Kecil, Pinggir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981413204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981413204',
            'Perjalanan Wisata di Kepulauan Meranti',
            NULL,
            '915.981413204 Perjalanan Wisata di Kepulauan Meranti',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9814132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tebing Tinggi, Rangsang Barat, Rangsang, Tebing Tinggi Barat, Merbau, Pulaumerbau, Tebing"},{"type":"note","text":"Tinggi Timur, Tasik Putri Puyu, Rangsang Pesisir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":32,"raw_title":"915.981413204 Perjalanan Wisata di Kepulauan Meranti"}]'::jsonb,
            32,
            'Begitu juga tempat wisata/pariwisata Tebing Tinggi, Rangsang Barat, Rangsang, Tebing Tinggi Barat, Merbau, Pulaumerbau, Tebing
Tinggi Timur, Tasik Putri Puyu, Rangsang Pesisir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981415104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981415104',
            'Perjalanan Wisata di Indragiri Hulu',
            NULL,
            '915.981415104 Perjalanan Wisata di Indragiri Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9814151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Rengat, Rengat Barat, Kelayang, Pasir Penyu, Peranap, Siberida, Batang Cenaku, Batang"},{"type":"note","text":"Gangsal, Lirik, Kuala Cenaku, Sungai Lala, Lubuk Batu Jaya, Rakit Kulim, Batang Peranap"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":32,"raw_title":"915.981415104 Perjalanan Wisata di Indragiri Hulu"}]'::jsonb,
            32,
            'Begitu juga tempat wisata/pariwisata Rengat, Rengat Barat, Kelayang, Pasir Penyu, Peranap, Siberida, Batang Cenaku, Batang
Gangsal, Lirik, Kuala Cenaku, Sungai Lala, Lubuk Batu Jaya, Rakit Kulim, Batang Peranap'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981415204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981415204',
            'Perjalanan Wisata di Indragiri Hilir',
            NULL,
            '915.981415204 Perjalanan Wisata di Indragiri Hilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9814152' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Reteh, Enok, Kuala Indragiri, Tembilahan, Tempuling, Gaung Anak Serka, Mandah, Kateman,"},{"type":"note","text":"Keritang, Tanah Merah, Batang Tuaka, Gaung, Tembilahan Hulu, Kemuning, Pelangiran, Teluk Belengkong, Pulau Burung, Concong,"},{"type":"note","text":"Kempas, Sungai Batang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":32,"raw_title":"915.981415204 Perjalanan Wisata di Indragiri Hilir"}]'::jsonb,
            32,
            'Begitu juga tempat wisata/pariwisata Reteh, Enok, Kuala Indragiri, Tembilahan, Tempuling, Gaung Anak Serka, Mandah, Kateman,
Keritang, Tanah Merah, Batang Tuaka, Gaung, Tembilahan Hulu, Kemuning, Pelangiran, Teluk Belengkong, Pulau Burung, Concong,
Kempas, Sungai Batang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981416104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981416104',
            'Perjalanan Wisata di Rokan Hilir',
            NULL,
            '915.981416104 Perjalanan Wisata di Rokan Hilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9814161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kubu, Bangko, Tanah Putih, Rimba Melintang, Bagan Sinembah, Pasir Limau Kapas, Sinaboi,"},{"type":"note","text":"Pujud, Tanah Putih Tanjung Melawan, Bangko Pusako, Simpang Kanan, Batu Hampar, Rantau Kopar, Pekaitan, Kubu Babussalam"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":33,"raw_title":"915.981416104 Perjalanan Wisata di Rokan Hilir"}]'::jsonb,
            33,
            'Begitu juga tempat wisata/pariwisata Kubu, Bangko, Tanah Putih, Rimba Melintang, Bagan Sinembah, Pasir Limau Kapas, Sinaboi,
Pujud, Tanah Putih Tanjung Melawan, Bangko Pusako, Simpang Kanan, Batu Hampar, Rantau Kopar, Pekaitan, Kubu Babussalam'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981416204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981416204',
            'Perjalanan Wisata di Rokan Hulu',
            NULL,
            '915.981416204 Perjalanan Wisata di Rokan Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9814162' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Ujung Batu, Rokan IV Koto, Rambah, Tambusai, Kepenuhan, Kunto Darussalam, Rambah Samo,"},{"type":"note","text":"Rambah Hilir, Tambusai Utara, Bangun Purba, Tandun, Kabun, Bonai Darussalam, Pagaran Tapah Darussalam, Kepenuhan Hulu,"},{"type":"note","text":"Pendalian IV Koto"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":33,"raw_title":"915.981416204 Perjalanan Wisata di Rokan Hulu"}]'::jsonb,
            33,
            'Begitu juga tempat wisata/pariwisata Ujung Batu, Rokan IV Koto, Rambah, Tambusai, Kepenuhan, Kunto Darussalam, Rambah Samo,
Rambah Hilir, Tambusai Utara, Bangun Purba, Tandun, Kabun, Bonai Darussalam, Pagaran Tapah Darussalam, Kepenuhan Hulu,
Pendalian IV Koto'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981611104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981611104',
            'Perjalanan Wisata di Ogan Komering Ulu',
            NULL,
            '915.981611104 Perjalanan Wisata di Ogan Komering Ulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sosoh Buay Rayap, Pengandonan, Peninjauan, Baturaja Barat, Baturaja Timur, Ulu Ogan,"},{"type":"note","text":"Semidang Aji, Lubuk Batang, Lengkiti, Sinar Peninjauan, Lubuk Raja, Muara Jaya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":43,"raw_title":"915.981611104 Perjalanan Wisata di Ogan Komering Ulu"}]'::jsonb,
            43,
            'Begitu juga tempat wisata/pariwisata Sosoh Buay Rayap, Pengandonan, Peninjauan, Baturaja Barat, Baturaja Timur, Ulu Ogan,
Semidang Aji, Lubuk Batang, Lengkiti, Sinar Peninjauan, Lubuk Raja, Muara Jaya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981611204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981611204',
            'Perjalanan Wisata di Ogan Komering Ulu Timur',
            NULL,
            '915.981611204 Perjalanan Wisata di Ogan Komering Ulu Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Martapura, Buay Madang, Belitang, Cempaka, Buay Pemuka Peliung, Madang Suku II, Madang"},{"type":"note","text":"Suku I, Semendawai Suku III, Belitang II, Belitang III, Bunga Mayang, Buay Madang Timur, Madang Suku III, Semendawai Barat,"},{"type":"note","text":"Semendawai Timur, Jayapura, Belitang Jaya, Belitang Madang Raya, Belitang Mulya, Buay Pemuka Bangsa Raja"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":43,"raw_title":"915.981611204 Perjalanan Wisata di Ogan Komering Ulu Timur"}]'::jsonb,
            43,
            'Begitu juga tempat wisata/pariwisata Martapura, Buay Madang, Belitang, Cempaka, Buay Pemuka Peliung, Madang Suku II, Madang
Suku I, Semendawai Suku III, Belitang II, Belitang III, Bunga Mayang, Buay Madang Timur, Madang Suku III, Semendawai Barat,
Semendawai Timur, Jayapura, Belitang Jaya, Belitang Madang Raya, Belitang Mulya, Buay Pemuka Bangsa Raja'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981611304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981611304',
            'Perjalanan Wisata di Ogan Komering Ulu Selatan',
            NULL,
            '915.981611304 Perjalanan Wisata di Ogan Komering Ulu Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Muara Dua, Pulau Beringin, Banding Agung, Muara Dua Kisam, Simpang, Buay Sandang Aji, Buay"},{"type":"note","text":"Runjung, Mekakau Ilir, Buay Pemaca, Kisam Tinggi, Kisam Ilir, Buay Pematang Ribu Ranau Tengah, Warkuk Ranau Selatan, Runjung"},{"type":"note","text":"Agung, Sungai Are, Sindang Danau, Buana Pemaca, Tiga Dihaji, Buay Rawan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":44,"raw_title":"915.981611304 Perjalanan Wisata di Ogan Komering Ulu Selatan"}]'::jsonb,
            44,
            'Begitu juga tempat wisata/pariwisata Muara Dua, Pulau Beringin, Banding Agung, Muara Dua Kisam, Simpang, Buay Sandang Aji, Buay
Runjung, Mekakau Ilir, Buay Pemaca, Kisam Tinggi, Kisam Ilir, Buay Pematang Ribu Ranau Tengah, Warkuk Ranau Selatan, Runjung
Agung, Sungai Are, Sindang Danau, Buana Pemaca, Tiga Dihaji, Buay Rawan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981612104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981612104',
            'Perjalanan Wisata di Pagar Alam',
            NULL,
            '915.981612104 Perjalanan Wisata di Pagar Alam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pagar Alam Utara, Pagar Alam Selatan, Dempo Utara, Dempo Selatan, Dempo Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":44,"raw_title":"915.981612104 Perjalanan Wisata di Pagar Alam"}]'::jsonb,
            44,
            'Begitu juga tempat wisata/pariwisata Pagar Alam Utara, Pagar Alam Selatan, Dempo Utara, Dempo Selatan, Dempo Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981612204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981612204',
            'Perjalanan Wisata di Lahat',
            NULL,
            '915.981612204 Perjalanan Wisata di Lahat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816122' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tanjungsakti Pumu, Jarai, Kota Agung, Pulaupinang, Merapi Barat, Lahat, Pajar Bulan, Mulak Ulu,"},{"type":"note","text":"Kikim Selatan, Kikim Timur, Kikim Tengah, Kikim Barat, Pseksu, Gumay Talang, Pagar Gunung, Merapi Timur, Tanjung Sakti Pumi,"},{"type":"note","text":"Gumay Ulu, Merapi Selatan, Tanjungtebat, Muarapayang, Sukamerindu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":44,"raw_title":"915.981612204 Perjalanan Wisata di Lahat"}]'::jsonb,
            44,
            'Begitu juga tempat wisata/pariwisata Tanjungsakti Pumu, Jarai, Kota Agung, Pulaupinang, Merapi Barat, Lahat, Pajar Bulan, Mulak Ulu,
Kikim Selatan, Kikim Timur, Kikim Tengah, Kikim Barat, Pseksu, Gumay Talang, Pagar Gunung, Merapi Timur, Tanjung Sakti Pumi,
Gumay Ulu, Merapi Selatan, Tanjungtebat, Muarapayang, Sukamerindu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981612304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981612304',
            'Perjalanan Wisata di Empat Lawang',
            NULL,
            '915.981612304 Perjalanan Wisata di Empat Lawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Muara Pinang, Pendopo, Ulu Musi, Tebing Tinggi, Lintang Kanan, Talang Padang, Pasemah Air"},{"type":"note","text":"Keruh, Sikap Dalam, Saling, Pendopo Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":44,"raw_title":"915.981612304 Perjalanan Wisata di Empat Lawang"}]'::jsonb,
            44,
            'Begitu juga tempat wisata/pariwisata Muara Pinang, Pendopo, Ulu Musi, Tebing Tinggi, Lintang Kanan, Talang Padang, Pasemah Air
Keruh, Sikap Dalam, Saling, Pendopo Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981613104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981613104',
            'Perjalanan Wisata di Lubuk Linggau',
            NULL,
            '915.981613104 Perjalanan Wisata di Lubuk Linggau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816131' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lubuk Linggau Timur I, Lubuk Linggau Barat I, Lubuk Linggau Selatan I, Lubuk Linggau Utara I,"},{"type":"note","text":"Lubuk Linggau Timur II, Lubuk Linggau Barat II, Lubuk Linggau Selatan II, Lubuk Linggau Utara II"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":44,"raw_title":"915.981613104 Perjalanan Wisata di Lubuk Linggau"}]'::jsonb,
            44,
            'Begitu juga tempat wisata/pariwisata Lubuk Linggau Timur I, Lubuk Linggau Barat I, Lubuk Linggau Selatan I, Lubuk Linggau Utara I,
Lubuk Linggau Timur II, Lubuk Linggau Barat II, Lubuk Linggau Selatan II, Lubuk Linggau Utara II'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981613204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981613204',
            'Perjalanan Wisata di Musi Rawas',
            NULL,
            '915.981613204 Perjalanan Wisata di Musi Rawas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tugumulyo, Muara Lakitan, Muara Kelingi, Jayaloka, Muara Beliti, BTL Ulu Terawas, Selangit,"},{"type":"note","text":"Megang Sakti, Purwodadi, BTS. Ulu, Tiang Pumpung Kepungut, Sumber Harta, Tuah Negeri, Suka Karya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":45,"raw_title":"915.981613204 Perjalanan Wisata di Musi Rawas"}]'::jsonb,
            45,
            'Begitu juga tempat wisata/pariwisata Tugumulyo, Muara Lakitan, Muara Kelingi, Jayaloka, Muara Beliti, BTL Ulu Terawas, Selangit,
Megang Sakti, Purwodadi, BTS. Ulu, Tiang Pumpung Kepungut, Sumber Harta, Tuah Negeri, Suka Karya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981613304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981613304',
            'Perjalanan Wisata di Musi Rawas Utara',
            NULL,
            '915.981613304 Perjalanan Wisata di Musi Rawas Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Rupit, Karang Jaya, Ulu Rawas, Karang Dapo, Rawas Ulu, Nibung, Rawas Ilir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":45,"raw_title":"915.981613304 Perjalanan Wisata di Musi Rawas Utara"}]'::jsonb,
            45,
            'Begitu juga tempat wisata/pariwisata Rupit, Karang Jaya, Ulu Rawas, Karang Dapo, Rawas Ulu, Nibung, Rawas Ilir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981614104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981614104',
            'Perjalanan Wisata di Prabumulih',
            NULL,
            '915.981614104 Perjalanan Wisata di Prabumulih',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Prabumulih Barat, Prabumulih Timur, Cambai, Rambang Kpk Tengah, Prabumulih Utara,"},{"type":"note","text":"Prabumulih Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":45,"raw_title":"915.981614104 Perjalanan Wisata di Prabumulih"}]'::jsonb,
            45,
            'Begitu juga tempat wisata/pariwisata Prabumulih Barat, Prabumulih Timur, Cambai, Rambang Kpk Tengah, Prabumulih Utara,
Prabumulih Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981614204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981614204',
            'Perjalanan Wisata di Muara Enim',
            NULL,
            '915.981614204 Perjalanan Wisata di Muara Enim',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816142' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tanjung Agung, Muara Enim, Rambang Dangku, Gunung Megang, Gelumbang, Lawang Kidul,"},{"type":"note","text":"Semende Darat Laut, Semende Darat Tengah, Semende Darat Ulu, Ujan Mas, Lubai, Rambang, Sungai Rotan, Lembak, Benakat,"},{"type":"note","text":"Kelekar, Muara Belida"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":45,"raw_title":"915.981614204 Perjalanan Wisata di Muara Enim"}]'::jsonb,
            45,
            'Begitu juga tempat wisata/pariwisata Tanjung Agung, Muara Enim, Rambang Dangku, Gunung Megang, Gelumbang, Lawang Kidul,
Semende Darat Laut, Semende Darat Tengah, Semende Darat Ulu, Ujan Mas, Lubai, Rambang, Sungai Rotan, Lembak, Benakat,
Kelekar, Muara Belida'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981614304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981614304',
            'Perjalanan Wisata di Penukal Abab Lematang Ilir',
            NULL,
            '915.981614304 Perjalanan Wisata di Penukal Abab Lematang Ilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Talang Ubi, Penukal Utara, Penukal, Abab, Tanah Abang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":45,"raw_title":"915.981614304 Perjalanan Wisata di Penukal Abab Lematang Ilir"}]'::jsonb,
            45,
            'Begitu juga tempat wisata/pariwisata Talang Ubi, Penukal Utara, Penukal, Abab, Tanah Abang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981616104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981616104',
            'Perjalanan Wisata di Ogan Ilir',
            NULL,
            '915.981616104 Perjalanan Wisata di Ogan Ilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Muara Kuang, Tanjung Batu, Tanjung Raja, Indralaya, Pemulutan, Rantau Alai, Indralaya Utara,"},{"type":"note","text":"Indralaya Selatan, Pemulutan Selatan, Pemulutan Barat, Rantau Panjang, Sungai Pinang, Kandis, Rambang Kuang, Lubuk Keliat,"},{"type":"note","text":"Payaraman"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":46,"raw_title":"915.981616104 Perjalanan Wisata di Ogan Ilir"}]'::jsonb,
            46,
            'Begitu juga tempat wisata/pariwisata Muara Kuang, Tanjung Batu, Tanjung Raja, Indralaya, Pemulutan, Rantau Alai, Indralaya Utara,
Indralaya Selatan, Pemulutan Selatan, Pemulutan Barat, Rantau Panjang, Sungai Pinang, Kandis, Rambang Kuang, Lubuk Keliat,
Payaraman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981616204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981616204',
            'Perjalanan Wisata di Palembang',
            NULL,
            '915.981616204 Perjalanan Wisata di Palembang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816162' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Ilir Barat II, Seberang Ulu I, Seberang Ulu II, Ilir Barat I, Ilir Timur I, Ilir Timur II, Sukarami, Sako,"},{"type":"note","text":"Kemuning, Kalidoni, Bukit Kecil, Gandus, Kertapati, Plaju, Alang-alang Lebar, Sematang Borang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":46,"raw_title":"915.981616204 Perjalanan Wisata di Palembang"}]'::jsonb,
            46,
            'Begitu juga tempat wisata/pariwisata Ilir Barat II, Seberang Ulu I, Seberang Ulu II, Ilir Barat I, Ilir Timur I, Ilir Timur II, Sukarami, Sako,
Kemuning, Kalidoni, Bukit Kecil, Gandus, Kertapati, Plaju, Alang-alang Lebar, Sematang Borang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981631104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981631104',
            'Perjalanan Wisata di Pangkal Pinang',
            NULL,
            '915.981631104 Perjalanan Wisata di Pangkal Pinang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816311' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bukitintan, Taman Sari, Pangkal Balam, Rangkui, Gerunggang, Gabek, Girimaya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":48,"raw_title":"915.981631104 Perjalanan Wisata di Pangkal Pinang"}]'::jsonb,
            48,
            'Begitu juga tempat wisata/pariwisata Bukitintan, Taman Sari, Pangkal Balam, Rangkui, Gerunggang, Gabek, Girimaya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981631204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981631204',
            'Perjalanan Wisata di Bangka',
            NULL,
            '915.981631204 Perjalanan Wisata di Bangka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816312' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sungailiat, Belinyu, Merawang, Mendo Barat, Pemali, Bakam, Riau Silip, Puding Besar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":48,"raw_title":"915.981631204 Perjalanan Wisata di Bangka"}]'::jsonb,
            48,
            'Begitu juga tempat wisata/pariwisata Sungailiat, Belinyu, Merawang, Mendo Barat, Pemali, Bakam, Riau Silip, Puding Besar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981631304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981631304',
            'Perjalanan Wisata di Bangka Barat',
            NULL,
            '915.981631304 Perjalanan Wisata di Bangka Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816313' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mentok, Simpang Teritip, Jebus, Kelapa, Tempilang, Parittiga"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":48,"raw_title":"915.981631304 Perjalanan Wisata di Bangka Barat"}]'::jsonb,
            48,
            'Begitu juga tempat wisata/pariwisata Mentok, Simpang Teritip, Jebus, Kelapa, Tempilang, Parittiga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981632104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981632104',
            'Perjalanan Wisata di Bangka Selatan',
            NULL,
            '915.981632104 Perjalanan Wisata di Bangka Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Toboali, Lepar Pongok, Air Gegas, Simpang Rimba, Payung, Tukak Sadai, Pulaubesar, Kepulauan"},{"type":"note","text":"Pongok"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":48,"raw_title":"915.981632104 Perjalanan Wisata di Bangka Selatan"}]'::jsonb,
            48,
            'Begitu juga tempat wisata/pariwisata Toboali, Lepar Pongok, Air Gegas, Simpang Rimba, Payung, Tukak Sadai, Pulaubesar, Kepulauan
Pongok'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981632204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981632204',
            'Perjalanan Wisata di Bangka Tengah',
            NULL,
            '915.981632204 Perjalanan Wisata di Bangka Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Koba, Pangkalan Baru, Sungai Selan, Simpang Katis, Namang, Lubuk Besar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":48,"raw_title":"915.981632204 Perjalanan Wisata di Bangka Tengah"}]'::jsonb,
            48,
            'Begitu juga tempat wisata/pariwisata Koba, Pangkalan Baru, Sungai Selan, Simpang Katis, Namang, Lubuk Besar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981633104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981633104',
            'Perjalanan Wisata di Belitung',
            NULL,
            '915.981633104 Perjalanan Wisata di Belitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tanjung Pandan, Membalong, Selat Nasik, Sijuk, Badau"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":48,"raw_title":"915.981633104 Perjalanan Wisata di Belitung"}]'::jsonb,
            48,
            'Begitu juga tempat wisata/pariwisata Tanjung Pandan, Membalong, Selat Nasik, Sijuk, Badau'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981633204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981633204',
            'Perjalanan Wisata di Belitung Timur',
            NULL,
            '915.981633204 Perjalanan Wisata di Belitung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Manggar, Gantung, Dendang, Kelapa Kampit, Damar, Simpang Renggiang, Simpang Pesak"},{"type":"note","text":"Geografi Bengkulu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":49,"raw_title":"915.981633204 Perjalanan Wisata di Belitung Timur"}]'::jsonb,
            49,
            'Begitu juga tempat wisata/pariwisata Manggar, Gantung, Dendang, Kelapa Kampit, Damar, Simpang Renggiang, Simpang Pesak
Geografi Bengkulu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '917.304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '917.304',
            'Perjalanan Wisata di Amerika Serikat',
            NULL,
            '917.304 Perjalanan Wisata di Amerika Serikat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '917.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":9,"raw_title":"917.304 Perjalanan Wisata di Amerika Serikat"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.904',
            'Perjalanan Wisata ke Dunia Extraterrestrial',
            NULL,
            '919.904 Perjalanan Wisata ke Dunia Extraterrestrial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Perjalanan ke luar bumi, perjalanan ke luar angkasa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":10,"raw_title":"919.904 Perjalanan Wisata ke Dunia Extraterrestrial"}]'::jsonb,
            10,
            'Perjalanan ke luar bumi, perjalanan ke luar angkasa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.9104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.9104',
            'Perjalanan ke Bulan',
            NULL,
            '919.9104 Perjalanan ke Bulan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":11,"raw_title":"919.9104 Perjalanan ke Bulan"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.9204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.9204',
            'Perjalanan ke Planet dan Satelit dalam Sistem Tata Surya',
            NULL,
            '919.9204 Perjalanan ke Planet dan Satelit dalam Sistem Tata Surya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":11,"raw_title":"919.9204 Perjalanan ke Planet dan Satelit dalam Sistem Tata Surya"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.9304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.9304',
            'Perjalanan ke Meteor dan Komet',
            NULL,
            '919.9304 Perjalanan ke Meteor dan Komet',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":11,"raw_title":"919.9304 Perjalanan ke Meteor dan Komet"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.9404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.9404',
            'Perjalanan ke Matahari',
            NULL,
            '919.9404 Perjalanan ke Matahari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":11,"raw_title":"919.9404 Perjalanan ke Matahari"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.92104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.92104',
            'Perjalanan ke Merkurius',
            NULL,
            '919.92104 Perjalanan ke Merkurius',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":11,"raw_title":"919.92104 Perjalanan ke Merkurius"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.92204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.92204',
            'Perjalanan ke Venus',
            NULL,
            '919.92204 Perjalanan ke Venus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":11,"raw_title":"919.92204 Perjalanan ke Venus"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.92304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.92304',
            'Perjalanan ke Mars',
            NULL,
            '919.92304 Perjalanan ke Mars',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":11,"raw_title":"919.92304 Perjalanan ke Mars"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.92404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.92404',
            'Perjalanan ke Asteroid',
            NULL,
            '919.92404 Perjalanan ke Asteroid',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":11,"raw_title":"919.92404 Perjalanan ke Asteroid"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.92504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.92504',
            'Perjalanan ke Jupiter',
            NULL,
            '919.92504 Perjalanan ke Jupiter',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":11,"raw_title":"919.92504 Perjalanan ke Jupiter"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.92604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.92604',
            'Perjalanan ke Saturnus',
            NULL,
            '919.92604 Perjalanan ke Saturnus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":11,"raw_title":"919.92604 Perjalanan ke Saturnus"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.92704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.92704',
            'Perjalanan ke Uranus',
            NULL,
            '919.92704 Perjalanan ke Uranus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":11,"raw_title":"919.92704 Perjalanan ke Uranus"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.92804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.92804',
            'Perjalanan ke Neptunus',
            NULL,
            '919.92804 Perjalanan ke Neptunus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":11,"raw_title":"919.92804 Perjalanan ke Neptunus"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.92904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.92904',
            'Perjalanan ke Pluto',
            NULL,
            '919.92904 Perjalanan ke Pluto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":11,"raw_title":"919.92904 Perjalanan ke Pluto"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '921.9116'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '921.9116',
            'Biografi Filsuf Indonesia, Biografi Psikolog Indonesia',
            NULL,
            '921.9116 Biografi Filsuf Indonesia, Biografi Psikolog Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '921.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi ahli filsafat Indonesia, biografi ahli psikologi Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga biografi motivator Indonesia."},{"type":"note","text":"Biografi Tokoh Agama"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":5,"raw_title":"921.9116 Biografi Filsuf Indonesia, Biografi Psikolog Indonesia"}]'::jsonb,
            5,
            'Biografi ahli filsafat Indonesia, biografi ahli psikologi Indonesia masuk ke kelas ini.
Begitu juga biografi motivator Indonesia.
Biografi Tokoh Agama'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.21',
            'Biografi Paus',
            NULL,
            '922.21 Biografi Paus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi pemimpin agama Katolik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":6,"raw_title":"922.21 Biografi Paus"}]'::jsonb,
            6,
            'Biografi pemimpin agama Katolik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.22',
            'Biografi Santa, Biografi Orang Suci',
            NULL,
            '922.22 Biografi Santa, Biografi Orang Suci',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":6,"raw_title":"922.22 Biografi Santa, Biografi Orang Suci"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.2598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.2598',
            'Biografi Tokoh Katolik dari Indonesia',
            NULL,
            '922.2598 Biografi Tokoh Katolik dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 922.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi tokoh Katolik Roma dari Provinsi Papua 922.259881 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":6,"raw_title":"922.2598 Biografi Tokoh Katolik dari Indonesia"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 922.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi tokoh Katolik Roma dari Provinsi Papua 922.259881 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.31',
            'Biografi Pemimpin Buruh',
            NULL,
            '923.31 Biografi Pemimpin Buruh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 923.31 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi pemimpin buruh dari New York 923.31747 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":9,"raw_title":"923.31 Biografi Pemimpin Buruh"}]'::jsonb,
            9,
            'Tambahkan pada nomor dasar 923.31 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi pemimpin buruh dari New York 923.31747 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.1598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.1598',
            'Biografi Kepala Negara Indonesia',
            NULL,
            '923.1598 Biografi Kepala Negara Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi Presiden Republik Indonesia masuk ke kelas ini."},{"type":"example","text":"Contoh: biografi Presiden Soekarno."},{"type":"note","text":"Nomor opsional: 92 + nama Presiden."},{"type":"note","text":"Begitu juga biografi raja dari Indonesia, biografi sultan dari Indonesia."},{"type":"note","text":"Tambahkan pada nomor dasar 923.1 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi Sultan Yogyakarta 923.159827 , biografi Sultan Ternate 923.15985423 ."},{"type":"note","text":"Nomor opsional: 92 + nama tokoh."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":8,"raw_title":"923.1598 Biografi Kepala Negara Indonesia"}]'::jsonb,
            8,
            'Biografi Presiden Republik Indonesia masuk ke kelas ini.
Contoh: biografi Presiden Soekarno.
Nomor opsional: 92 + nama Presiden.
Begitu juga biografi raja dari Indonesia, biografi sultan dari Indonesia.
Tambahkan pada nomor dasar 923.1 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi Sultan Yogyakarta 923.159827 , biografi Sultan Ternate 923.15985423 .
Nomor opsional: 92 + nama tokoh.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.2598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.2598',
            'Biografi Politikus, Biografi Politisi, Biogragi Ahli Politik, Biografi Ahli Pemerintahan dari Indonesia',
            NULL,
            '923.2598 Biografi Politikus, Biografi Politisi, Biogragi Ahli Politik, Biografi Ahli Pemerintahan dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi negarawan, biografi legislator, biografi senator, biografi anggota dewan, biografi duta, biografi diplomat, biografi gubernur,"},{"type":"note","text":"biografi walikota, biografi bupati dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga biografi wakil presiden dari Indonesia."},{"type":"note","text":"Tambahkan pada nomor dasar 923.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi anggota dewan dari Sumatera Barat 923.259813 , biografi politikus di Surabaya 923.25982861 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":9,"raw_title":"923.2598 Biografi Politikus, Biografi Politisi, Biogragi Ahli Politik, Biografi Ahli Pemerintahan dari Indonesia"}]'::jsonb,
            9,
            'Biografi negarawan, biografi legislator, biografi senator, biografi anggota dewan, biografi duta, biografi diplomat, biografi gubernur,
biografi walikota, biografi bupati dari Indonesia masuk ke kelas ini.
Begitu juga biografi wakil presiden dari Indonesia.
Tambahkan pada nomor dasar 923.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi anggota dewan dari Sumatera Barat 923.259813 , biografi politikus di Surabaya 923.25982861 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.3598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.3598',
            'Biografi Ekonom dan Ahli Ekonomi dari Indonesia',
            NULL,
            '923.3598 Biografi Ekonom dan Ahli Ekonomi dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 923.3 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ekonom dari Kota Yogyakarta 923.3598275 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":10,"raw_title":"923.3598 Biografi Ekonom dan Ahli Ekonomi dari Indonesia"}]'::jsonb,
            10,
            'Tambahkan pada nomor dasar 923.3 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ekonom dari Kota Yogyakarta 923.3598275 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.5598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.5598',
            'Biografi Ahli Administrasi Negara, Biografi Ahli Militer dari Indonesia',
            NULL,
            '923.5598 Biografi Ahli Administrasi Negara, Biografi Ahli Militer dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi panglima perang dari Indonesia, biografi jenderal dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga biografi pahlawan dari Indonesia, biografi pejuang dari Indonesia."},{"type":"note","text":"Tambahkan pada nomor dasar 923.5 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi pahlawan dan pejuang kemerdekaan dari Surabaya 923.55982861 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":11,"raw_title":"923.5598 Biografi Ahli Administrasi Negara, Biografi Ahli Militer dari Indonesia"}]'::jsonb,
            11,
            'Biografi panglima perang dari Indonesia, biografi jenderal dari Indonesia masuk ke kelas ini.
Begitu juga biografi pahlawan dari Indonesia, biografi pejuang dari Indonesia.
Tambahkan pada nomor dasar 923.5 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi pahlawan dan pejuang kemerdekaan dari Surabaya 923.55982861 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [915.98521104 … 923.5598] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
