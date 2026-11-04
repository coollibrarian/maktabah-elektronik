-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [912.598183 … 912.5981235] (Bagian 07 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598183'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598183',
            'Peta Lampung Selatan dan sekitarnya, Atlas Lampung Selatan dan sekitarnya',
            NULL,
            '912.598183 Peta Lampung Selatan dan sekitarnya, Atlas Lampung Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pesawaran, Bandar Lampung, dan Metro."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":27,"raw_title":"912.598183 Peta Lampung Selatan dan sekitarnya, Atlas Lampung Selatan dan sekitarnya"}]'::jsonb,
            27,
            'Begitu juga peta/atlas Pesawaran, Bandar Lampung, dan Metro.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598184'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598184',
            'Peta Lampung Timur dan Lampung Tengah, Atlas Lampung Timur dan Lampung Tengah',
            NULL,
            '912.598184 Peta Lampung Timur dan Lampung Tengah, Atlas Lampung Timur dan Lampung Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":28,"raw_title":"912.598184 Peta Lampung Timur dan Lampung Tengah, Atlas Lampung Timur dan Lampung Tengah"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598185'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598185',
            'Peta Tulang Bawang dan sekitarnya, Atlas Tulang Bawang dan sekitarnya',
            NULL,
            '912.598185 Peta Tulang Bawang dan sekitarnya, Atlas Tulang Bawang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tulang Bawang Barat dan Mesuji."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":28,"raw_title":"912.598185 Peta Tulang Bawang dan sekitarnya, Atlas Tulang Bawang dan sekitarnya"}]'::jsonb,
            28,
            'Begitu juga peta/atlas Tulang Bawang Barat dan Mesuji.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598221',
            'Peta Jakarta Pusat, Atlas Jakarta Pusat',
            NULL,
            '912.598221 Peta Jakarta Pusat, Atlas Jakarta Pusat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Gambir, Sawah Besar, Kemayoran, Senen, Cempaka Putih, Menteng, Tanah Abang, Johar Baru."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":29,"raw_title":"912.598221 Peta Jakarta Pusat, Atlas Jakarta Pusat"}]'::jsonb,
            29,
            'Begitu juga peta/atlas Gambir, Sawah Besar, Kemayoran, Senen, Cempaka Putih, Menteng, Tanah Abang, Johar Baru.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598222',
            'Peta Jakarta Utara, Atlas Jakarta Utara',
            NULL,
            '912.598222 Peta Jakarta Utara, Atlas Jakarta Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Penjaringan, Tanjung Priok, Koja, Cilincing, Pademangan, Kelapa Gading."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":30,"raw_title":"912.598222 Peta Jakarta Utara, Atlas Jakarta Utara"}]'::jsonb,
            30,
            'Begitu juga peta/atlas Penjaringan, Tanjung Priok, Koja, Cilincing, Pademangan, Kelapa Gading.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598223'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598223',
            'Peta Jakarta Barat, Atlas Jakarta Barat',
            NULL,
            '912.598223 Peta Jakarta Barat, Atlas Jakarta Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Cengkareng, Grogol Petamburan, Taman Sari, Tambora, Kebon Jeruk, Kalideres, Pal Merah, Kembangan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":30,"raw_title":"912.598223 Peta Jakarta Barat, Atlas Jakarta Barat"}]'::jsonb,
            30,
            'Begitu juga peta/atlas Cengkareng, Grogol Petamburan, Taman Sari, Tambora, Kebon Jeruk, Kalideres, Pal Merah, Kembangan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598224',
            'Peta Jakarta Selatan, Atlas Jakarta Selatan',
            NULL,
            '912.598224 Peta Jakarta Selatan, Atlas Jakarta Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tebet, Setiabudi, Mampang Prapatan, Pasar Minggu, Kebayoran Lama, Cilandak, Kebayoran Baru, Pancoran,"},{"type":"note","text":"Jagakarsa, Pesanggrahan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":30,"raw_title":"912.598224 Peta Jakarta Selatan, Atlas Jakarta Selatan"}]'::jsonb,
            30,
            'Begitu juga peta/atlas Tebet, Setiabudi, Mampang Prapatan, Pasar Minggu, Kebayoran Lama, Cilandak, Kebayoran Baru, Pancoran,
Jagakarsa, Pesanggrahan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598225'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598225',
            'Peta Jakarta Timur, Atlas Jakarta Timur',
            NULL,
            '912.598225 Peta Jakarta Timur, Atlas Jakarta Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Matraman, Pulogadung, Jatinegara, Kramatjati, Pasar Rebo, Cakung, Duren Sawit, Makasar, Ciracas, Cipayung."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":30,"raw_title":"912.598225 Peta Jakarta Timur, Atlas Jakarta Timur"}]'::jsonb,
            30,
            'Begitu juga peta/atlas Matraman, Pulogadung, Jatinegara, Kramatjati, Pasar Rebo, Cakung, Duren Sawit, Makasar, Ciracas, Cipayung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598226'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598226',
            'Peta Kepulauan Seribu, Atlas Kepulauan Seribu',
            NULL,
            '912.598226 Peta Kepulauan Seribu, Atlas Kepulauan Seribu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kepulauan Seribu Utara dan Kepulauan Seribu Selatan."},{"type":"note","text":"Peta Banten"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":30,"raw_title":"912.598226 Peta Kepulauan Seribu, Atlas Kepulauan Seribu"}]'::jsonb,
            30,
            'Begitu juga peta/atlas Kepulauan Seribu Utara dan Kepulauan Seribu Selatan.
Peta Banten'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598231',
            'Peta Pandeglang dan Lebak, Atlas Pandeglang dan Lebak',
            NULL,
            '912.598231 Peta Pandeglang dan Lebak, Atlas Pandeglang dan Lebak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59823' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":30,"raw_title":"912.598231 Peta Pandeglang dan Lebak, Atlas Pandeglang dan Lebak"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598232',
            'Peta Kabupaten Tangerang dan sekitarnya, Atlas Kabupaten Tangerang dan sekitarnya',
            NULL,
            '912.598232 Peta Kabupaten Tangerang dan sekitarnya, Atlas Kabupaten Tangerang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59823' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Tangerang dan Tangerang Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":31,"raw_title":"912.598232 Peta Kabupaten Tangerang dan sekitarnya, Atlas Kabupaten Tangerang dan sekitarnya"}]'::jsonb,
            31,
            'Begitu juga peta/atlas Kota Tangerang dan Tangerang Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598233'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598233',
            'Peta Serang dan sekitarnya, Atlas Serang dan sekitarnya',
            NULL,
            '912.598233 Peta Serang dan sekitarnya, Atlas Serang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59823' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":31,"raw_title":"912.598233 Peta Serang dan sekitarnya, Atlas Serang dan sekitarnya"}]'::jsonb,
            31,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598241',
            'Peta Kabupaten Bogor dan sekitarnya, Atlas Kabupaten Bogor dan sekitarnya',
            NULL,
            '912.598241 Peta Kabupaten Bogor dan sekitarnya, Atlas Kabupaten Bogor dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Bogor, Depok, Kabupaten Sukabumi, Kota Sukabumi, dan Cianjur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":32,"raw_title":"912.598241 Peta Kabupaten Bogor dan sekitarnya, Atlas Kabupaten Bogor dan sekitarnya"}]'::jsonb,
            32,
            'Begitu juga peta/atlas Kota Bogor, Depok, Kabupaten Sukabumi, Kota Sukabumi, dan Cianjur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598242',
            'Peta Kabupaten Bekasi dan sekitarnya, Atlas Kabupaten Bekasi dan sekitarnya',
            NULL,
            '912.598242 Peta Kabupaten Bekasi dan sekitarnya, Atlas Kabupaten Bekasi dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Bekasi, Karawang, Purwakarta, dan Subang."},{"type":"note","text":"Begitu juga peta/atlas Purwakarta, Campaka, Jatiluhur, Plered, Sukatani, Darangdan, Maniis, Tegalwaru, Wanayasa, Pasawahan,"},{"type":"note","text":"Bojong, Babakancikao, Bungursari, Cibatu, Sukasari, Pondoksalam, Kiarapedes."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":33,"raw_title":"912.598242 Peta Kabupaten Bekasi dan sekitarnya, Atlas Kabupaten Bekasi dan sekitarnya"},{"file":"Kelas 912.598.pdf","page":34,"raw_title":"912.598242 Peta Purwakarta, Atlas Purwakarta"}]'::jsonb,
            33,
            'Begitu juga peta/atlas Kota Bekasi, Karawang, Purwakarta, dan Subang.
Begitu juga peta/atlas Purwakarta, Campaka, Jatiluhur, Plered, Sukatani, Darangdan, Maniis, Tegalwaru, Wanayasa, Pasawahan,
Bojong, Babakancikao, Bungursari, Cibatu, Sukasari, Pondoksalam, Kiarapedes.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598243',
            'Peta Kabupaten Bandung dan sekitarnya, Atlas Kabupaten Bandung dan sekitarnya',
            NULL,
            '912.598243 Peta Kabupaten Bandung dan sekitarnya, Atlas Kabupaten Bandung dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Bandung, Bandung Barat, dan Cimahi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":34,"raw_title":"912.598243 Peta Kabupaten Bandung dan sekitarnya, Atlas Kabupaten Bandung dan sekitarnya"}]'::jsonb,
            34,
            'Begitu juga peta/atlas Kota Bandung, Bandung Barat, dan Cimahi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598244'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598244',
            'Peta Garut dan Sekitarnya, Atlas Garut dan Sekitarnya',
            NULL,
            '912.598244 Peta Garut dan Sekitarnya, Atlas Garut dan Sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Banjar, Ciamis, Sumedang, Tasikmalaya (Kabupaten), Tasikmalaya (Kota) dan Pangandaran."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":35,"raw_title":"912.598244 Peta Garut dan Sekitarnya, Atlas Garut dan Sekitarnya"}]'::jsonb,
            35,
            'Begitu juga peta/atlas Banjar, Ciamis, Sumedang, Tasikmalaya (Kabupaten), Tasikmalaya (Kota) dan Pangandaran.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598245'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598245',
            'Peta Kabupaten Cirebon dan sekitarnya, Atlas Kabupaten Cirebon dan sekitarnya',
            NULL,
            '912.598245 Peta Kabupaten Cirebon dan sekitarnya, Atlas Kabupaten Cirebon dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Cirebon, Indramayu, Kuningan, dan Majalengka."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":36,"raw_title":"912.598245 Peta Kabupaten Cirebon dan sekitarnya, Atlas Kabupaten Cirebon dan sekitarnya"}]'::jsonb,
            36,
            'Begitu juga peta/atlas Kota Cirebon, Indramayu, Kuningan, dan Majalengka.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598261'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598261',
            'Peta Kabupaten Tegal dan sekitarnya, Atlas Kabupaten Tegal dan sekitarnya',
            NULL,
            '912.598261 Peta Kabupaten Tegal dan sekitarnya, Atlas Kabupaten Tegal dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Tegal, Brebes dan Pemalang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":37,"raw_title":"912.598261 Peta Kabupaten Tegal dan sekitarnya, Atlas Kabupaten Tegal dan sekitarnya"}]'::jsonb,
            37,
            'Begitu juga peta/atlas Kota Tegal, Brebes dan Pemalang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598262',
            'Peta Banyumas dan sekitarnya, Atlas Banyumas dan sekitarnya',
            NULL,
            '912.598262 Peta Banyumas dan sekitarnya, Atlas Banyumas dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Cilacap dan Purbalingga."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":38,"raw_title":"912.598262 Peta Banyumas dan sekitarnya, Atlas Banyumas dan sekitarnya"}]'::jsonb,
            38,
            'Begitu juga peta/atlas Cilacap dan Purbalingga.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598263'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598263',
            'Peta Batang dan sekitarnya, Atlas Batang dan sekitarnya',
            NULL,
            '912.598263 Peta Batang dan sekitarnya, Atlas Batang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pekalongan (Kabupaten), Pekalongan (Kota), Kendal, dan Banjarnegara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":38,"raw_title":"912.598263 Peta Batang dan sekitarnya, Atlas Batang dan sekitarnya"}]'::jsonb,
            38,
            'Begitu juga peta/atlas Pekalongan (Kabupaten), Pekalongan (Kota), Kendal, dan Banjarnegara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598264'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598264',
            'Peta Purworejo dan sekitarnya, Atlas Purworejo dan sekitarnya',
            NULL,
            '912.598264 Peta Purworejo dan sekitarnya, Atlas Purworejo dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kebumen, Wonosobo, Kabupaten Magelang, dan Kota Magelang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":39,"raw_title":"912.598264 Peta Purworejo dan sekitarnya, Atlas Purworejo dan sekitarnya"}]'::jsonb,
            39,
            'Begitu juga peta/atlas Kebumen, Wonosobo, Kabupaten Magelang, dan Kota Magelang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598265'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598265',
            'Peta Kabupaten Semarang dan sekitarnya, Atlas Kabupaten Semarang dan sekitarnya',
            NULL,
            '912.598265 Peta Kabupaten Semarang dan sekitarnya, Atlas Kabupaten Semarang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Semarang, Salatiga, dan Temanggung."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":40,"raw_title":"912.598265 Peta Kabupaten Semarang dan sekitarnya, Atlas Kabupaten Semarang dan sekitarnya"}]'::jsonb,
            40,
            'Begitu juga peta/atlas Kota Semarang, Salatiga, dan Temanggung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598266'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598266',
            'Peta Kudus dan sekitarnya, Atlas Kudus dan sekitarnya',
            NULL,
            '912.598266 Peta Kudus dan sekitarnya, Atlas Kudus dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Demak, Jepara dan Pati."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":41,"raw_title":"912.598266 Peta Kudus dan sekitarnya, Atlas Kudus dan sekitarnya"}]'::jsonb,
            41,
            'Begitu juga peta/atlas Demak, Jepara dan Pati.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598267'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598267',
            'Peta Blora dan sekitarnya, Atlas Blora dan sekitarnya',
            NULL,
            '912.598267 Peta Blora dan sekitarnya, Atlas Blora dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Grobogan dan Rembang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":41,"raw_title":"912.598267 Peta Blora dan sekitarnya, Atlas Blora dan sekitarnya"}]'::jsonb,
            41,
            'Begitu juga peta/atlas Grobogan dan Rembang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598268'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598268',
            'Peta Sragen dan sekitarnya, Atlas Sragen dan sekitarnya',
            NULL,
            '912.598268 Peta Sragen dan sekitarnya, Atlas Sragen dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Karanganyar dan Boyolali."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":42,"raw_title":"912.598268 Peta Sragen dan sekitarnya, Atlas Sragen dan sekitarnya"}]'::jsonb,
            42,
            'Begitu juga peta/atlas Karanganyar dan Boyolali.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598269'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598269',
            'Peta Surakarta dan sekitarnya, Atlas Surakarta dan sekitarnya',
            NULL,
            '912.598269 Peta Surakarta dan sekitarnya, Atlas Surakarta dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Klaten, Wonogiri dan Sukoharjo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":42,"raw_title":"912.598269 Peta Surakarta dan sekitarnya, Atlas Surakarta dan sekitarnya"}]'::jsonb,
            42,
            'Begitu juga peta/atlas Klaten, Wonogiri dan Sukoharjo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598271'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598271',
            'Peta Kulon Progo, Atlas Kulon Progo',
            NULL,
            '912.598271 Peta Kulon Progo, Atlas Kulon Progo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Temon, Wates, Panjatan, Galur, Lendah, Sentolo, Pengasih, Kokap, Girimulyo, Nanggulan, Samigaluh,"},{"type":"note","text":"Kalibawang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":43,"raw_title":"912.598271 Peta Kulon Progo, Atlas Kulon Progo"}]'::jsonb,
            43,
            'Begitu juga peta/atlas Temon, Wates, Panjatan, Galur, Lendah, Sentolo, Pengasih, Kokap, Girimulyo, Nanggulan, Samigaluh,
Kalibawang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598272'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598272',
            'Peta Bantul, Atlas Bantul',
            NULL,
            '912.598272 Peta Bantul, Atlas Bantul',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Srandakan, Sanden, Kretek, Pundong, Bambang Lipuro, Pandak, Pajangan, Bantul, Jetis, Imogiri, Dlingo,"},{"type":"note","text":"Banguntapan, Pleret, Piyungan, Sewon, Kasihan, Sedayu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":43,"raw_title":"912.598272 Peta Bantul, Atlas Bantul"}]'::jsonb,
            43,
            'Begitu juga peta/atlas Srandakan, Sanden, Kretek, Pundong, Bambang Lipuro, Pandak, Pajangan, Bantul, Jetis, Imogiri, Dlingo,
Banguntapan, Pleret, Piyungan, Sewon, Kasihan, Sedayu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598273'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598273',
            'Peta Gunung Kidul, Atlas Gunung Kidul',
            NULL,
            '912.598273 Peta Gunung Kidul, Atlas Gunung Kidul',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Wonosari, Nglipar, Playen, Patuk, Paliyan, Panggang, Tepus, Semanu, Karangmojo, Ponjong, Rongkop, Semin,"},{"type":"note","text":"Ngawen, Gedangsari, Saptosari, Girisubo, Tanjungsari, Purwosari."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":43,"raw_title":"912.598273 Peta Gunung Kidul, Atlas Gunung Kidul"}]'::jsonb,
            43,
            'Begitu juga peta/atlas Wonosari, Nglipar, Playen, Patuk, Paliyan, Panggang, Tepus, Semanu, Karangmojo, Ponjong, Rongkop, Semin,
Ngawen, Gedangsari, Saptosari, Girisubo, Tanjungsari, Purwosari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598274'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598274',
            'Peta Sleman, Atlas Sleman',
            NULL,
            '912.598274 Peta Sleman, Atlas Sleman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Gamping, Godean, Moyudan, Minggir, Seyegan, Mlati, Depok, Berbah, Prambanan, Kalasan, Ngemplak, Ngaglik,"},{"type":"note","text":"Sleman, Tempel, Turi, Pakem, Cangkringan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":44,"raw_title":"912.598274 Peta Sleman, Atlas Sleman"}]'::jsonb,
            44,
            'Begitu juga peta/atlas Gamping, Godean, Moyudan, Minggir, Seyegan, Mlati, Depok, Berbah, Prambanan, Kalasan, Ngemplak, Ngaglik,
Sleman, Tempel, Turi, Pakem, Cangkringan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598275'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598275',
            'Peta Kota Yogyakarta, Atlas Kota Yogyakarta',
            NULL,
            '912.598275 Peta Kota Yogyakarta, Atlas Kota Yogyakarta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tegalrejo, Jetis, Gondokusuman, Danurejan, Gedongtengen, Ngampilan, Wirobrajan, Mantrijeron, Kraton,"},{"type":"note","text":"Gondomanan, Pakualaman, Mergangsan, Umbulharjo, Kotagede."},{"type":"note","text":"Peta Jawa Timur"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":44,"raw_title":"912.598275 Peta Kota Yogyakarta, Atlas Kota Yogyakarta"}]'::jsonb,
            44,
            'Begitu juga peta/atlas Tegalrejo, Jetis, Gondokusuman, Danurejan, Gedongtengen, Ngampilan, Wirobrajan, Mantrijeron, Kraton,
Gondomanan, Pakualaman, Mergangsan, Umbulharjo, Kotagede.
Peta Jawa Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598281'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598281',
            'Peta Ponorogo dan sekitarnya, Atlas Ponorogo dan sekitarnya',
            NULL,
            '912.598281 Peta Ponorogo dan sekitarnya, Atlas Ponorogo dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pacitan, Trenggalek, dan Tulungagung."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":44,"raw_title":"912.598281 Peta Ponorogo dan sekitarnya, Atlas Ponorogo dan sekitarnya"}]'::jsonb,
            44,
            'Begitu juga peta/atlas Pacitan, Trenggalek, dan Tulungagung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598282'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598282',
            'Peta Kabupaten Malang dan sekitarnya, Atlas Kabupaten Malang dan sekitarnya',
            NULL,
            '912.598282 Peta Kabupaten Malang dan sekitarnya, Atlas Kabupaten Malang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Malang, Kabupaten Blitar, Kota Blitar, Kabupaten Kediri, Kota Kediri, Batu, dan Lumajang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":45,"raw_title":"912.598282 Peta Kabupaten Malang dan sekitarnya, Atlas Kabupaten Malang dan sekitarnya"}]'::jsonb,
            45,
            'Begitu juga peta/atlas Kota Malang, Kabupaten Blitar, Kota Blitar, Kabupaten Kediri, Kota Kediri, Batu, dan Lumajang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598283'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598283',
            'Peta Kabupaten Madiun dan sekitarnya, Atlas Kabupaten Madiun dan sekitarnya',
            NULL,
            '912.598283 Peta Kabupaten Madiun dan sekitarnya, Atlas Kabupaten Madiun dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Madiun, Ngawi, Nganjuk, dan Magetan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":46,"raw_title":"912.598283 Peta Kabupaten Madiun dan sekitarnya, Atlas Kabupaten Madiun dan sekitarnya"}]'::jsonb,
            46,
            'Begitu juga peta/atlas Kota Madiun, Ngawi, Nganjuk, dan Magetan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598284'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598284',
            'Peta Bojonegoro dan sekitarnya, Atlas Bojonegoro dan sekitarnya',
            NULL,
            '912.598284 Peta Bojonegoro dan sekitarnya, Atlas Bojonegoro dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bojonegoro, Tuban, dan Lamongan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":47,"raw_title":"912.598284 Peta Bojonegoro dan sekitarnya, Atlas Bojonegoro dan sekitarnya"}]'::jsonb,
            47,
            'Begitu juga peta/atlas Bojonegoro, Tuban, dan Lamongan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598285',
            'Peta Kabupaten Mojokerto dan sekitarnya, Atlas Kabupaten Mojokerto dan sekitarnya',
            NULL,
            '912.598285 Peta Kabupaten Mojokerto dan sekitarnya, Atlas Kabupaten Mojokerto dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Mojokerto, Jombang, dan Gresik."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":47,"raw_title":"912.598285 Peta Kabupaten Mojokerto dan sekitarnya, Atlas Kabupaten Mojokerto dan sekitarnya"}]'::jsonb,
            47,
            'Begitu juga peta/atlas Kota Mojokerto, Jombang, dan Gresik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598286'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598286',
            'Peta Surabaya dan sekitarnya, Atlas Surabaya dan sekitarnya',
            NULL,
            '912.598286 Peta Surabaya dan sekitarnya, Atlas Surabaya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sidoarjo, Kabupaten Pasuruan, dan Kota Pasuruan."},{"type":"note","text":"Begitu juga peta/atlas kawasan Gerbangkertasusila (Gresik, Bangkalan, Mojokerto, Surabaya, Sidoarjo, Lamongan)."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta/atlas Gresik; kelaskan di nomor 912.5982854 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta/atlas Bangkalan; kelaskan di nomor 912.5982891 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta/atlas Kabupaten Mojokerto; kelaskan di nomor 912.5982851 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta/atlas Kota Mojokerto; kelaskan di nomor 912.5982852 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta/atlas Sidoarjo; kelaskan di nomor 912.5982862 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk peta/atlas Lamongan; kelaskan di nomor 912.5982843 ."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":48,"raw_title":"912.598286 Peta Surabaya dan sekitarnya, Atlas Surabaya dan sekitarnya"}]'::jsonb,
            48,
            'Begitu juga peta/atlas Sidoarjo, Kabupaten Pasuruan, dan Kota Pasuruan.
Begitu juga peta/atlas kawasan Gerbangkertasusila (Gresik, Bangkalan, Mojokerto, Surabaya, Sidoarjo, Lamongan).
Jangan digunakan untuk peta/atlas Gresik; kelaskan di nomor 912.5982854 .
Jangan digunakan untuk peta/atlas Bangkalan; kelaskan di nomor 912.5982891 .
Jangan digunakan untuk peta/atlas Kabupaten Mojokerto; kelaskan di nomor 912.5982851 .
Jangan digunakan untuk peta/atlas Kota Mojokerto; kelaskan di nomor 912.5982852 .
Jangan digunakan untuk peta/atlas Sidoarjo; kelaskan di nomor 912.5982862 .
Jangan digunakan untuk peta/atlas Lamongan; kelaskan di nomor 912.5982843 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598287'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598287',
            'Peta Bondowoso dan sekitarnya, Atlas Bondowoso dan sekitarnya',
            NULL,
            '912.598287 Peta Bondowoso dan sekitarnya, Atlas Bondowoso dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Situbondo, Kabupaten Probolinggo, dan Kota Probolinggo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":49,"raw_title":"912.598287 Peta Bondowoso dan sekitarnya, Atlas Bondowoso dan sekitarnya"}]'::jsonb,
            49,
            'Begitu juga peta/atlas Situbondo, Kabupaten Probolinggo, dan Kota Probolinggo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598288'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598288',
            'Peta Jember dan Banyuwangi, Atlas Jember dan Banyuwangi',
            NULL,
            '912.598288 Peta Jember dan Banyuwangi, Atlas Jember dan Banyuwangi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":49,"raw_title":"912.598288 Peta Jember dan Banyuwangi, Atlas Jember dan Banyuwangi"}]'::jsonb,
            49,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598289'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598289',
            'Peta Madura, Atlas Madura',
            NULL,
            '912.598289 Peta Madura, Atlas Madura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bangkalan, Sampang, Pamekasan, dan Sumenep."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":50,"raw_title":"912.598289 Peta Madura, Atlas Madura"}]'::jsonb,
            50,
            'Begitu juga peta/atlas Bangkalan, Sampang, Pamekasan, dan Sumenep.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598321',
            'Peta Sambas dan Singkawang, Atlas Sambas dan Singkawang',
            NULL,
            '912.598321 Peta Sambas dan Singkawang, Atlas Sambas dan Singkawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":51,"raw_title":"912.598321 Peta Sambas dan Singkawang, Atlas Sambas dan Singkawang"}]'::jsonb,
            51,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598322',
            'Peta Bengkayang dan Landak, Atlas Bengkayang dan Landak',
            NULL,
            '912.598322 Peta Bengkayang dan Landak, Atlas Bengkayang dan Landak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":51,"raw_title":"912.598322 Peta Bengkayang dan Landak, Atlas Bengkayang dan Landak"}]'::jsonb,
            51,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598323',
            'Peta Pontianak dan sekitarnya, Atlas Pontianak dan sekitarnya',
            NULL,
            '912.598323 Peta Pontianak dan sekitarnya, Atlas Pontianak dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Pontianak dan Kubu Raya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":51,"raw_title":"912.598323 Peta Pontianak dan sekitarnya, Atlas Pontianak dan sekitarnya"}]'::jsonb,
            51,
            'Begitu juga peta/atlas Kota Pontianak dan Kubu Raya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598324'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598324',
            'Peta Ketapang dan sekitarnya, Atlas Ketapang dan sekitarnya',
            NULL,
            '912.598324 Peta Ketapang dan sekitarnya, Atlas Ketapang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kayong Utara dan Melawi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":52,"raw_title":"912.598324 Peta Ketapang dan sekitarnya, Atlas Ketapang dan sekitarnya"}]'::jsonb,
            52,
            'Begitu juga peta/atlas Kayong Utara dan Melawi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598325'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598325',
            'Peta Sanggau dan Sekadau, Atlas Sanggau dan Sekadau',
            NULL,
            '912.598325 Peta Sanggau dan Sekadau, Atlas Sanggau dan Sekadau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":53,"raw_title":"912.598325 Peta Sanggau dan Sekadau, Atlas Sanggau dan Sekadau"}]'::jsonb,
            53,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598326'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598326',
            'Peta Sintang dan Kapuas Hulu, Atlas Sintang dan Kapuas Hulu',
            NULL,
            '912.598326 Peta Sintang dan Kapuas Hulu, Atlas Sintang dan Kapuas Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":53,"raw_title":"912.598326 Peta Sintang dan Kapuas Hulu, Atlas Sintang dan Kapuas Hulu"}]'::jsonb,
            53,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598341'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598341',
            'Peta Sukamara dan sekitarnya, Atlas Sukamara dan sekitarnya',
            NULL,
            '912.598341 Peta Sukamara dan sekitarnya, Atlas Sukamara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kotawaringin Barat dan Lamandau."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":53,"raw_title":"912.598341 Peta Sukamara dan sekitarnya, Atlas Sukamara dan sekitarnya"}]'::jsonb,
            53,
            'Begitu juga peta/atlas Kotawaringin Barat dan Lamandau.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598342',
            'Peta Seruyan dan Kotawaringin Timur, Atlas Seruyan dan Kotawaringin Timur',
            NULL,
            '912.598342 Peta Seruyan dan Kotawaringin Timur, Atlas Seruyan dan Kotawaringin Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":54,"raw_title":"912.598342 Peta Seruyan dan Kotawaringin Timur, Atlas Seruyan dan Kotawaringin Timur"}]'::jsonb,
            54,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598343'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598343',
            'Peta Katingan dan Gunung Mas, Atlas Katingan dan Gunung Mas',
            NULL,
            '912.598343 Peta Katingan dan Gunung Mas, Atlas Katingan dan Gunung Mas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":54,"raw_title":"912.598343 Peta Katingan dan Gunung Mas, Atlas Katingan dan Gunung Mas"}]'::jsonb,
            54,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598344'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598344',
            'Peta Palangka Raya dan sekitarnya, Atlas Palangka Raya dan sekitarnya',
            NULL,
            '912.598344 Peta Palangka Raya dan sekitarnya, Atlas Palangka Raya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pulang Pisau dan Kapuas."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":55,"raw_title":"912.598344 Peta Palangka Raya dan sekitarnya, Atlas Palangka Raya dan sekitarnya"}]'::jsonb,
            55,
            'Begitu juga peta/atlas Pulang Pisau dan Kapuas.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598345'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598345',
            'Peta Barito Selatan dan sekitarnya, Atlas Barito Selatan dan sekitarnya',
            NULL,
            '912.598345 Peta Barito Selatan dan sekitarnya, Atlas Barito Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Barito Timur, Barito Utara dan Murung Raya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":55,"raw_title":"912.598345 Peta Barito Selatan dan sekitarnya, Atlas Barito Selatan dan sekitarnya"}]'::jsonb,
            55,
            'Begitu juga peta/atlas Barito Timur, Barito Utara dan Murung Raya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598361'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598361',
            'Peta Banjarmasin dan sekitarnya, Atlas Banjarmasin dan sekitarnya',
            NULL,
            '912.598361 Peta Banjarmasin dan sekitarnya, Atlas Banjarmasin dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tanah Laut, Banjar Baru, dan Banjar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":56,"raw_title":"912.598361 Peta Banjarmasin dan sekitarnya, Atlas Banjarmasin dan sekitarnya"}]'::jsonb,
            56,
            'Begitu juga peta/atlas Tanah Laut, Banjar Baru, dan Banjar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598362',
            'Peta Barito Kuala dan Tapin, Atlas Barito Kuala dan Tapin',
            NULL,
            '912.598362 Peta Barito Kuala dan Tapin, Atlas Barito Kuala dan Tapin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":56,"raw_title":"912.598362 Peta Barito Kuala dan Tapin, Atlas Barito Kuala dan Tapin"}]'::jsonb,
            56,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598363'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598363',
            'Peta Hulu Sungai Selatan dan sekitarnya, Atlas Hulu Sungai Selatan dan sekitarnya',
            NULL,
            '912.598363 Peta Hulu Sungai Selatan dan sekitarnya, Atlas Hulu Sungai Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Hulu Sungai Tengah dan Hulu Sungai Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":57,"raw_title":"912.598363 Peta Hulu Sungai Selatan dan sekitarnya, Atlas Hulu Sungai Selatan dan sekitarnya"}]'::jsonb,
            57,
            'Begitu juga peta/atlas Hulu Sungai Tengah dan Hulu Sungai Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598364'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598364',
            'Peta Tabalong dan Balangan, Atlas Tabalong dan Balangan',
            NULL,
            '912.598364 Peta Tabalong dan Balangan, Atlas Tabalong dan Balangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":57,"raw_title":"912.598364 Peta Tabalong dan Balangan, Atlas Tabalong dan Balangan"}]'::jsonb,
            57,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598365'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598365',
            'Peta Kotabaru dan Tanah Bumbu, Atlas Kotabaru dan Tanah Bumbu',
            NULL,
            '912.598365 Peta Kotabaru dan Tanah Bumbu, Atlas Kotabaru dan Tanah Bumbu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":58,"raw_title":"912.598365 Peta Kotabaru dan Tanah Bumbu, Atlas Kotabaru dan Tanah Bumbu"}]'::jsonb,
            58,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598381'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598381',
            'Peta Balikpapan dan sekitarnya, Atlas Balikpapan dan sekitarnya',
            NULL,
            '912.598381 Peta Balikpapan dan sekitarnya, Atlas Balikpapan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59838' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Paser dan Penajam Paser Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":58,"raw_title":"912.598381 Peta Balikpapan dan sekitarnya, Atlas Balikpapan dan sekitarnya"}]'::jsonb,
            58,
            'Begitu juga peta/atlas Paser dan Penajam Paser Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598382'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598382',
            'Peta Kutai Barat dan Mahakam Ulu, Atlas Kutai Barat dan Mahakam Ulu',
            NULL,
            '912.598382 Peta Kutai Barat dan Mahakam Ulu, Atlas Kutai Barat dan Mahakam Ulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59838' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":59,"raw_title":"912.598382 Peta Kutai Barat dan Mahakam Ulu, Atlas Kutai Barat dan Mahakam Ulu"}]'::jsonb,
            59,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598383'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598383',
            'Peta Samarinda dan sekitarnya, Atlas Samarinda dan sekitarnya',
            NULL,
            '912.598383 Peta Samarinda dan sekitarnya, Atlas Samarinda dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59838' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kutai Kertanegara dan Bontang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":59,"raw_title":"912.598383 Peta Samarinda dan sekitarnya, Atlas Samarinda dan sekitarnya"}]'::jsonb,
            59,
            'Begitu juga peta/atlas Kutai Kertanegara dan Bontang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598384'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598384',
            'Peta Kutai Timur dan Berau, Atlas Kutai Timur dan Berau',
            NULL,
            '912.598384 Peta Kutai Timur dan Berau, Atlas Kutai Timur dan Berau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59838' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":59,"raw_title":"912.598384 Peta Kutai Timur dan Berau, Atlas Kutai Timur dan Berau"}]'::jsonb,
            59,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598391'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598391',
            'Peta Tarakan dan sekitarnya, Atlas Tarakan dan sekitarnya',
            NULL,
            '912.598391 Peta Tarakan dan sekitarnya, Atlas Tarakan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bulungan dan Tana Tidung."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":60,"raw_title":"912.598391 Peta Tarakan dan sekitarnya, Atlas Tarakan dan sekitarnya"}]'::jsonb,
            60,
            'Begitu juga peta/atlas Bulungan dan Tana Tidung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598392'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598392',
            'Peta Nunukan dan Malinau, Atlas Nunukan dan Malinau',
            NULL,
            '912.598392 Peta Nunukan dan Malinau, Atlas Nunukan dan Malinau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":60,"raw_title":"912.598392 Peta Nunukan dan Malinau, Atlas Nunukan dan Malinau"}]'::jsonb,
            60,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598421',
            'Peta Kepulauan Sangihe dan Kepulauan Talaud, Atlas Kepulauan Sangihe dan Kepulauan Talaud',
            NULL,
            '912.598421 Peta Kepulauan Sangihe dan Kepulauan Talaud, Atlas Kepulauan Sangihe dan Kepulauan Talaud',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":61,"raw_title":"912.598421 Peta Kepulauan Sangihe dan Kepulauan Talaud, Atlas Kepulauan Sangihe dan Kepulauan Talaud"}]'::jsonb,
            61,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598422',
            'Peta Kepulauan Siau Tagulandang Biaro, Atlas Kepulauan Siau Tagulandang Biaro',
            NULL,
            '912.598422 Peta Kepulauan Siau Tagulandang Biaro, Atlas Kepulauan Siau Tagulandang Biaro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Siau Timur, Siau Barat, Tagulandang, Siau Timur Selatan, Siau Barat Selatan, Tagulandang Utara, Biaro, Siau"},{"type":"note","text":"Barat Utara, Siau Tengah, Tagulandang Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":61,"raw_title":"912.598422 Peta Kepulauan Siau Tagulandang Biaro, Atlas Kepulauan Siau Tagulandang Biaro"}]'::jsonb,
            61,
            'Begitu juga peta/atlas Siau Timur, Siau Barat, Tagulandang, Siau Timur Selatan, Siau Barat Selatan, Tagulandang Utara, Biaro, Siau
Barat Utara, Siau Tengah, Tagulandang Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598423'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598423',
            'Peta Minahasa Utara dan Bitung, Atlas Minahasa Utara dan Bitung',
            NULL,
            '912.598423 Peta Minahasa Utara dan Bitung, Atlas Minahasa Utara dan Bitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":61,"raw_title":"912.598423 Peta Minahasa Utara dan Bitung, Atlas Minahasa Utara dan Bitung"}]'::jsonb,
            61,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598424'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598424',
            'Peta Manado dan Tomohon, Atlas Manado dan Tomohon',
            NULL,
            '912.598424 Peta Manado dan Tomohon, Atlas Manado dan Tomohon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":62,"raw_title":"912.598424 Peta Manado dan Tomohon, Atlas Manado dan Tomohon"}]'::jsonb,
            62,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598425'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598425',
            'Peta Minahasa dan sekitarnya, Atlas Minahasa dan sekitarnya',
            NULL,
            '912.598425 Peta Minahasa dan sekitarnya, Atlas Minahasa dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Minahasa Selatan dan Minahasa Tenggara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":62,"raw_title":"912.598425 Peta Minahasa dan sekitarnya, Atlas Minahasa dan sekitarnya"}]'::jsonb,
            62,
            'Begitu juga peta/atlas Minahasa Selatan dan Minahasa Tenggara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598426'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598426',
            'Peta Bolaang Mongondow dan sekitarnya, Atlas Bolaang Mongondow dan sekitarnya',
            NULL,
            '912.598426 Peta Bolaang Mongondow dan sekitarnya, Atlas Bolaang Mongondow dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bolaang Mongondow Utara, Bolaang Mongondow Timur, dan Bolaang Mongondow Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":63,"raw_title":"912.598426 Peta Bolaang Mongondow dan sekitarnya, Atlas Bolaang Mongondow dan sekitarnya"}]'::jsonb,
            63,
            'Begitu juga peta/atlas Bolaang Mongondow Utara, Bolaang Mongondow Timur, dan Bolaang Mongondow Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598427'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598427',
            'Peta Kotamobagu, Atlas Kotamobagu',
            NULL,
            '912.598427 Peta Kotamobagu, Atlas Kotamobagu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kotamobagu Utara, Kotamobagu Timur, Kotamobagu Selatan, Kotamobagu Barat."},{"type":"note","text":"Peta Gorontalo"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":63,"raw_title":"912.598427 Peta Kotamobagu, Atlas Kotamobagu"}]'::jsonb,
            63,
            'Begitu juga peta/atlas Kotamobagu Utara, Kotamobagu Timur, Kotamobagu Selatan, Kotamobagu Barat.
Peta Gorontalo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598431',
            'Peta Bone Bolango dan Kota Gorontalo, Atlas Bone Bolango dan Kota Gorontalo',
            NULL,
            '912.598431 Peta Bone Bolango dan Kota Gorontalo, Atlas Bone Bolango dan Kota Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59843' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":63,"raw_title":"912.598431 Peta Bone Bolango dan Kota Gorontalo, Atlas Bone Bolango dan Kota Gorontalo"}]'::jsonb,
            63,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598432',
            'Peta Kabupaten Gorontalo dan Gorontalo Utara, Atlas Kabupaten Gorontalo dan Gorontalo Utara',
            NULL,
            '912.598432 Peta Kabupaten Gorontalo dan Gorontalo Utara, Atlas Kabupaten Gorontalo dan Gorontalo Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59843' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":64,"raw_title":"912.598432 Peta Kabupaten Gorontalo dan Gorontalo Utara, Atlas Kabupaten Gorontalo dan Gorontalo Utara"}]'::jsonb,
            64,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598433',
            'Peta Boalemo dan Pohuwato, Atlas Boalemo dan Pohuwato',
            NULL,
            '912.598433 Peta Boalemo dan Pohuwato, Atlas Boalemo dan Pohuwato',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59843' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":64,"raw_title":"912.598433 Peta Boalemo dan Pohuwato, Atlas Boalemo dan Pohuwato"}]'::jsonb,
            64,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598441',
            'Peta Buol dan Toli Toli, Atlas Buol dan Toli Toli',
            NULL,
            '912.598441 Peta Buol dan Toli Toli, Atlas Buol dan Toli Toli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":65,"raw_title":"912.598441 Peta Buol dan Toli Toli, Atlas Buol dan Toli Toli"}]'::jsonb,
            65,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598442',
            'Peta Parigi Moutong dan Donggala, Atlas Parigi Moutong dan Donggala',
            NULL,
            '912.598442 Peta Parigi Moutong dan Donggala, Atlas Parigi Moutong dan Donggala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":65,"raw_title":"912.598442 Peta Parigi Moutong dan Donggala, Atlas Parigi Moutong dan Donggala"}]'::jsonb,
            65,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598443',
            'Peta Palu dan Sigi, Atlas Palu dan Sigi',
            NULL,
            '912.598443 Peta Palu dan Sigi, Atlas Palu dan Sigi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":65,"raw_title":"912.598443 Peta Palu dan Sigi, Atlas Palu dan Sigi"}]'::jsonb,
            65,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598444'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598444',
            'Peta Poso dan sekitarnya, Atlas Poso dan sekitarnya',
            NULL,
            '912.598444 Peta Poso dan sekitarnya, Atlas Poso dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Morowali dan Morowali Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":66,"raw_title":"912.598444 Peta Poso dan sekitarnya, Atlas Poso dan sekitarnya"}]'::jsonb,
            66,
            'Begitu juga peta/atlas Morowali dan Morowali Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598445'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598445',
            'Peta Banggai dan sekitarnya, Atlas Banggai dan sekitarnya',
            NULL,
            '912.598445 Peta Banggai dan sekitarnya, Atlas Banggai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Banggai Kepulauan, Banggai Laut dan Tojo Una-Una."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":66,"raw_title":"912.598445 Peta Banggai dan sekitarnya, Atlas Banggai dan sekitarnya"}]'::jsonb,
            66,
            'Begitu juga peta/atlas Banggai Kepulauan, Banggai Laut dan Tojo Una-Una.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598461'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598461',
            'Peta Mamuju Utara dan Mamuju, Atlas Mamuju Utara dan Mamuju',
            NULL,
            '912.598461 Peta Mamuju Utara dan Mamuju, Atlas Mamuju Utara dan Mamuju',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59846' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":67,"raw_title":"912.598461 Peta Mamuju Utara dan Mamuju, Atlas Mamuju Utara dan Mamuju"}]'::jsonb,
            67,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598462'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598462',
            'Peta Mamasa dan Mamuju Tengah, Atlas Mamasa dan Mamuju Tengah',
            NULL,
            '912.598462 Peta Mamasa dan Mamuju Tengah, Atlas Mamasa dan Mamuju Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59846' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":67,"raw_title":"912.598462 Peta Mamasa dan Mamuju Tengah, Atlas Mamasa dan Mamuju Tengah"}]'::jsonb,
            67,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598463'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598463',
            'Peta Majene dan Polewali Mandar, Atlas Majene dan Polewali Mandar',
            NULL,
            '912.598463 Peta Majene dan Polewali Mandar, Atlas Majene dan Polewali Mandar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59846' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":67,"raw_title":"912.598463 Peta Majene dan Polewali Mandar, Atlas Majene dan Polewali Mandar"}]'::jsonb,
            67,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598471'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598471',
            'Peta Luwu Utara dan Luwu Timur, Atlas Luwu Utara dan Luwu Timur',
            NULL,
            '912.598471 Peta Luwu Utara dan Luwu Timur, Atlas Luwu Utara dan Luwu Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":68,"raw_title":"912.598471 Peta Luwu Utara dan Luwu Timur, Atlas Luwu Utara dan Luwu Timur"}]'::jsonb,
            68,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598472'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598472',
            'Peta Luwu dan Palopo, Atlas Luwu dan Palopo',
            NULL,
            '912.598472 Peta Luwu dan Palopo, Atlas Luwu dan Palopo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":68,"raw_title":"912.598472 Peta Luwu dan Palopo, Atlas Luwu dan Palopo"}]'::jsonb,
            68,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598473'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598473',
            'Peta Tana Toraja dan Toraja Utara, Atlas Tana Toraja dan Toraja Utara',
            NULL,
            '912.598473 Peta Tana Toraja dan Toraja Utara, Atlas Tana Toraja dan Toraja Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":69,"raw_title":"912.598473 Peta Tana Toraja dan Toraja Utara, Atlas Tana Toraja dan Toraja Utara"}]'::jsonb,
            69,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598474'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598474',
            'Peta Enrekang dan sekitarnya, Atlas Enrekang dan sekitarnya',
            NULL,
            '912.598474 Peta Enrekang dan sekitarnya, Atlas Enrekang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pinrang dan Sidenreng Rappang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":69,"raw_title":"912.598474 Peta Enrekang dan sekitarnya, Atlas Enrekang dan sekitarnya"}]'::jsonb,
            69,
            'Begitu juga peta/atlas Pinrang dan Sidenreng Rappang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598475'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598475',
            'Peta Barru dan sekitarnya, Atlas Barru dan sekitarnya',
            NULL,
            '912.598475 Peta Barru dan sekitarnya, Atlas Barru dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pare Pare, Soppeng dan Pangkajene Kepulauan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":70,"raw_title":"912.598475 Peta Barru dan sekitarnya, Atlas Barru dan sekitarnya"}]'::jsonb,
            70,
            'Begitu juga peta/atlas Pare Pare, Soppeng dan Pangkajene Kepulauan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598476'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598476',
            'Peta Wajo dan Bone, Atlas Wajo dan Bone',
            NULL,
            '912.598476 Peta Wajo dan Bone, Atlas Wajo dan Bone',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":70,"raw_title":"912.598476 Peta Wajo dan Bone, Atlas Wajo dan Bone"}]'::jsonb,
            70,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598477'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598477',
            'Peta Makassar dan sekitarnya, Atlas Makassar dan sekitarnya',
            NULL,
            '912.598477 Peta Makassar dan sekitarnya, Atlas Makassar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Maros dan Gowa."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":70,"raw_title":"912.598477 Peta Makassar dan sekitarnya, Atlas Makassar dan sekitarnya"}]'::jsonb,
            70,
            'Begitu juga peta/atlas Maros dan Gowa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598478'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598478',
            'Peta Takalar dan sekitarnya, Atlas Takalar dan sekitarnya',
            NULL,
            '912.598478 Peta Takalar dan sekitarnya, Atlas Takalar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Jeneponto dan Bantaeng."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":71,"raw_title":"912.598478 Peta Takalar dan sekitarnya, Atlas Takalar dan sekitarnya"}]'::jsonb,
            71,
            'Begitu juga peta/atlas Jeneponto dan Bantaeng.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598479'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598479',
            'Peta Sinjai dan sekitarnya, Atlas Sinjai dan sekitarnya',
            NULL,
            '912.598479 Peta Sinjai dan sekitarnya, Atlas Sinjai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bulukumba dan Kepulauan Selayar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":72,"raw_title":"912.598479 Peta Sinjai dan sekitarnya, Atlas Sinjai dan sekitarnya"}]'::jsonb,
            72,
            'Begitu juga peta/atlas Bulukumba dan Kepulauan Selayar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598481'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598481',
            'Peta Kolaka Utara dan Konawe Utara, Atlas Kolaka Utara dan Konawe Utara',
            NULL,
            '912.598481 Peta Kolaka Utara dan Konawe Utara, Atlas Kolaka Utara dan Konawe Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":72,"raw_title":"912.598481 Peta Kolaka Utara dan Konawe Utara, Atlas Kolaka Utara dan Konawe Utara"}]'::jsonb,
            72,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598482'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598482',
            'Peta Kolaka dan sekitarnya, Atlas Kolaka dan sekitarnya',
            NULL,
            '912.598482 Peta Kolaka dan sekitarnya, Atlas Kolaka dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kolaka Timur dan Konawe."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":72,"raw_title":"912.598482 Peta Kolaka dan sekitarnya, Atlas Kolaka dan sekitarnya"}]'::jsonb,
            72,
            'Begitu juga peta/atlas Kolaka Timur dan Konawe.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598483'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598483',
            'Peta Kendari dan sekitarnya, Atlas Kendari dan sekitarnya',
            NULL,
            '912.598483 Peta Kendari dan sekitarnya, Atlas Kendari dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Konawe Selatan, Bombana, dan Konawe Kepulauan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":73,"raw_title":"912.598483 Peta Kendari dan sekitarnya, Atlas Kendari dan sekitarnya"}]'::jsonb,
            73,
            'Begitu juga peta/atlas Konawe Selatan, Bombana, dan Konawe Kepulauan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598484'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598484',
            'Peta Muna dan Buton Utara, Atlas Muna dan Buton Utara',
            NULL,
            '912.598484 Peta Muna dan Buton Utara, Atlas Muna dan Buton Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":74,"raw_title":"912.598484 Peta Muna dan Buton Utara, Atlas Muna dan Buton Utara"}]'::jsonb,
            74,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598485'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598485',
            'Peta Buton dan sekitarnya, Atlas Buton dan sekitarnya',
            NULL,
            '912.598485 Peta Buton dan sekitarnya, Atlas Buton dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bau Bau dan Wakatobi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":74,"raw_title":"912.598485 Peta Buton dan sekitarnya, Atlas Buton dan sekitarnya"}]'::jsonb,
            74,
            'Begitu juga peta/atlas Bau Bau dan Wakatobi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598521'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598521',
            'Peta Buru dan Buru Selatan, Atlas Buru dan Buru Selatan',
            NULL,
            '912.598521 Peta Buru dan Buru Selatan, Atlas Buru dan Buru Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":75,"raw_title":"912.598521 Peta Buru dan Buru Selatan, Atlas Buru dan Buru Selatan"}]'::jsonb,
            75,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598522'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598522',
            'Peta Seram Bagian Barat dan sekitarnya, Atlas Seram Bagian Barat dan sekitarnya',
            NULL,
            '912.598522 Peta Seram Bagian Barat dan sekitarnya, Atlas Seram Bagian Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Ambon, Maluku Tengah, dan Seram Bagian Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":75,"raw_title":"912.598522 Peta Seram Bagian Barat dan sekitarnya, Atlas Seram Bagian Barat dan sekitarnya"}]'::jsonb,
            75,
            'Begitu juga peta/atlas Ambon, Maluku Tengah, dan Seram Bagian Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598523'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598523',
            'Peta Maluku Barat Daya dan Maluku Tenggara Barat, Atlas Maluku Barat Daya dan Maluku Tenggara Barat',
            NULL,
            '912.598523 Peta Maluku Barat Daya dan Maluku Tenggara Barat, Atlas Maluku Barat Daya dan Maluku Tenggara Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":76,"raw_title":"912.598523 Peta Maluku Barat Daya dan Maluku Tenggara Barat, Atlas Maluku Barat Daya dan Maluku Tenggara Barat"}]'::jsonb,
            76,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598524'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598524',
            'Peta Maluku Tenggara dan sekitarnya, Atlas Maluku Tenggara dan sekitarnya',
            NULL,
            '912.598524 Peta Maluku Tenggara dan sekitarnya, Atlas Maluku Tenggara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tual dan Kepulauan Aru."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":76,"raw_title":"912.598524 Peta Maluku Tenggara dan sekitarnya, Atlas Maluku Tenggara dan sekitarnya"}]'::jsonb,
            76,
            'Begitu juga peta/atlas Tual dan Kepulauan Aru.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598541'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598541',
            'Peta Kepulauan Sula dan Pulau Taliabu, Atlas Kepulauan Sula dan Pulau Taliabu',
            NULL,
            '912.598541 Peta Kepulauan Sula dan Pulau Taliabu, Atlas Kepulauan Sula dan Pulau Taliabu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59854' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":77,"raw_title":"912.598541 Peta Kepulauan Sula dan Pulau Taliabu, Atlas Kepulauan Sula dan Pulau Taliabu"}]'::jsonb,
            77,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598542'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598542',
            'Peta Halmahera Selatan dan sekitarnya, Atlas Halmahera Selatan dan sekitarnya',
            NULL,
            '912.598542 Peta Halmahera Selatan dan sekitarnya, Atlas Halmahera Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59854' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tidore, Ternate."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":77,"raw_title":"912.598542 Peta Halmahera Selatan dan sekitarnya, Atlas Halmahera Selatan dan sekitarnya"}]'::jsonb,
            77,
            'Begitu juga peta/atlas Tidore, Ternate.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598543'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598543',
            'Peta Halmahera Timur dan Halmahera Tengah, Atlas Halmahera Timur dan Halmahera Tengah',
            NULL,
            '912.598543 Peta Halmahera Timur dan Halmahera Tengah, Atlas Halmahera Timur dan Halmahera Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59854' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":78,"raw_title":"912.598543 Peta Halmahera Timur dan Halmahera Tengah, Atlas Halmahera Timur dan Halmahera Tengah"}]'::jsonb,
            78,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598544'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598544',
            'Peta Halmahera Barat dan sekitarnya, Atlas Halmahera Barat dan sekitarnya',
            NULL,
            '912.598544 Peta Halmahera Barat dan sekitarnya, Atlas Halmahera Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59854' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Halmahera Utara dan Pulau Morotai."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":78,"raw_title":"912.598544 Peta Halmahera Barat dan sekitarnya, Atlas Halmahera Barat dan sekitarnya"}]'::jsonb,
            78,
            'Begitu juga peta/atlas Halmahera Utara dan Pulau Morotai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598621',
            'Peta Jembrana dan Buleleng, Atlas Jembrana dan Buleleng',
            NULL,
            '912.598621 Peta Jembrana dan Buleleng, Atlas Jembrana dan Buleleng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":79,"raw_title":"912.598621 Peta Jembrana dan Buleleng, Atlas Jembrana dan Buleleng"}]'::jsonb,
            79,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598622',
            'Peta Denpasar dan Tabanan, Atlas Denpasar dan Tabanan',
            NULL,
            '912.598622 Peta Denpasar dan Tabanan, Atlas Denpasar dan Tabanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":79,"raw_title":"912.598622 Peta Denpasar dan Tabanan, Atlas Denpasar dan Tabanan"}]'::jsonb,
            79,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598623'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598623',
            'Peta Badung dan Gianyar, Atlas Badung dan Gianyar',
            NULL,
            '912.598623 Peta Badung dan Gianyar, Atlas Badung dan Gianyar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":79,"raw_title":"912.598623 Peta Badung dan Gianyar, Atlas Badung dan Gianyar"}]'::jsonb,
            79,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598624'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598624',
            'Peta Klungkung dan sekitarnya, Atlas Klungkung dan sekitarnya',
            NULL,
            '912.598624 Peta Klungkung dan sekitarnya, Atlas Klungkung dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Karangasem dan Bangli."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":80,"raw_title":"912.598624 Peta Klungkung dan sekitarnya, Atlas Klungkung dan sekitarnya"}]'::jsonb,
            80,
            'Begitu juga peta/atlas Karangasem dan Bangli.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598651'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598651',
            'Peta Mataram dan sekitarnya, Atlas Mataram dan sekitarnya',
            NULL,
            '912.598651 Peta Mataram dan sekitarnya, Atlas Mataram dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59865' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lombok Barat, Lombok Tengah, Lombok Utara dan Lombok Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":80,"raw_title":"912.598651 Peta Mataram dan sekitarnya, Atlas Mataram dan sekitarnya"}]'::jsonb,
            80,
            'Begitu juga peta/atlas Lombok Barat, Lombok Tengah, Lombok Utara dan Lombok Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598652'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598652',
            'Peta Sumbawa dan Sumbawa Barat, Atlas Sumbawa dan Sumbawa Barat',
            NULL,
            '912.598652 Peta Sumbawa dan Sumbawa Barat, Atlas Sumbawa dan Sumbawa Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59865' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":81,"raw_title":"912.598652 Peta Sumbawa dan Sumbawa Barat, Atlas Sumbawa dan Sumbawa Barat"}]'::jsonb,
            81,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598653'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598653',
            'Peta Dompu dan sekitarnya, Atlas Dompu dan sekitarnya',
            NULL,
            '912.598653 Peta Dompu dan sekitarnya, Atlas Dompu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59865' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Bima dan Kabupaten Bima."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":81,"raw_title":"912.598653 Peta Dompu dan sekitarnya, Atlas Dompu dan sekitarnya"}]'::jsonb,
            81,
            'Begitu juga peta/atlas Kota Bima dan Kabupaten Bima.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598681'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598681',
            'Peta Sumba Barat dan sekitarnya, Atlas Sumba Barat dan sekitarnya',
            NULL,
            '912.598681 Peta Sumba Barat dan sekitarnya, Atlas Sumba Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sumba Tengah, Sumba Barat Daya, Sumba Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":82,"raw_title":"912.598681 Peta Sumba Barat dan sekitarnya, Atlas Sumba Barat dan sekitarnya"}]'::jsonb,
            82,
            'Begitu juga peta/atlas Sumba Tengah, Sumba Barat Daya, Sumba Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598682'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598682',
            'Peta Manggarai dan sekitarnya, Atlas Manggarai dan sekitarnya',
            NULL,
            '912.598682 Peta Manggarai dan sekitarnya, Atlas Manggarai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Manggarai Barat dan Manggarai Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":82,"raw_title":"912.598682 Peta Manggarai dan sekitarnya, Atlas Manggarai dan sekitarnya"}]'::jsonb,
            82,
            'Begitu juga peta/atlas Manggarai Barat dan Manggarai Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598683'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598683',
            'Peta Ngada dan sekitarnya, Atlas Ngada dan sekitarnya',
            NULL,
            '912.598683 Peta Ngada dan sekitarnya, Atlas Ngada dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Nagekeo dan Ende."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":83,"raw_title":"912.598683 Peta Ngada dan sekitarnya, Atlas Ngada dan sekitarnya"}]'::jsonb,
            83,
            'Begitu juga peta/atlas Nagekeo dan Ende.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598684'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598684',
            'Peta Sikka dan Flores Timur, Atlas Sikka dan Flores Timur',
            NULL,
            '912.598684 Peta Sikka dan Flores Timur, Atlas Sikka dan Flores Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":83,"raw_title":"912.598684 Peta Sikka dan Flores Timur, Atlas Sikka dan Flores Timur"}]'::jsonb,
            83,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598685'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598685',
            'Peta Lembata dan Alor, Atlas Lembata dan Alor',
            NULL,
            '912.598685 Peta Lembata dan Alor, Atlas Lembata dan Alor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":84,"raw_title":"912.598685 Peta Lembata dan Alor, Atlas Lembata dan Alor"}]'::jsonb,
            84,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598686'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598686',
            'Peta Rote Ndao dan sekitarnya, Atlas Rote Ndao dan sekitarnya',
            NULL,
            '912.598686 Peta Rote Ndao dan sekitarnya, Atlas Rote Ndao dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kabupaten Kupang, Kota Kupang, dan Sabu Raijua."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":84,"raw_title":"912.598686 Peta Rote Ndao dan sekitarnya, Atlas Rote Ndao dan sekitarnya"}]'::jsonb,
            84,
            'Begitu juga peta/atlas Kabupaten Kupang, Kota Kupang, dan Sabu Raijua.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598687'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598687',
            'Peta Timor Tengah Selatan dan sekitarnya, Atlas Timor Tengah Selatan dan sekitarnya',
            NULL,
            '912.598687 Peta Timor Tengah Selatan dan sekitarnya, Atlas Timor Tengah Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Timor Tengah Utara, Belu, Malaka."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":85,"raw_title":"912.598687 Peta Timor Tengah Selatan dan sekitarnya, Atlas Timor Tengah Selatan dan sekitarnya"}]'::jsonb,
            85,
            'Begitu juga peta/atlas Timor Tengah Utara, Belu, Malaka.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598811',
            'Peta Mimika dan sekitarnya, Atlas Mimika dan sekitarnya',
            NULL,
            '912.598811 Peta Mimika dan sekitarnya, Atlas Mimika dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Nabire dan Dogiyai."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":86,"raw_title":"912.598811 Peta Mimika dan sekitarnya, Atlas Mimika dan sekitarnya"}]'::jsonb,
            86,
            'Begitu juga peta/atlas Nabire dan Dogiyai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598812',
            'Peta Paniai dan sekitarnya, Atlas Paniai dan sekitarnya',
            NULL,
            '912.598812 Peta Paniai dan sekitarnya, Atlas Paniai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Intan Jaya dan Deiyai."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":86,"raw_title":"912.598812 Peta Paniai dan sekitarnya, Atlas Paniai dan sekitarnya"}]'::jsonb,
            86,
            'Begitu juga peta/atlas Intan Jaya dan Deiyai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598813',
            'Peta Biak Numfor dan Supiori, Atlas Biak Numfor dan Supiori',
            NULL,
            '912.598813 Peta Biak Numfor dan Supiori, Atlas Biak Numfor dan Supiori',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":87,"raw_title":"912.598813 Peta Biak Numfor dan Supiori, Atlas Biak Numfor dan Supiori"}]'::jsonb,
            87,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598814'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598814',
            'Peta Waropen dan Kepulauan Yapen, Atlas Waropen dan Kepulauan Yapen',
            NULL,
            '912.598814 Peta Waropen dan Kepulauan Yapen, Atlas Waropen dan Kepulauan Yapen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":87,"raw_title":"912.598814 Peta Waropen dan Kepulauan Yapen, Atlas Waropen dan Kepulauan Yapen"}]'::jsonb,
            87,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598815'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598815',
            'Peta Puncak Jaya dan sekitarnya, Atlas Puncak Jaya dan sekitarnya',
            NULL,
            '912.598815 Peta Puncak Jaya dan sekitarnya, Atlas Puncak Jaya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Puncak, Tolikara dan Lanny Jaya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":87,"raw_title":"912.598815 Peta Puncak Jaya dan sekitarnya, Atlas Puncak Jaya dan sekitarnya"}]'::jsonb,
            87,
            'Begitu juga peta/atlas Puncak, Tolikara dan Lanny Jaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598816'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598816',
            'Peta Jayawijaya dan sekitarnya, Atlas Jayawijaya dan sekitarnya',
            NULL,
            '912.598816 Peta Jayawijaya dan sekitarnya, Atlas Jayawijaya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mamberano Tengah, Yalimo, dan Nduga."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":88,"raw_title":"912.598816 Peta Jayawijaya dan sekitarnya, Atlas Jayawijaya dan sekitarnya"}]'::jsonb,
            88,
            'Begitu juga peta/atlas Mamberano Tengah, Yalimo, dan Nduga.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598817'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598817',
            'Peta Sarmi dan sekitarnya, Atlas Sarmi dan sekitarnya',
            NULL,
            '912.598817 Peta Sarmi dan sekitarnya, Atlas Sarmi dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mamberano Raya, Jayapura (Kabupaten), Jayapura (Kota), dan Keerom."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":89,"raw_title":"912.598817 Peta Sarmi dan sekitarnya, Atlas Sarmi dan sekitarnya"}]'::jsonb,
            89,
            'Begitu juga peta/atlas Mamberano Raya, Jayapura (Kabupaten), Jayapura (Kota), dan Keerom.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598818'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598818',
            'Peta Asmat dan sekitarnya, Atlas Asmat dan sekitarnya',
            NULL,
            '912.598818 Peta Asmat dan sekitarnya, Atlas Asmat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Yahukimo dan Pegunungan Bintang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":90,"raw_title":"912.598818 Peta Asmat dan sekitarnya, Atlas Asmat dan sekitarnya"}]'::jsonb,
            90,
            'Begitu juga peta/atlas Yahukimo dan Pegunungan Bintang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598819'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598819',
            'Peta Boven Digoel dan sekitarnya, Atlas Boven Digoel dan sekitarnya',
            NULL,
            '912.598819 Peta Boven Digoel dan sekitarnya, Atlas Boven Digoel dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mappi dan Merauke."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":90,"raw_title":"912.598819 Peta Boven Digoel dan sekitarnya, Atlas Boven Digoel dan sekitarnya"}]'::jsonb,
            90,
            'Begitu juga peta/atlas Mappi dan Merauke.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598831',
            'Peta Raja Ampat dan sekitarnya, Atlas Raja Ampat dan sekitarnya',
            NULL,
            '912.598831 Peta Raja Ampat dan sekitarnya, Atlas Raja Ampat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59883' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kabupaten Sorong, Kota Sorong, Tambraw, Maybrat, dan Sorong Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":91,"raw_title":"912.598831 Peta Raja Ampat dan sekitarnya, Atlas Raja Ampat dan sekitarnya"}]'::jsonb,
            91,
            'Begitu juga peta/atlas Kabupaten Sorong, Kota Sorong, Tambraw, Maybrat, dan Sorong Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598832',
            'Peta Fakfak dan sekitarnya, Atlas Fakfak dan sekitarnya',
            NULL,
            '912.598832 Peta Fakfak dan sekitarnya, Atlas Fakfak dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59883' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Teluk Bintuni, Manokwari, Manokwari Selatan dan Pegunungan Arfak."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":92,"raw_title":"912.598832 Peta Fakfak dan sekitarnya, Atlas Fakfak dan sekitarnya"}]'::jsonb,
            92,
            'Begitu juga peta/atlas Teluk Bintuni, Manokwari, Manokwari Selatan dan Pegunungan Arfak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598833',
            'Peta Kaimana dan Teluk Wondama, Atlas Kaimana dan Teluk Wondama',
            NULL,
            '912.598833 Peta Kaimana dan Teluk Wondama, Atlas Kaimana dan Teluk Wondama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59883' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":93,"raw_title":"912.598833 Peta Kaimana dan Teluk Wondama, Atlas Kaimana dan Teluk Wondama"}]'::jsonb,
            93,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981111',
            'Peta Aceh Besar, Atlas Aceh Besar',
            NULL,
            '912.5981111 Peta Aceh Besar, Atlas Aceh Besar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lhoong, Lhoknga, Indrapuri, Seulimeum, Montasik, Sukamakmur, Darul Imarah, Peukan Bada, Mesjid Raya, Ingin"},{"type":"note","text":"Jaya, Kuta Baro, Darussalam, Pulo Aceh, Lembah Seulawah, Kota Jantho, Kota Cot Glie, Kuta Malaka, Simpang Tiga, Darul Kamal,"},{"type":"note","text":"Baitussalam, Krueng Barona Jaya, Leupung Blang Bintang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":1,"raw_title":"912.5981111 Peta Aceh Besar, Atlas Aceh Besar"}]'::jsonb,
            1,
            'Begitu juga peta/atlas Lhoong, Lhoknga, Indrapuri, Seulimeum, Montasik, Sukamakmur, Darul Imarah, Peukan Bada, Mesjid Raya, Ingin
Jaya, Kuta Baro, Darussalam, Pulo Aceh, Lembah Seulawah, Kota Jantho, Kota Cot Glie, Kuta Malaka, Simpang Tiga, Darul Kamal,
Baitussalam, Krueng Barona Jaya, Leupung Blang Bintang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981112',
            'Peta Banda Aceh, Atlas Banda Aceh',
            NULL,
            '912.5981112 Peta Banda Aceh, Atlas Banda Aceh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Baiturrahman, Kuta Alam, Meuraxa, Syiah Kuala, Lueng Bata, Kuta Raja, Banda Raya, Jaya Baru, Ulee Kareng."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":2,"raw_title":"912.5981112 Peta Banda Aceh, Atlas Banda Aceh"}]'::jsonb,
            2,
            'Begitu juga peta/atlas Baiturrahman, Kuta Alam, Meuraxa, Syiah Kuala, Lueng Bata, Kuta Raja, Banda Raya, Jaya Baru, Ulee Kareng.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981113',
            'Peta Sabang, Atlas Sabang',
            NULL,
            '912.5981113 Peta Sabang, Atlas Sabang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sukakarya, Sukajaya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":2,"raw_title":"912.5981113 Peta Sabang, Atlas Sabang"}]'::jsonb,
            2,
            'Begitu juga peta/atlas Sukakarya, Sukajaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981114'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981114',
            'Peta Pidie, Atlas Pidie',
            NULL,
            '912.5981114 Peta Pidie, Atlas Pidie',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Batee, Delima, Geumpang, Geulumpang Tiga, Indra Jaya, Kembang Tanjong, Kota Sigli,Mila, Muara Tiga,"},{"type":"note","text":"Mutiara, Padang Tiji, Peukan Baro, Pidie, Sakti, Simpang Tiga, Tangse, Tiro/Truseb, Keumala, Mutiara Timur, Grong-grong,"},{"type":"note","text":"Mane,Glumpang Baro,Titeue."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":2,"raw_title":"912.5981114 Peta Pidie, Atlas Pidie"}]'::jsonb,
            2,
            'Begitu juga peta/atlas Batee, Delima, Geumpang, Geulumpang Tiga, Indra Jaya, Kembang Tanjong, Kota Sigli,Mila, Muara Tiga,
Mutiara, Padang Tiji, Peukan Baro, Pidie, Sakti, Simpang Tiga, Tangse, Tiro/Truseb, Keumala, Mutiara Timur, Grong-grong,
Mane,Glumpang Baro,Titeue.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981115',
            'Peta Pidie Jaya, Atlas Pidie Jaya',
            NULL,
            '912.5981115 Peta Pidie Jaya, Atlas Pidie Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Meureudu, Ulim, Jangka Buaya, Bandar Dua, Meurah Dua, Bandar Baru, Panteraja, Trienggadeng."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":2,"raw_title":"912.5981115 Peta Pidie Jaya, Atlas Pidie Jaya"}]'::jsonb,
            2,
            'Begitu juga peta/atlas Meureudu, Ulim, Jangka Buaya, Bandar Dua, Meurah Dua, Bandar Baru, Panteraja, Trienggadeng.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981121',
            'Peta Aceh Barat, Atlas Aceh Barat',
            NULL,
            '912.5981121 Peta Aceh Barat, Atlas Aceh Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Johan Pahwalan, Kaway XVI, Sungai Mas, Woyla, Samatiga, Bubon, Arongan Lambalek, Pante Ceureumen,"},{"type":"note","text":"Meureubo, Woyla Barat, Woyla Timur, Panton Reu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":2,"raw_title":"912.5981121 Peta Aceh Barat, Atlas Aceh Barat"}]'::jsonb,
            2,
            'Begitu juga peta/atlas Johan Pahwalan, Kaway XVI, Sungai Mas, Woyla, Samatiga, Bubon, Arongan Lambalek, Pante Ceureumen,
Meureubo, Woyla Barat, Woyla Timur, Panton Reu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981122',
            'Peta Aceh Jaya, Atlas Aceh Jaya',
            NULL,
            '912.5981122 Peta Aceh Jaya, Atlas Aceh Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Teunom, Krueng Sabee, Setia Bhakti, Sampoiniet, Jaya, Keude Panga, Indra Jaya, Darul Hikmah, Pasie Raya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":2,"raw_title":"912.5981122 Peta Aceh Jaya, Atlas Aceh Jaya"}]'::jsonb,
            2,
            'Begitu juga peta/atlas Teunom, Krueng Sabee, Setia Bhakti, Sampoiniet, Jaya, Keude Panga, Indra Jaya, Darul Hikmah, Pasie Raya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981123',
            'Peta Simeuleu, Atlas Simeuleu',
            NULL,
            '912.5981123 Peta Simeuleu, Atlas Simeuleu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Simeulue Tengah, Salang, Teupah Barat, Simeulue Timur, Teluk Dalam, Simeulue Barat, Teupah Selatan, Alapan,"},{"type":"note","text":"Teupah Tengah, Simeulue Cut."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":2,"raw_title":"912.5981123 Peta Simeuleu, Atlas Simeuleu"}]'::jsonb,
            2,
            'Begitu juga peta/atlas Simeulue Tengah, Salang, Teupah Barat, Simeulue Timur, Teluk Dalam, Simeulue Barat, Teupah Selatan, Alapan,
Teupah Tengah, Simeulue Cut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981124',
            'Peta Nagan Raya, Atlas Nagan Raya',
            NULL,
            '912.5981124 Peta Nagan Raya, Atlas Nagan Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kuala, Seunagan, Seunagan Timur, Beutong, Darul Makmur, Suka Makmue, Kuala Pesisir, Tadu Raya, Tripa"},{"type":"note","text":"Makmur, Beutong Ateuh Banggalang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":3,"raw_title":"912.5981124 Peta Nagan Raya, Atlas Nagan Raya"}]'::jsonb,
            3,
            'Begitu juga peta/atlas Kuala, Seunagan, Seunagan Timur, Beutong, Darul Makmur, Suka Makmue, Kuala Pesisir, Tadu Raya, Tripa
Makmur, Beutong Ateuh Banggalang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981131',
            'Peta Aceh Tengah, Atlas Aceh Tengah',
            NULL,
            '912.5981131 Peta Aceh Tengah, Atlas Aceh Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Linge, Silih Nara, Bebesen, Pegasing, Bintang, Ketol, Kebayakan, Kute Panang, Celala, Laut Tawar, Atu Lintang,"},{"type":"note","text":"Jagong Jeget, Bies, Rusip Antara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":3,"raw_title":"912.5981131 Peta Aceh Tengah, Atlas Aceh Tengah"}]'::jsonb,
            3,
            'Begitu juga peta/atlas Linge, Silih Nara, Bebesen, Pegasing, Bintang, Ketol, Kebayakan, Kute Panang, Celala, Laut Tawar, Atu Lintang,
Jagong Jeget, Bies, Rusip Antara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981132',
            'Peta Bener Meriah, Atlas Bener Meriah',
            NULL,
            '912.5981132 Peta Bener Meriah, Atlas Bener Meriah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pintu Rime Gayo, Permata, Syiah Utama, Bandar, Bukit, Wih Pesam, Timang gajah, Bener Kelipah, Mesidah,"},{"type":"note","text":"Gajah Putih."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":3,"raw_title":"912.5981132 Peta Bener Meriah, Atlas Bener Meriah"}]'::jsonb,
            3,
            'Begitu juga peta/atlas Pintu Rime Gayo, Permata, Syiah Utama, Bandar, Bukit, Wih Pesam, Timang gajah, Bener Kelipah, Mesidah,
Gajah Putih.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981133',
            'Peta Gayo Lues, Atlas Gayo Lues',
            NULL,
            '912.5981133 Peta Gayo Lues, Atlas Gayo Lues',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Blangkejeren, Kutapanjang, Rikit Gaib, Terangun, Pining, Blangpegayon, Puteri Betung, Dabun Gelang,"},{"type":"note","text":"Blangjerango, Teripe Jaya, Pantan Cuaca."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":3,"raw_title":"912.5981133 Peta Gayo Lues, Atlas Gayo Lues"}]'::jsonb,
            3,
            'Begitu juga peta/atlas Blangkejeren, Kutapanjang, Rikit Gaib, Terangun, Pining, Blangpegayon, Puteri Betung, Dabun Gelang,
Blangjerango, Teripe Jaya, Pantan Cuaca.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981141',
            'Peta Aceh Utara, Atlas Aceh Utara',
            NULL,
            '912.5981141 Peta Aceh Utara, Atlas Aceh Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598114' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Baktiya, Dewantara, Kuta Makmur, Lhoksukon, Matangkuli, Muara Batu, Meurah Mulia, Samudera, Seunuddon,"},{"type":"note","text":"Syamtalira Aron, Syamtalira Bayu, Tanah Luas, Tanah Pasir, T. Jambo Aye, Sawang, Nisam, Cot Girek, Langkahan, Baktiya Barat, Paya"},{"type":"note","text":"Bakong, Nibong, Simpang Kramat, Lapang, Pirak Timur, Geuredong Pase, Banda Baro, Nisam Antara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":3,"raw_title":"912.5981141 Peta Aceh Utara, Atlas Aceh Utara"}]'::jsonb,
            3,
            'Begitu juga peta/atlas Baktiya, Dewantara, Kuta Makmur, Lhoksukon, Matangkuli, Muara Batu, Meurah Mulia, Samudera, Seunuddon,
Syamtalira Aron, Syamtalira Bayu, Tanah Luas, Tanah Pasir, T. Jambo Aye, Sawang, Nisam, Cot Girek, Langkahan, Baktiya Barat, Paya
Bakong, Nibong, Simpang Kramat, Lapang, Pirak Timur, Geuredong Pase, Banda Baro, Nisam Antara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981142',
            'Peta Lhokseumawe, Atlas Lhokseumawe',
            NULL,
            '912.5981142 Peta Lhokseumawe, Atlas Lhokseumawe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598114' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Muara Dua, Banda Sakti, Blang Mangat, Muara Satu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":4,"raw_title":"912.5981142 Peta Lhokseumawe, Atlas Lhokseumawe"}]'::jsonb,
            4,
            'Begitu juga peta/atlas Muara Dua, Banda Sakti, Blang Mangat, Muara Satu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981143',
            'Peta Bireuen, Atlas Bireuen',
            NULL,
            '912.5981143 Peta Bireuen, Atlas Bireuen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598114' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Samalanga, Jeunieb, Peudada, Jeumpa, Peusangan, Makmur, Gandapura, Pandrah, Juli, Jangka, Simpang"},{"type":"note","text":"Mamplam, Peulimbang, Kota Juang, Kuala, Peusangan Siblah Krueng, Peusangan Selatan, Kuta Blang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":4,"raw_title":"912.5981143 Peta Bireuen, Atlas Bireuen"}]'::jsonb,
            4,
            'Begitu juga peta/atlas Samalanga, Jeunieb, Peudada, Jeumpa, Peusangan, Makmur, Gandapura, Pandrah, Juli, Jangka, Simpang
Mamplam, Peulimbang, Kota Juang, Kuala, Peusangan Siblah Krueng, Peusangan Selatan, Kuta Blang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981161',
            'Peta Aceh Selatan, Atlas Aceh Selatan',
            NULL,
            '912.5981161 Peta Aceh Selatan, Atlas Aceh Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598116' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bakongan, Kluet Utara, Kluet Selatan, Labuhan Haji, Meukek, Samadua, Sawang, Tapaktuan, Trumon, Pasie"},{"type":"note","text":"Raja, Labuhan Haji Timur, Labuhan Haji Barat, Kluet Tengah, Kluet Timur, Bakongan Timur, Trumon Timur, Kota Bahagia, Trumon"},{"type":"note","text":"Tengah."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":4,"raw_title":"912.5981161 Peta Aceh Selatan, Atlas Aceh Selatan"}]'::jsonb,
            4,
            'Begitu juga peta/atlas Bakongan, Kluet Utara, Kluet Selatan, Labuhan Haji, Meukek, Samadua, Sawang, Tapaktuan, Trumon, Pasie
Raja, Labuhan Haji Timur, Labuhan Haji Barat, Kluet Tengah, Kluet Timur, Bakongan Timur, Trumon Timur, Kota Bahagia, Trumon
Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981162',
            'Peta Aceh Barat Daya, Atlas Aceh Barat Daya',
            NULL,
            '912.5981162 Peta Aceh Barat Daya, Atlas Aceh Barat Daya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598116' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Blang Pidie,Tangan-Tangan, Manggeng, Susoh, Kuala Batee, Babah Rot, Setia, Jeumpa, Lembah Sabil."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":4,"raw_title":"912.5981162 Peta Aceh Barat Daya, Atlas Aceh Barat Daya"}]'::jsonb,
            4,
            'Begitu juga peta/atlas Blang Pidie,Tangan-Tangan, Manggeng, Susoh, Kuala Batee, Babah Rot, Setia, Jeumpa, Lembah Sabil.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981163',
            'Peta Aceh Singkil, Atlas Aceh Singkil',
            NULL,
            '912.5981163 Peta Aceh Singkil, Atlas Aceh Singkil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598116' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pulau Banyak, Simpang Kanan, Singkil, Gunung Meriah, Kota Baharu, Singkil Utara, Danau Paris, Suro Makmur,"},{"type":"note","text":"Singkohor, Kuala Baru, Pulau Banyak Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":4,"raw_title":"912.5981163 Peta Aceh Singkil, Atlas Aceh Singkil"}]'::jsonb,
            4,
            'Begitu juga peta/atlas Pulau Banyak, Simpang Kanan, Singkil, Gunung Meriah, Kota Baharu, Singkil Utara, Danau Paris, Suro Makmur,
Singkohor, Kuala Baru, Pulau Banyak Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981164'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981164',
            'Peta Subulussalam, Atlas Subulussalam',
            NULL,
            '912.5981164 Peta Subulussalam, Atlas Subulussalam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598116' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Simpang Kiri, Penanggalan, Rundeng, Sultan Daulat, Longkib."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":5,"raw_title":"912.5981164 Peta Subulussalam, Atlas Subulussalam"}]'::jsonb,
            5,
            'Begitu juga peta/atlas Simpang Kiri, Penanggalan, Rundeng, Sultan Daulat, Longkib.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981171'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981171',
            'Peta Aceh Timur, Atlas Aceh Timur',
            NULL,
            '912.5981171 Peta Aceh Timur, Atlas Aceh Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598117' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Darul Aman, Julok, Idi Rayeuk, Birem Bayeun, Serbajadi, Nurussalam, Peureulak, Rantau Selamat, Simpang"},{"type":"note","text":"Ulim, Rantau Peureulak, Pante Bidari, Madat, Indra Makmu, Idi Tunong, Banda Alam, Peudawa, Peureulak Timur, Peureulak Barat,"},{"type":"note","text":"Sungai Raya, Simpang Jernih, Darul Ihsan, Darul Falah, Idi Timur, Peunaron."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":5,"raw_title":"912.5981171 Peta Aceh Timur, Atlas Aceh Timur"}]'::jsonb,
            5,
            'Begitu juga peta/atlas Darul Aman, Julok, Idi Rayeuk, Birem Bayeun, Serbajadi, Nurussalam, Peureulak, Rantau Selamat, Simpang
Ulim, Rantau Peureulak, Pante Bidari, Madat, Indra Makmu, Idi Tunong, Banda Alam, Peudawa, Peureulak Timur, Peureulak Barat,
Sungai Raya, Simpang Jernih, Darul Ihsan, Darul Falah, Idi Timur, Peunaron.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981172'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981172',
            'Peta Langsa, Atlas Langsa',
            NULL,
            '912.5981172 Peta Langsa, Atlas Langsa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598117' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Langsa Timur, Langsa Barat, Langsa Kota, Langsa Lama, Langsa Baro."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":5,"raw_title":"912.5981172 Peta Langsa, Atlas Langsa"}]'::jsonb,
            5,
            'Begitu juga peta/atlas Langsa Timur, Langsa Barat, Langsa Kota, Langsa Lama, Langsa Baro.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981173'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981173',
            'Peta Aceh Tamiang, Atlas Aceh Tamiang',
            NULL,
            '912.5981173 Peta Aceh Tamiang, Atlas Aceh Tamiang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598117' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Manyak Payed, Bendahara, Karang Baru, Seruway, Kota Kualasinpang, Kejuruan Muda, Tamiang Hulu, Rantau,"},{"type":"note","text":"Banda Mulia, Bandar Pusaka, Tenggulun, Sekerak."},{"type":"note","text":"Peta Sumatera Utara"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":5,"raw_title":"912.5981173 Peta Aceh Tamiang, Atlas Aceh Tamiang"}]'::jsonb,
            5,
            'Begitu juga peta/atlas Manyak Payed, Bendahara, Karang Baru, Seruway, Kota Kualasinpang, Kejuruan Muda, Tamiang Hulu, Rantau,
Banda Mulia, Bandar Pusaka, Tenggulun, Sekerak.
Peta Sumatera Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981211',
            'Peta Medan, Atlas Medan',
            NULL,
            '912.5981211 Peta Medan, Atlas Medan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Medan Kota, Medan Sunggal, Medan Helvetia, Medan Denai, Medan Barat, Medan Deli, Medan Tuntungan,"},{"type":"note","text":"Medan Belawan, Medan Amplas, Medan Area, Medan Johor, Medan Marelan, Medan Labuhan, Medan Tembung, Medan Maimun,"},{"type":"note","text":"Medan Polonia, Medan Baru, Medan Perjuangan, Medan Petisah, Medan Timur, Medan Selayang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":5,"raw_title":"912.5981211 Peta Medan, Atlas Medan"}]'::jsonb,
            5,
            'Begitu juga peta/atlas Medan Kota, Medan Sunggal, Medan Helvetia, Medan Denai, Medan Barat, Medan Deli, Medan Tuntungan,
Medan Belawan, Medan Amplas, Medan Area, Medan Johor, Medan Marelan, Medan Labuhan, Medan Tembung, Medan Maimun,
Medan Polonia, Medan Baru, Medan Perjuangan, Medan Petisah, Medan Timur, Medan Selayang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981212',
            'Peta Deli Serdang, Atlas Deli Serdang',
            NULL,
            '912.5981212 Peta Deli Serdang, Atlas Deli Serdang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Gunung Meriah, Tanjung Morawa, Sibolangit, Kutalimbaru, Pancur Batu, Namorambe, Sibiru-biru, STM Hilir,"},{"type":"note","text":"Bangun Purba, Galang, STM Hulu, Patumbak, Deli Tua, Sunggal, Hamparan Perak, Labuhan Deli, Percut Sei Tuan, Batang Kuis, Lubuk"},{"type":"note","text":"Pakam, Pagar Merbau, Pantai Labu, Beringin."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":6,"raw_title":"912.5981212 Peta Deli Serdang, Atlas Deli Serdang"}]'::jsonb,
            6,
            'Begitu juga peta/atlas Gunung Meriah, Tanjung Morawa, Sibolangit, Kutalimbaru, Pancur Batu, Namorambe, Sibiru-biru, STM Hilir,
Bangun Purba, Galang, STM Hulu, Patumbak, Deli Tua, Sunggal, Hamparan Perak, Labuhan Deli, Percut Sei Tuan, Batang Kuis, Lubuk
Pakam, Pagar Merbau, Pantai Labu, Beringin.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981213'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981213',
            'Peta Serdang Bedagai, Atlas Serdang Bedagai',
            NULL,
            '912.5981213 Peta Serdang Bedagai, Atlas Serdang Bedagai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pantai Cermin, Perbaungan, Teluk Mengkudu, Sei. Rampah, Tanjung Beringin, Bandar Khalifah, Dolok Merawan,"},{"type":"note","text":"Sipispis, Dolok Masihul, Kotarih, Silinda, Serba Jadi, Tebing Tinggi, Pegajahan, Sei. Bamban, Tebing Syahbandar, Bintang Bayu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":6,"raw_title":"912.5981213 Peta Serdang Bedagai, Atlas Serdang Bedagai"}]'::jsonb,
            6,
            'Begitu juga peta/atlas Pantai Cermin, Perbaungan, Teluk Mengkudu, Sei. Rampah, Tanjung Beringin, Bandar Khalifah, Dolok Merawan,
Sipispis, Dolok Masihul, Kotarih, Silinda, Serba Jadi, Tebing Tinggi, Pegajahan, Sei. Bamban, Tebing Syahbandar, Bintang Bayu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981221',
            'Peta Binjai, Atlas Binjai',
            NULL,
            '912.5981221 Peta Binjai, Atlas Binjai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598122' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Binjai Utara, Binjai Kota, Binjai Barat, Binjai Timur, Binjai Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":6,"raw_title":"912.5981221 Peta Binjai, Atlas Binjai"}]'::jsonb,
            6,
            'Begitu juga peta/atlas Binjai Utara, Binjai Kota, Binjai Barat, Binjai Timur, Binjai Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981222',
            'Peta Langkat, Atlas Langkat',
            NULL,
            '912.5981222 Peta Langkat, Atlas Langkat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598122' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bahorok, Salapian, Kuala, Sei Bingei, Binjai, Selesai, Stabat, Wampu, Secanggang, Hinai, Tanjung Pura, Padang"},{"type":"note","text":"Tualang, Gebang, Babalan, Pangkalan Susu, Besitang, Sei Lepan, Brandan Barat, Batang Serangan, Sawit Seberang, Sirapit,"},{"type":"note","text":"Kutambaru, Pematang Jaya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":6,"raw_title":"912.5981222 Peta Langkat, Atlas Langkat"}]'::jsonb,
            6,
            'Begitu juga peta/atlas Bahorok, Salapian, Kuala, Sei Bingei, Binjai, Selesai, Stabat, Wampu, Secanggang, Hinai, Tanjung Pura, Padang
Tualang, Gebang, Babalan, Pangkalan Susu, Besitang, Sei Lepan, Brandan Barat, Batang Serangan, Sawit Seberang, Sirapit,
Kutambaru, Pematang Jaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981231',
            'Peta Pematangsiantar, Atlas Pematangsiantar',
            NULL,
            '912.5981231 Peta Pematangsiantar, Atlas Pematangsiantar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Siantar Timur, Siantar Barat, Siantar Utara, Siantar Selatan, Siantar Marihat, Siantar Martoba, Siantar Sitalasari,"},{"type":"note","text":"Siantar Marimbun."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":6,"raw_title":"912.5981231 Peta Pematangsiantar, Atlas Pematangsiantar"}]'::jsonb,
            6,
            'Begitu juga peta/atlas Siantar Timur, Siantar Barat, Siantar Utara, Siantar Selatan, Siantar Marihat, Siantar Martoba, Siantar Sitalasari,
Siantar Marimbun.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981232',
            'Peta Asahan, Atlas Asahan',
            NULL,
            '912.5981232 Peta Asahan, Atlas Asahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Meranti, Air Joman, Tanjung Balai, Sei Kepayang, Simpang Empat, Air Batu, Pulau Rakyat, Bandar Pulau, Buntu"},{"type":"note","text":"Pane, Bandar Pasir Mandoge, Aek Kuasan, Kota Kisaran Barat, Kota Kisaran Timur, Aek Songsongan, Rahunig, Sei Dadap, Sei."},{"type":"note","text":"Kepayang Barat, Sei. Kepayang Timur, Tinggi Raja, Setia Janji, Silau Laut, Rawang Panca Arga, Pulo Bandring, Teluk Dalam, Aek"},{"type":"note","text":"Ledong."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":6,"raw_title":"912.5981232 Peta Asahan, Atlas Asahan"}]'::jsonb,
            6,
            'Begitu juga peta/atlas Meranti, Air Joman, Tanjung Balai, Sei Kepayang, Simpang Empat, Air Batu, Pulau Rakyat, Bandar Pulau, Buntu
Pane, Bandar Pasir Mandoge, Aek Kuasan, Kota Kisaran Barat, Kota Kisaran Timur, Aek Songsongan, Rahunig, Sei Dadap, Sei.
Kepayang Barat, Sei. Kepayang Timur, Tinggi Raja, Setia Janji, Silau Laut, Rawang Panca Arga, Pulo Bandring, Teluk Dalam, Aek
Ledong.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981233'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981233',
            'Peta Simalungun, Atlas Simalungun',
            NULL,
            '912.5981233 Peta Simalungun, Atlas Simalungun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Siantar, Gunung Malela, Gunung Maligas, Panei, Panombeian Pane, Jorlang Hataran, Raya Kahean, Bosar"},{"type":"note","text":"Maligas, Sidamanik, Pematang Sidamanik, Tanah Jawa, Hatonduhan, Dolok Panribuan, Purba, Haranggaol Horison, Girsang Sipangan"},{"type":"note","text":"Bolon, Dolok Batu Nanggar, Huta Bayu Raja, Jawa Maraja Bah Jambi, Dolok Pardamean, Pematang Bandar, Bandar Huluan, Bandar,"},{"type":"note","text":"Bandar Masilam, Silimakuta, Dolok Silau, Silou Kahean, Tapian Dolok, Raya, Ujung Padang, Pamatang Silima Huta."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":7,"raw_title":"912.5981233 Peta Simalungun, Atlas Simalungun"}]'::jsonb,
            7,
            'Begitu juga peta/atlas Siantar, Gunung Malela, Gunung Maligas, Panei, Panombeian Pane, Jorlang Hataran, Raya Kahean, Bosar
Maligas, Sidamanik, Pematang Sidamanik, Tanah Jawa, Hatonduhan, Dolok Panribuan, Purba, Haranggaol Horison, Girsang Sipangan
Bolon, Dolok Batu Nanggar, Huta Bayu Raja, Jawa Maraja Bah Jambi, Dolok Pardamean, Pematang Bandar, Bandar Huluan, Bandar,
Bandar Masilam, Silimakuta, Dolok Silau, Silou Kahean, Tapian Dolok, Raya, Ujung Padang, Pamatang Silima Huta.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981234'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981234',
            'Peta Tebing Tinggi, Atlas Tebing Tinggi',
            NULL,
            '912.5981234 Peta Tebing Tinggi, Atlas Tebing Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Padang Hulu, Rambutan, Padang Hilir, Bajenis, Tebing Tinggi Kota."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":7,"raw_title":"912.5981234 Peta Tebing Tinggi, Atlas Tebing Tinggi"}]'::jsonb,
            7,
            'Begitu juga peta/atlas Padang Hulu, Rambutan, Padang Hilir, Bajenis, Tebing Tinggi Kota.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981235'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981235',
            'Peta Tanjung Balai, Atlas Tanjung Balai',
            NULL,
            '912.5981235 Peta Tanjung Balai, Atlas Tanjung Balai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tanjung Balai Selatan, Tanjung Balai Utara, Sei Tualang Raso, Teluk Nibung, Datuk Bandar, Datuk Bandar Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":7,"raw_title":"912.5981235 Peta Tanjung Balai, Atlas Tanjung Balai"}]'::jsonb,
            7,
            'Begitu juga peta/atlas Tanjung Balai Selatan, Tanjung Balai Utara, Sei Tualang Raso, Teluk Nibung, Datuk Bandar, Datuk Bandar Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [912.598183 … 912.5981235] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
