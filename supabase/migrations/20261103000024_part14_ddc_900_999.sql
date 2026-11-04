-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [915.983413 … 915.986511] (Bagian 14 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983413'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983413',
            'Geografi Lamandau',
            NULL,
            '915.983413 Geografi Lamandau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lamandau, Delang, Bulik, Bulik Timur, Menthobi Raya, Sematu Jaya, Belantikan Raya, Batang Kawa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":108,"raw_title":"915.983413 Geografi Lamandau"}]'::jsonb,
            108,
            'Begitu juga geografi Lamandau, Delang, Bulik, Bulik Timur, Menthobi Raya, Sematu Jaya, Belantikan Raya, Batang Kawa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983421',
            'Geografi Seruyan',
            NULL,
            '915.983421 Geografi Seruyan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Seruyan Hilir, Seruyan Tengah, Danau Sembuluh, Hanau, Seruyan Hulu, Seruyan Hilir Timur, Seruyan Raya,"},{"type":"note","text":"Danau Seluluk, Batu Ampar, Suling Tambun, Sembuluh Raya, Natai Kelampai, Sepan Biha, Seruyan Hulu Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":108,"raw_title":"915.983421 Geografi Seruyan"}]'::jsonb,
            108,
            'Begitu juga geografi Seruyan Hilir, Seruyan Tengah, Danau Sembuluh, Hanau, Seruyan Hulu, Seruyan Hilir Timur, Seruyan Raya,
Danau Seluluk, Batu Ampar, Suling Tambun, Sembuluh Raya, Natai Kelampai, Sepan Biha, Seruyan Hulu Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983422',
            'Geografi Kotawaringin Timur',
            NULL,
            '915.983422 Geografi Kotawaringin Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Besi, Cempaga, Mentaya Hulu, Parenggean, Baamang, Mentawa Baru ketapang, Mentaya Hilir Utara,"},{"type":"note","text":"Mentaya Hilir Selatan, Pulau Hanaut, Antang Kalang, Teluk Sampit, Seranau, Cempaga Hulu, Telawang, Bukit Santuai, Tualan Hulu,"},{"type":"note","text":"Telaga Antang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":108,"raw_title":"915.983422 Geografi Kotawaringin Timur"}]'::jsonb,
            108,
            'Begitu juga geografi Kota Besi, Cempaga, Mentaya Hulu, Parenggean, Baamang, Mentawa Baru ketapang, Mentaya Hilir Utara,
Mentaya Hilir Selatan, Pulau Hanaut, Antang Kalang, Teluk Sampit, Seranau, Cempaga Hulu, Telawang, Bukit Santuai, Tualan Hulu,
Telaga Antang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983431',
            'Geografi Katingan',
            NULL,
            '915.983431 Geografi Katingan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98343' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kampiang, Katingan Hilir, Tewang Sangalang Garing, Pulau Malan, Katingan Tengah, Sanaman Mantikei, Marikit,"},{"type":"note","text":"Katingan Hulu, Mendawai, Katingan Kuala, Tasik Payawan, Petak Malai, Bukit Raya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":109,"raw_title":"915.983431 Geografi Katingan"}]'::jsonb,
            109,
            'Begitu juga geografi Kampiang, Katingan Hilir, Tewang Sangalang Garing, Pulau Malan, Katingan Tengah, Sanaman Mantikei, Marikit,
Katingan Hulu, Mendawai, Katingan Kuala, Tasik Payawan, Petak Malai, Bukit Raya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983432',
            'Geografi Gunung Mas',
            NULL,
            '915.983432 Geografi Gunung Mas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98343' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sepang Simin, Kurun, Tewah, Kahayan Hulu Utara, Rungan, Manuhing, Mihing Raya, Damang Batu, Miri Manasa,"},{"type":"note","text":"Rungan Hulu, Mahuning Raya, Rungan Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":109,"raw_title":"915.983432 Geografi Gunung Mas"}]'::jsonb,
            109,
            'Begitu juga geografi Sepang Simin, Kurun, Tewah, Kahayan Hulu Utara, Rungan, Manuhing, Mihing Raya, Damang Batu, Miri Manasa,
Rungan Hulu, Mahuning Raya, Rungan Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983441',
            'Geografi Palangka Raya',
            NULL,
            '915.983441 Geografi Palangka Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98344' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pahandut, Bukit Batu, Jekan Raya, Sabangau, Rakumpit"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":109,"raw_title":"915.983441 Geografi Palangka Raya"}]'::jsonb,
            109,
            'Begitu juga geografi Pahandut, Bukit Batu, Jekan Raya, Sabangau, Rakumpit'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983442',
            'Geografi Pulang Pisau',
            NULL,
            '915.983442 Geografi Pulang Pisau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98344' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pandih Batu, Kahayan Kuala, Kahayan Tengah, Banama Tingang, Kahayan Hilir, Maliku, Jabiren, Sebangau Kuala"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":109,"raw_title":"915.983442 Geografi Pulang Pisau"}]'::jsonb,
            109,
            'Begitu juga geografi Pandih Batu, Kahayan Kuala, Kahayan Tengah, Banama Tingang, Kahayan Hilir, Maliku, Jabiren, Sebangau Kuala'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983443',
            'Geografi Kapuas',
            NULL,
            '915.983443 Geografi Kapuas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98344' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Selat, Kapuas Hilir, Kapuas Timur, Kapuas Kuala, Kapuas Barat, Pulau Petak, Kapuas Murung, Basarang,"},{"type":"note","text":"Mantangai, Timpah, Kapuas Tengah, Kapuas Hulu, Tamban Catur, Pasak Talawang, Mandau Talawang, Dadahup, Bataguh"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":109,"raw_title":"915.983443 Geografi Kapuas"}]'::jsonb,
            109,
            'Begitu juga geografi Selat, Kapuas Hilir, Kapuas Timur, Kapuas Kuala, Kapuas Barat, Pulau Petak, Kapuas Murung, Basarang,
Mantangai, Timpah, Kapuas Tengah, Kapuas Hulu, Tamban Catur, Pasak Talawang, Mandau Talawang, Dadahup, Bataguh'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983451'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983451',
            'Geografi Barito Selatan',
            NULL,
            '915.983451 Geografi Barito Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Jenamas, Dusun Hilir, Karau Kuala, Dusun Utara, Gunung Bintang Awai, Dusun Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":110,"raw_title":"915.983451 Geografi Barito Selatan"}]'::jsonb,
            110,
            'Begitu juga geografi Jenamas, Dusun Hilir, Karau Kuala, Dusun Utara, Gunung Bintang Awai, Dusun Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983452',
            'Geografi Barito Timur',
            NULL,
            '915.983452 Geografi Barito Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Dusun Timur, Banua Lima, Patangkep Tutui, Awang, Dusun Tengah, Pematang Karau, Paju Epat, Raren Batuah,"},{"type":"note","text":"Paku, Karusen Janang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":110,"raw_title":"915.983452 Geografi Barito Timur"}]'::jsonb,
            110,
            'Begitu juga geografi Dusun Timur, Banua Lima, Patangkep Tutui, Awang, Dusun Tengah, Pematang Karau, Paju Epat, Raren Batuah,
Paku, Karusen Janang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983453'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983453',
            'Geografi Barito Utara',
            NULL,
            '915.983453 Geografi Barito Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Montalat, Gunung Timang, Gunung Purei, Teweh Timur, Teweh Tengah, Lahei, Teweh Baru, Teweh Selatan, Lahei"},{"type":"note","text":"Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":110,"raw_title":"915.983453 Geografi Barito Utara"}]'::jsonb,
            110,
            'Begitu juga geografi Montalat, Gunung Timang, Gunung Purei, Teweh Timur, Teweh Tengah, Lahei, Teweh Baru, Teweh Selatan, Lahei
Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983454'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983454',
            'Geografi Murung Raya',
            NULL,
            '915.983454 Geografi Murung Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Murung, Tanah Siang, Laung Tuhup, Permata Intan, Sumber Barito, Barito Tuhup Raya, Tanah Siang Selatan,"},{"type":"note","text":"Sungai Babuat, Seribu Riam, Uut Murung"},{"type":"note","text":"Perjalanan Wisata di Kalimantan Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":110,"raw_title":"915.983454 Geografi Murung Raya"}]'::jsonb,
            110,
            'Begitu juga geografi Murung, Tanah Siang, Laung Tuhup, Permata Intan, Sumber Barito, Barito Tuhup Raya, Tanah Siang Selatan,
Sungai Babuat, Seribu Riam, Uut Murung
Perjalanan Wisata di Kalimantan Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983604',
            'Perjalanan Wisata di Kalimantan Selatan',
            NULL,
            '915.983604 Perjalanan Wisata di Kalimantan Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Kalimantan Selatan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":115,"raw_title":"915.983604 Perjalanan Wisata di Kalimantan Selatan"}]'::jsonb,
            115,
            'tempat wisata/pariwisata Kalimantan Selatan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983611'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983611',
            'Geografi Banjarmasin',
            NULL,
            '915.983611 Geografi Banjarmasin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Banjarmasin Selatan, Banjarmasin Timur, Banjarmasin Barat, Banjarmasin Utara, Banjarmasin Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":113,"raw_title":"915.983611 Geografi Banjarmasin"}]'::jsonb,
            113,
            'Begitu juga geografi Banjarmasin Selatan, Banjarmasin Timur, Banjarmasin Barat, Banjarmasin Utara, Banjarmasin Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983612'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983612',
            'Geografi Tanah Laut',
            NULL,
            '915.983612 Geografi Tanah Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Takisung, Jorong, Pelaihari, Kurau, Bati Bati, Panyipatan, Kintap, Tambang Ulang, Batu Ampar, Bajuin, Bumi"},{"type":"note","text":"Makmur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":113,"raw_title":"915.983612 Geografi Tanah Laut"}]'::jsonb,
            113,
            'Begitu juga geografi Takisung, Jorong, Pelaihari, Kurau, Bati Bati, Panyipatan, Kintap, Tambang Ulang, Batu Ampar, Bajuin, Bumi
Makmur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983613'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983613',
            'Geografi Banjar Baru',
            NULL,
            '915.983613 Geografi Banjar Baru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Landasan Ulin, Cempaka, Banjarbaru Utara, Banjarbaru Selatan, Liang Anggang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":113,"raw_title":"915.983613 Geografi Banjar Baru"}]'::jsonb,
            113,
            'Begitu juga geografi Landasan Ulin, Cempaka, Banjarbaru Utara, Banjarbaru Selatan, Liang Anggang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983614'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983614',
            'Geografi Banjar',
            NULL,
            '915.983614 Geografi Banjar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Aluh Aluh, Kertak Hanyar, Gambut, Sungai Tabuk, Martapura, Karang Intan, Astambul, Simpang Empat, Pengarom,"},{"type":"note","text":"Sungai Pinang, Aranio, Mataraman, Beruntung Baru, Martapura Barat, Martapura Timur, Sambung Makmur, Paramasan, Telaga"},{"type":"note","text":"Bauntung, Tatah Makmur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":113,"raw_title":"915.983614 Geografi Banjar"}]'::jsonb,
            113,
            'Begitu juga geografi Aluh Aluh, Kertak Hanyar, Gambut, Sungai Tabuk, Martapura, Karang Intan, Astambul, Simpang Empat, Pengarom,
Sungai Pinang, Aranio, Mataraman, Beruntung Baru, Martapura Barat, Martapura Timur, Sambung Makmur, Paramasan, Telaga
Bauntung, Tatah Makmur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983621',
            'Geografi Barito Kuala',
            NULL,
            '915.983621 Geografi Barito Kuala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tabunganen, Tamban, Anjir Pasar, Anjir Muara, Alalak, Mandastana, Rantau Badauh, Belawang, Cerbon,"},{"type":"note","text":"Bakumpai, Kuripan, Tabukan, Mekarsari, Barambai, Marabahan, Wanaraya, Jejangkit"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":114,"raw_title":"915.983621 Geografi Barito Kuala"}]'::jsonb,
            114,
            'Begitu juga geografi Tabunganen, Tamban, Anjir Pasar, Anjir Muara, Alalak, Mandastana, Rantau Badauh, Belawang, Cerbon,
Bakumpai, Kuripan, Tabukan, Mekarsari, Barambai, Marabahan, Wanaraya, Jejangkit'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983622',
            'Geografi Tapin',
            NULL,
            '915.983622 Geografi Tapin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Binuang, Tapin Selatan, Tapin Tengah, Tapin Utara, Candi Laras Selatan, Candi Laras Utara, Bakarangan, Piani,"},{"type":"note","text":"Bungur, Lokpaikat, Salam Babaris, Hatungun"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":114,"raw_title":"915.983622 Geografi Tapin"}]'::jsonb,
            114,
            'Begitu juga geografi Binuang, Tapin Selatan, Tapin Tengah, Tapin Utara, Candi Laras Selatan, Candi Laras Utara, Bakarangan, Piani,
Bungur, Lokpaikat, Salam Babaris, Hatungun'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983631'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983631',
            'Geografi Hulu Sungai Selatan',
            NULL,
            '915.983631 Geografi Hulu Sungai Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sungai Raya, Padang Batung, Telaga Langsat, Angkinang, Kandangan, Simpur, Daha Selatan, Daha Utara,"},{"type":"note","text":"Kalumpang, Loksado, Daha Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":114,"raw_title":"915.983631 Geografi Hulu Sungai Selatan"}]'::jsonb,
            114,
            'Begitu juga geografi Sungai Raya, Padang Batung, Telaga Langsat, Angkinang, Kandangan, Simpur, Daha Selatan, Daha Utara,
Kalumpang, Loksado, Daha Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983632',
            'Geografi Hulu Sungai Tengah',
            NULL,
            '915.983632 Geografi Hulu Sungai Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Haruyan, Batu Benawa, Labuan Amas Selatan, Labuan Amas Utara, Pandawan, Barabai, Batang Alai Selatan,"},{"type":"note","text":"Batang Alai Utara, Hantakan, Batang Alai Timur, Limpasu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":114,"raw_title":"915.983632 Geografi Hulu Sungai Tengah"}]'::jsonb,
            114,
            'Begitu juga geografi Haruyan, Batu Benawa, Labuan Amas Selatan, Labuan Amas Utara, Pandawan, Barabai, Batang Alai Selatan,
Batang Alai Utara, Hantakan, Batang Alai Timur, Limpasu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983633'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983633',
            'Geografi Hulu Sungai Utara',
            NULL,
            '915.983633 Geografi Hulu Sungai Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Danau Panggung, Babirik, Sungai Pandan, Amuntai Selatan, Amuntai Tengah, Amuntai Utara, Banjang, Haur"},{"type":"note","text":"Gading, Paminggir, Sungai Tabukan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":114,"raw_title":"915.983633 Geografi Hulu Sungai Utara"}]'::jsonb,
            114,
            'Begitu juga geografi Danau Panggung, Babirik, Sungai Pandan, Amuntai Selatan, Amuntai Tengah, Amuntai Utara, Banjang, Haur
Gading, Paminggir, Sungai Tabukan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983641'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983641',
            'Geografi Tabalong',
            NULL,
            '915.983641 Geografi Tabalong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Banua Lawas, Kelua, Tanta, Tanjung, Haruai, Murung Pudak, Muara Uya, Muara Harus, Pugaan, Upau, Jaro,"},{"type":"note","text":"Bintang Ara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":114,"raw_title":"915.983641 Geografi Tabalong"}]'::jsonb,
            114,
            'Begitu juga geografi Banua Lawas, Kelua, Tanta, Tanjung, Haruai, Murung Pudak, Muara Uya, Muara Harus, Pugaan, Upau, Jaro,
Bintang Ara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983642'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983642',
            'Geografi Balangan',
            NULL,
            '915.983642 Geografi Balangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Juai, Halong, Awayan, Batu Mandi, Lampihong, Paringin, Paringin Selatan, Tebing Tinggi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":115,"raw_title":"915.983642 Geografi Balangan"}]'::jsonb,
            115,
            'Begitu juga geografi Juai, Halong, Awayan, Batu Mandi, Lampihong, Paringin, Paringin Selatan, Tebing Tinggi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983651'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983651',
            'Geografi Kotabaru',
            NULL,
            '915.983651 Geografi Kotabaru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98365' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pulausembilan, Pulaulaut Barat, Pulaulaut Selatan, Pulaulaut Timur, Pulausebuku, Pulaulaut Utara, Kelumpang"},{"type":"note","text":"Selatan, Kelumpang Hulu, Kelumpang Tengah, Kelumpang Utara, Pamukan Selatan, Sampanahan, Pamukan Utara, Hampang,"},{"type":"note","text":"Sungaidurian, Pulaulaut Tengah, Kelumpang Hilir, Kelumpang Barat, Pamukan Barat, Pulaulaut Kepulauan, Pulaulaut Tanjung Selayar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":115,"raw_title":"915.983651 Geografi Kotabaru"}]'::jsonb,
            115,
            'Begitu juga geografi Pulausembilan, Pulaulaut Barat, Pulaulaut Selatan, Pulaulaut Timur, Pulausebuku, Pulaulaut Utara, Kelumpang
Selatan, Kelumpang Hulu, Kelumpang Tengah, Kelumpang Utara, Pamukan Selatan, Sampanahan, Pamukan Utara, Hampang,
Sungaidurian, Pulaulaut Tengah, Kelumpang Hilir, Kelumpang Barat, Pamukan Barat, Pulaulaut Kepulauan, Pulaulaut Tanjung Selayar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983652'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983652',
            'Geografi Tanah Bumbu',
            NULL,
            '915.983652 Geografi Tanah Bumbu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98365' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Batu Licin, Kusan Hilir, Sungai Loban, Satui, Kusan Hulu, Simpang Empat, Karang Bintang, Mantewe, Angsana,"},{"type":"note","text":"Kuranji"},{"type":"note","text":"Perjalanan Wisata di Kalimantan Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":115,"raw_title":"915.983652 Geografi Tanah Bumbu"}]'::jsonb,
            115,
            'Begitu juga geografi Batu Licin, Kusan Hilir, Sungai Loban, Satui, Kusan Hulu, Simpang Empat, Karang Bintang, Mantewe, Angsana,
Kuranji
Perjalanan Wisata di Kalimantan Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983804',
            'Perjalanan Wisata di Kalimantan Timur',
            NULL,
            '915.983804 Perjalanan Wisata di Kalimantan Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9838' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Kalimantan Timur masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":120,"raw_title":"915.983804 Perjalanan Wisata di Kalimantan Timur"}]'::jsonb,
            120,
            'tempat wisata/pariwisata Kalimantan Timur masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983811',
            'Geografi Balikpapan',
            NULL,
            '915.983811 Geografi Balikpapan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Balikpapan Timur, Balikpapan Barat, Balikpapan Utara, Balikpapan Tengah, Balikpapan Selatan, Balikpapan Kota"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":118,"raw_title":"915.983811 Geografi Balikpapan"}]'::jsonb,
            118,
            'Begitu juga geografi Balikpapan Timur, Balikpapan Barat, Balikpapan Utara, Balikpapan Tengah, Balikpapan Selatan, Balikpapan Kota'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983812',
            'Geografi Paser',
            NULL,
            '915.983812 Geografi Paser',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Batu Sopang, Tanjung Harapan, Pasir Balengkong, Tanah Grogot, Kuaro, Long Ikis, Muara Komam, Long Kali,"},{"type":"note","text":"Batu Engau, Muara Samu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":118,"raw_title":"915.983812 Geografi Paser"}]'::jsonb,
            118,
            'Begitu juga geografi Batu Sopang, Tanjung Harapan, Pasir Balengkong, Tanah Grogot, Kuaro, Long Ikis, Muara Komam, Long Kali,
Batu Engau, Muara Samu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983813',
            'Geografi Penajam Paser Utara',
            NULL,
            '915.983813 Geografi Penajam Paser Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Penajam, Waru, Babulu, Sepaku"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":118,"raw_title":"915.983813 Geografi Penajam Paser Utara"}]'::jsonb,
            118,
            'Begitu juga geografi Penajam, Waru, Babulu, Sepaku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983821',
            'Geografi Kutai Barat',
            NULL,
            '915.983821 Geografi Kutai Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Long Iram, Melak, Barong Tongkok, Damai, Muara Lawa, Muara Pahu, Jempang, Bongan, Penyinggahan, Bentian"},{"type":"note","text":"Besar, Linggang Bigung, Nyuatan, Siluq Ngurai, Mook Manaar Bulam, Tering, Sekolaq Darat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":118,"raw_title":"915.983821 Geografi Kutai Barat"}]'::jsonb,
            118,
            'Begitu juga geografi Long Iram, Melak, Barong Tongkok, Damai, Muara Lawa, Muara Pahu, Jempang, Bongan, Penyinggahan, Bentian
Besar, Linggang Bigung, Nyuatan, Siluq Ngurai, Mook Manaar Bulam, Tering, Sekolaq Darat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983822',
            'Geografi Mahakam Ulu',
            NULL,
            '915.983822 Geografi Mahakam Ulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Long Bagun, Long Hubung, Laham, Long Apari, Long Pahangai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":119,"raw_title":"915.983822 Geografi Mahakam Ulu"}]'::jsonb,
            119,
            'Begitu juga geografi Long Bagun, Long Hubung, Laham, Long Apari, Long Pahangai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983831',
            'Geografi Samarinda',
            NULL,
            '915.983831 Geografi Samarinda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Palaran, Samarinda Seberang, Samarinda Ulu, Samarinda Ilir, Samarinda Utara, Sungai Kunjang, Sambutan,"},{"type":"note","text":"Sungai Pinang, Samarinda Kota, Loa Janan Ilir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":119,"raw_title":"915.983831 Geografi Samarinda"}]'::jsonb,
            119,
            'Begitu juga geografi Palaran, Samarinda Seberang, Samarinda Ulu, Samarinda Ilir, Samarinda Utara, Sungai Kunjang, Sambutan,
Sungai Pinang, Samarinda Kota, Loa Janan Ilir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983832',
            'Geografi Kutai Kartanegara',
            NULL,
            '915.983832 Geografi Kutai Kartanegara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Muara Muntai, Loa Kulu, Loa Janan, Anggana, Muara Badak, Tenggarong, Sebulu, Kota Bangun, Kenohan,"},{"type":"note","text":"Kembang Janggut, Muara Kaman, Tabang, Samboja, Muara Jawa, Sanga Sanga, Tenggarong Seberang, Marang Kayu, Muara Wis"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":119,"raw_title":"915.983832 Geografi Kutai Kartanegara"}]'::jsonb,
            119,
            'Begitu juga geografi Muara Muntai, Loa Kulu, Loa Janan, Anggana, Muara Badak, Tenggarong, Sebulu, Kota Bangun, Kenohan,
Kembang Janggut, Muara Kaman, Tabang, Samboja, Muara Jawa, Sanga Sanga, Tenggarong Seberang, Marang Kayu, Muara Wis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983833',
            'Geografi Bontang',
            NULL,
            '915.983833 Geografi Bontang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bontang Utara, Bontang Selatan, Bontang Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":119,"raw_title":"915.983833 Geografi Bontang"}]'::jsonb,
            119,
            'Begitu juga geografi Bontang Utara, Bontang Selatan, Bontang Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983841',
            'Geografi Kutai Timur',
            NULL,
            '915.983841 Geografi Kutai Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98384' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Muara Ancalong, Muara Wahau, Muara Bengkal, Sangatta Utara, Sangkulirang, Busang, Telen, Kombeng,"},{"type":"note","text":"Bengalon, Kaliorang, Sandaran, Sangatta Selatan, Teluk Pandan, Rantau Pulung, Kaubun, Karangan, Batu Ampar, Long Mesangat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":119,"raw_title":"915.983841 Geografi Kutai Timur"}]'::jsonb,
            119,
            'Begitu juga geografi Muara Ancalong, Muara Wahau, Muara Bengkal, Sangatta Utara, Sangkulirang, Busang, Telen, Kombeng,
Bengalon, Kaliorang, Sandaran, Sangatta Selatan, Teluk Pandan, Rantau Pulung, Kaubun, Karangan, Batu Ampar, Long Mesangat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983842',
            'Geografi Berau',
            NULL,
            '915.983842 Geografi Berau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98384' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kelay, Talisayan, Sambaliung, Segah, Tanjung Redeb, Gunung Tabur, Pulau Derawan, Biduk-Biduk, Teluk Bayur,"},{"type":"note","text":"Tabalar, Maratua, Batu Putih, Biatam"},{"type":"note","text":"Perjalanan Wisata di Kalimantan Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":119,"raw_title":"915.983842 Geografi Berau"}]'::jsonb,
            119,
            'Begitu juga geografi Kelay, Talisayan, Sambaliung, Segah, Tanjung Redeb, Gunung Tabur, Pulau Derawan, Biduk-Biduk, Teluk Bayur,
Tabalar, Maratua, Batu Putih, Biatam
Perjalanan Wisata di Kalimantan Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983904',
            'Perjalanan Wisata di Kalimantan Utara',
            NULL,
            '915.983904 Perjalanan Wisata di Kalimantan Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Kalimantan Utara masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":122,"raw_title":"915.983904 Perjalanan Wisata di Kalimantan Utara"}]'::jsonb,
            122,
            'tempat wisata/pariwisata Kalimantan Utara masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983911'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983911',
            'Geografi Tarakan',
            NULL,
            '915.983911 Geografi Tarakan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tarakan Barat, Tarakan Timur, Tarakan Utara, Tarakan Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":122,"raw_title":"915.983911 Geografi Tarakan"}]'::jsonb,
            122,
            'Begitu juga geografi Tarakan Barat, Tarakan Timur, Tarakan Utara, Tarakan Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983912'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983912',
            'Geografi Bulungan',
            NULL,
            '915.983912 Geografi Bulungan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Peso, Peso Hilir, Pulau Bunyu, Sekatak, Tanjung Palas, Tanjung Palas Barat, Tanjung Palas Tengah, Tanjung Palas"},{"type":"note","text":"Timur, Tanjung Palas Utara, Tanjung Selor"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":122,"raw_title":"915.983912 Geografi Bulungan"}]'::jsonb,
            122,
            'Begitu juga geografi Peso, Peso Hilir, Pulau Bunyu, Sekatak, Tanjung Palas, Tanjung Palas Barat, Tanjung Palas Tengah, Tanjung Palas
Timur, Tanjung Palas Utara, Tanjung Selor'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983913'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983913',
            'Geografi Tana Tidung',
            NULL,
            '915.983913 Geografi Tana Tidung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tana Lia (Tanah Lia), Sesayap Hilir, Sesayap"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":122,"raw_title":"915.983913 Geografi Tana Tidung"}]'::jsonb,
            122,
            'Begitu juga geografi Tana Lia (Tanah Lia), Sesayap Hilir, Sesayap'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983921'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983921',
            'Geografi Nunukan',
            NULL,
            '915.983921 Geografi Nunukan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98392' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sembakung, Sebuku, Sebatik Barat, Sebatik, Nunukan, Lumbis, Krayan Selatan, Krayan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":122,"raw_title":"915.983921 Geografi Nunukan"}]'::jsonb,
            122,
            'Begitu juga geografi Sembakung, Sebuku, Sebatik Barat, Sebatik, Nunukan, Lumbis, Krayan Selatan, Krayan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983932'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983932',
            'Geografi Malinau',
            NULL,
            '915.983932 Geografi Malinau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sungai Boh, Pujungan, Mentarang Hulu, Mentarang, Malinau Utara, Malinau Selatan, Malinau Kota, Malinau Barat,"},{"type":"note","text":"Kayan Selatan, Kayan Hulu, Kayan Hilir, Bahau Hulu"},{"type":"note","text":"Perjalanan Wisata di Kalimantan Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":122,"raw_title":"915.983932 Geografi Malinau"}]'::jsonb,
            122,
            'Begitu juga geografi Sungai Boh, Pujungan, Mentarang Hulu, Mentarang, Malinau Utara, Malinau Selatan, Malinau Kota, Malinau Barat,
Kayan Selatan, Kayan Hulu, Kayan Hilir, Bahau Hulu
Perjalanan Wisata di Kalimantan Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984204',
            'Perjalanan Wisata di Sulawesi Utara',
            NULL,
            '915.984204 Perjalanan Wisata di Sulawesi Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Sulawesi Utara masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":126,"raw_title":"915.984204 Perjalanan Wisata di Sulawesi Utara"}]'::jsonb,
            126,
            'tempat wisata/pariwisata Sulawesi Utara masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984211',
            'Geografi Kepulauan Sangihe',
            NULL,
            '915.984211 Geografi Kepulauan Sangihe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98421' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tabukan Utara, Nusa Tabukan, Manganitu Selatan, Tatoareng, Tamako, Manganitu, Tabukan Tengah, Tabukan"},{"type":"note","text":"Selatan, Kendahe, Tahuna, Tabukan Selatan Tengah, Tabukan Selatan Tenggara, Tahuna Barat, Tahuna Timur Kepulauan Marore"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":124,"raw_title":"915.984211 Geografi Kepulauan Sangihe"}]'::jsonb,
            124,
            'Begitu juga geografi Tabukan Utara, Nusa Tabukan, Manganitu Selatan, Tatoareng, Tamako, Manganitu, Tabukan Tengah, Tabukan
Selatan, Kendahe, Tahuna, Tabukan Selatan Tengah, Tabukan Selatan Tenggara, Tahuna Barat, Tahuna Timur Kepulauan Marore'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984212',
            'Geografi Kepulauan Talaud',
            NULL,
            '915.984212 Geografi Kepulauan Talaud',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98421' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lirung, Beo, Rainis, Essang, Nanusa, Kabaruan, Melonguane, Gemeh, Damau, Tampan Amma, Salibabu,"},{"type":"note","text":"Kalongan, Miangas, Beo Utara, Pulutan, Melonguane Timur, Moronge, Beo Selatan, Essang Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":124,"raw_title":"915.984212 Geografi Kepulauan Talaud"}]'::jsonb,
            124,
            'Begitu juga geografi Lirung, Beo, Rainis, Essang, Nanusa, Kabaruan, Melonguane, Gemeh, Damau, Tampan Amma, Salibabu,
Kalongan, Miangas, Beo Utara, Pulutan, Melonguane Timur, Moronge, Beo Selatan, Essang Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984231',
            'Geografi Minahasa Utara',
            NULL,
            '915.984231 Geografi Minahasa Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98423' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kema, Kauditan, Airmadidi, Wori, Dimembe, Likupang Barat, Likupang Timur, Kalawat, Talawaan, Likupang Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":124,"raw_title":"915.984231 Geografi Minahasa Utara"}]'::jsonb,
            124,
            'Begitu juga geografi Kema, Kauditan, Airmadidi, Wori, Dimembe, Likupang Barat, Likupang Timur, Kalawat, Talawaan, Likupang Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984232',
            'Geografi Bitung',
            NULL,
            '915.984232 Geografi Bitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98423' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lembeh Selatan, Madidir, Ranowulu, Aertembaga, Matuari, Girian, Maesa, Lembeh Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":124,"raw_title":"915.984232 Geografi Bitung"}]'::jsonb,
            124,
            'Begitu juga geografi Lembeh Selatan, Madidir, Ranowulu, Aertembaga, Matuari, Girian, Maesa, Lembeh Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984241',
            'Geografi Manado',
            NULL,
            '915.984241 Geografi Manado',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98424' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bunaken, Tuminiting, Singkil, Wenang, Tikala, Sario, Wanea, Mapanget, Malalayang, Bunaken Kepulauan, Paal"},{"type":"note","text":"Dua"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":125,"raw_title":"915.984241 Geografi Manado"}]'::jsonb,
            125,
            'Begitu juga geografi Bunaken, Tuminiting, Singkil, Wenang, Tikala, Sario, Wanea, Mapanget, Malalayang, Bunaken Kepulauan, Paal
Dua'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984242',
            'Geografi Tomohon',
            NULL,
            '915.984242 Geografi Tomohon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98424' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tomohon Selatan, Tomohon Tengah, Tomohon Utara, Tomohon Barat, Tomohon Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":125,"raw_title":"915.984242 Geografi Tomohon"}]'::jsonb,
            125,
            'Begitu juga geografi Tomohon Selatan, Tomohon Tengah, Tomohon Utara, Tomohon Barat, Tomohon Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984251'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984251',
            'Geografi Minahasa',
            NULL,
            '915.984251 Geografi Minahasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tondano Barat, Tondano Timur, Eris, Kombi, Lembean Timur, Kakas, Tompaso, Remboken, Langowan Timur,"},{"type":"note","text":"Langowan Barat, Sonder, Kawangkoan, Pineleng, Tombulu, Tombariri, Tondano Utara, Langowan Selatan, Tondano Selatan, Langowan"},{"type":"note","text":"Utara, Kakas Barat, Kawangkoan Utara, Kawangkoan Barat, Mandolang, Tombariri Timur, Tompaso Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":125,"raw_title":"915.984251 Geografi Minahasa"}]'::jsonb,
            125,
            'Begitu juga geografi Tondano Barat, Tondano Timur, Eris, Kombi, Lembean Timur, Kakas, Tompaso, Remboken, Langowan Timur,
Langowan Barat, Sonder, Kawangkoan, Pineleng, Tombulu, Tombariri, Tondano Utara, Langowan Selatan, Tondano Selatan, Langowan
Utara, Kakas Barat, Kawangkoan Utara, Kawangkoan Barat, Mandolang, Tombariri Timur, Tompaso Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984252',
            'Geografi Minahasa Selatan',
            NULL,
            '915.984252 Geografi Minahasa Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Modoinding, Tompaso Baru, Ranoyapo, Motoling, Sinonsayang, Tenga, Amurang, Tumpaan, Kumelembuai,"},{"type":"note","text":"Maesaan, Amurang Barat, Amurang Timur, Tatapaan, Motoling Barat, Motoling Timur, Suluun Tareran"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":125,"raw_title":"915.984252 Geografi Minahasa Selatan"}]'::jsonb,
            125,
            'Begitu juga geografi Modoinding, Tompaso Baru, Ranoyapo, Motoling, Sinonsayang, Tenga, Amurang, Tumpaan, Kumelembuai,
Maesaan, Amurang Barat, Amurang Timur, Tatapaan, Motoling Barat, Motoling Timur, Suluun Tareran'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984253'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984253',
            'Geografi Minahasa Tenggara',
            NULL,
            '915.984253 Geografi Minahasa Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Ratahan, Pusomaen, Belang, Ratatotok, Tombatu, Touluaan, Touluaan Selatan, Silian Raya, Tombatu Timur,"},{"type":"note","text":"Tombatu Utara, Pasan, Ratahan Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":125,"raw_title":"915.984253 Geografi Minahasa Tenggara"}]'::jsonb,
            125,
            'Begitu juga geografi Ratahan, Pusomaen, Belang, Ratatotok, Tombatu, Touluaan, Touluaan Selatan, Silian Raya, Tombatu Timur,
Tombatu Utara, Pasan, Ratahan Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984261'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984261',
            'Geografi Bolaang Mongondow',
            NULL,
            '915.984261 Geografi Bolaang Mongondow',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98426' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sang Tombolang, Dumoga Barat, Dumoga Timur, Dumoga Utara, Lolak, Bolaang, Lolayan, Passi Barat, Poigar,"},{"type":"note","text":"Passi Timur, Bolaang Timur, Bilalang, Dumoga, Dumoga Tenggara, Dumoga Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":126,"raw_title":"915.984261 Geografi Bolaang Mongondow"}]'::jsonb,
            126,
            'Begitu juga geografi Sang Tombolang, Dumoga Barat, Dumoga Timur, Dumoga Utara, Lolak, Bolaang, Lolayan, Passi Barat, Poigar,
Passi Timur, Bolaang Timur, Bilalang, Dumoga, Dumoga Tenggara, Dumoga Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984262',
            'Geografi Bolaang Mongondow Utara',
            NULL,
            '915.984262 Geografi Bolaang Mongondow Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98426' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sangkub, Bintauna, Bolangitang Timur, Bolangitang Barat, Kaidipang, Pinogaluman"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":126,"raw_title":"915.984262 Geografi Bolaang Mongondow Utara"}]'::jsonb,
            126,
            'Begitu juga geografi Sangkub, Bintauna, Bolangitang Timur, Bolangitang Barat, Kaidipang, Pinogaluman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984263'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984263',
            'Geografi Bolaang Mongondow Timur',
            NULL,
            '915.984263 Geografi Bolaang Mongondow Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98426' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tutuyan, Kotabunan, Nuangan, Modayag, Modayag Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":126,"raw_title":"915.984263 Geografi Bolaang Mongondow Timur"}]'::jsonb,
            126,
            'Begitu juga geografi Tutuyan, Kotabunan, Nuangan, Modayag, Modayag Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984264'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984264',
            'Geografi Bolaang Mongondow Selatan',
            NULL,
            '915.984264 Geografi Bolaang Mongondow Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98426' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bolaang Uki, Posigadan, Pinolosian, Pinolosian Tengah, Pinolosian Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":126,"raw_title":"915.984264 Geografi Bolaang Mongondow Selatan"}]'::jsonb,
            126,
            'Begitu juga geografi Bolaang Uki, Posigadan, Pinolosian, Pinolosian Tengah, Pinolosian Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984304',
            'Perjalanan Wisata di Gorontalo',
            NULL,
            '915.984304 Perjalanan Wisata di Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9843' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Gorontalo masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":130,"raw_title":"915.984304 Perjalanan Wisata di Gorontalo"}]'::jsonb,
            130,
            'tempat wisata/pariwisata Gorontalo masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984311',
            'Geografi Bone Bolango',
            NULL,
            '915.984311 Geografi Bone Bolango',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98431' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tapa, Kabila, Suwawa, Bonepantai, Bulango Utara, Tilongkabila, Botupingge, Kabila Bone, Bone, Bone Raya,"},{"type":"note","text":"Suwawa Timur, Suwawa Selatan, Suwawa Tengah, Bulango Ulu, Bulango Selatan, Bulango Timur, Bulawa, Pinogu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":129,"raw_title":"915.984311 Geografi Bone Bolango"}]'::jsonb,
            129,
            'Begitu juga geografi Tapa, Kabila, Suwawa, Bonepantai, Bulango Utara, Tilongkabila, Botupingge, Kabila Bone, Bone, Bone Raya,
Suwawa Timur, Suwawa Selatan, Suwawa Tengah, Bulango Ulu, Bulango Selatan, Bulango Timur, Bulawa, Pinogu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984312',
            'Geografi Kota Gorontalo',
            NULL,
            '915.984312 Geografi Kota Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98431' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Barat, Kota Selatan, Kota Utara, Dungingi, Kota Timur, Kota Tengah, Sipatana, Dumbo Raya, Hulonthalangi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":129,"raw_title":"915.984312 Geografi Kota Gorontalo"}]'::jsonb,
            129,
            'Begitu juga geografi Kota Barat, Kota Selatan, Kota Utara, Dungingi, Kota Timur, Kota Tengah, Sipatana, Dumbo Raya, Hulonthalangi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984321',
            'Geografi Kabupaten Gorontalo',
            NULL,
            '915.984321 Geografi Kabupaten Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98432' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Limboto, Telaga, Batudaa, Tibawa, Batudaa Pantai, Boliyohuto, Telaga Biru, Bongomeme, Tolangohula, Mootilango,"},{"type":"note","text":"Pulubala, Limboto Barat, Tilango, Tabongo, Biluhu, Asparaga, Talaga Jaya, Bilato, Dungaliyo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":129,"raw_title":"915.984321 Geografi Kabupaten Gorontalo"}]'::jsonb,
            129,
            'Begitu juga geografi Limboto, Telaga, Batudaa, Tibawa, Batudaa Pantai, Boliyohuto, Telaga Biru, Bongomeme, Tolangohula, Mootilango,
Pulubala, Limboto Barat, Tilango, Tabongo, Biluhu, Asparaga, Talaga Jaya, Bilato, Dungaliyo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984322',
            'Geografi Gorontalo Utara',
            NULL,
            '915.984322 Geografi Gorontalo Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98432' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Atinggola, Kwandang, Anggrek, Sumalata, Tolinggula, Gentuma Raya, Tomolito, Ponelo Kepulauan, Monano, Biau,"},{"type":"note","text":"Sumalata Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":129,"raw_title":"915.984322 Geografi Gorontalo Utara"}]'::jsonb,
            129,
            'Begitu juga geografi Atinggola, Kwandang, Anggrek, Sumalata, Tolinggula, Gentuma Raya, Tomolito, Ponelo Kepulauan, Monano, Biau,
Sumalata Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984331',
            'Geografi Boalemo',
            NULL,
            '915.984331 Geografi Boalemo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Paguyaman, Wonosari, Dulupi, Tilamuta, Mananggu, Botumoita, Paguyaman Pantai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":130,"raw_title":"915.984331 Geografi Boalemo"}]'::jsonb,
            130,
            'Begitu juga geografi Paguyaman, Wonosari, Dulupi, Tilamuta, Mananggu, Botumoita, Paguyaman Pantai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984332',
            'Geografi Pohuwato',
            NULL,
            '915.984332 Geografi Pohuwato',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Popayato, Lemito, Randangan, Marisa, Paguat, Patilanggio, Taluditi, Dengilo, Buntulia, Duhiadaa, Wanggarasi,"},{"type":"note","text":"Popayato Timur, Popayato Barat"},{"type":"note","text":"Perjalanan Wisata di Gorontalo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":130,"raw_title":"915.984332 Geografi Pohuwato"}]'::jsonb,
            130,
            'Begitu juga geografi Popayato, Lemito, Randangan, Marisa, Paguat, Patilanggio, Taluditi, Dengilo, Buntulia, Duhiadaa, Wanggarasi,
Popayato Timur, Popayato Barat
Perjalanan Wisata di Gorontalo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984404',
            'Perjalanan Wisata di Sulawesi Tengah',
            NULL,
            '915.984404 Perjalanan Wisata di Sulawesi Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Sulawesi Tengah masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":134,"raw_title":"915.984404 Perjalanan Wisata di Sulawesi Tengah"}]'::jsonb,
            134,
            'tempat wisata/pariwisata Sulawesi Tengah masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984411',
            'Geografi Buol',
            NULL,
            '915.984411 Geografi Buol',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98441' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Momunu, Lakea, Bokat, Bunobogu, Paleleh, Biau, Tiloan, Bukal, Gadung, Karamat, Paleleh Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":131,"raw_title":"915.984411 Geografi Buol"}]'::jsonb,
            131,
            'Begitu juga geografi Momunu, Lakea, Bokat, Bunobogu, Paleleh, Biau, Tiloan, Bukal, Gadung, Karamat, Paleleh Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984412',
            'Geografi Toli Toli',
            NULL,
            '915.984412 Geografi Toli Toli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98441' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Dampal Selatan, Dampal Utara, Dondo, Basidondo, Ogodeide, Lampasio, Baolan, Galang, Toli Toli Utara, Dako"},{"type":"note","text":"Pemean"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":131,"raw_title":"915.984412 Geografi Toli Toli"}]'::jsonb,
            131,
            'Begitu juga geografi Dampal Selatan, Dampal Utara, Dondo, Basidondo, Ogodeide, Lampasio, Baolan, Galang, Toli Toli Utara, Dako
Pemean'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984421',
            'Geografi Parigi Moutong',
            NULL,
            '915.984421 Geografi Parigi Moutong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98442' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Parigi, Ampibabo, Tinombo, Moutong, Tomini, Sausu, Bolano Lambunu, Kasimbar, Torue, Tinombo Selatan, Parigi"},{"type":"note","text":"Selatan, Mepanga, Toribulu, Taopa, Balinggi, Parigi Barat, Siniu, Palasa, Parigi Utara, Parigi Tengah, Bolano, Ongka Malino"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":132,"raw_title":"915.984421 Geografi Parigi Moutong"}]'::jsonb,
            132,
            'Begitu juga geografi Parigi, Ampibabo, Tinombo, Moutong, Tomini, Sausu, Bolano Lambunu, Kasimbar, Torue, Tinombo Selatan, Parigi
Selatan, Mepanga, Toribulu, Taopa, Balinggi, Parigi Barat, Siniu, Palasa, Parigi Utara, Parigi Tengah, Bolano, Ongka Malino'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984422',
            'Geografi Donggala',
            NULL,
            '915.984422 Geografi Donggala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98442' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Rio Pakava, Dompelas Sojol, Banawa, Labuan, Sindue, Sirenja, Balaesang, Sojol, Banawa Selatan, Tanantovea,"},{"type":"note","text":"Panembani, Sindue Tombusabora, Sindue Tobata, Banawa Tengah, Balaesang Tanjung, Sojol Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":132,"raw_title":"915.984422 Geografi Donggala"}]'::jsonb,
            132,
            'Begitu juga geografi Rio Pakava, Dompelas Sojol, Banawa, Labuan, Sindue, Sirenja, Balaesang, Sojol, Banawa Selatan, Tanantovea,
Panembani, Sindue Tombusabora, Sindue Tobata, Banawa Tengah, Balaesang Tanjung, Sojol Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984431',
            'Geografi Palu',
            NULL,
            '915.984431 Geografi Palu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98443' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Palu Timur, Palu Barat, Palu Selatan, Palu Utara, Ulujadi, Tatanga, Tawaeli, Mantikulore"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":132,"raw_title":"915.984431 Geografi Palu"}]'::jsonb,
            132,
            'Begitu juga geografi Palu Timur, Palu Barat, Palu Selatan, Palu Utara, Ulujadi, Tatanga, Tawaeli, Mantikulore'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984432',
            'Geografi Sigi',
            NULL,
            '915.984432 Geografi Sigi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98443' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sigi Biromaru, Palolo, Nokilalaki, Lindu, Kulawi, Kulawi Selatan, Pipikoro, Gumbasa, Dolo Selatan, Tanambulava,"},{"type":"note","text":"Dolo Barat, Dolo, Kinovaro, Marawola, Marawola Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":132,"raw_title":"915.984432 Geografi Sigi"}]'::jsonb,
            132,
            'Begitu juga geografi Sigi Biromaru, Palolo, Nokilalaki, Lindu, Kulawi, Kulawi Selatan, Pipikoro, Gumbasa, Dolo Selatan, Tanambulava,
Dolo Barat, Dolo, Kinovaro, Marawola, Marawola Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984441',
            'Geografi Poso',
            NULL,
            '915.984441 Geografi Poso',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98444' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Poso Kota, Poso Pesisir, Lage, Pamona Puselemba, Pamona Timur, Pamona Selatan, Lore Utara, Lore Tengah,"},{"type":"note","text":"Lore Selatan, Poso Pesisir Utara, Poso Pesisir Selatan, Pamona Barat, Poso Kota Selatan, Poso Kota Utara, Lore Barat, Lore Timur,"},{"type":"note","text":"Lore Piore, Pamona Tenggara, Pamona Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":132,"raw_title":"915.984441 Geografi Poso"}]'::jsonb,
            132,
            'Begitu juga geografi Poso Kota, Poso Pesisir, Lage, Pamona Puselemba, Pamona Timur, Pamona Selatan, Lore Utara, Lore Tengah,
Lore Selatan, Poso Pesisir Utara, Poso Pesisir Selatan, Pamona Barat, Poso Kota Selatan, Poso Kota Utara, Lore Barat, Lore Timur,
Lore Piore, Pamona Tenggara, Pamona Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984442',
            'Geografi Morowali',
            NULL,
            '915.984442 Geografi Morowali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98444' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bungku Tengah, Bungku Selatan, Menui Kepulauan, Bungku Barat, Bumi Raya, Bahodopi, Wita Ponda, Bungku"},{"type":"note","text":"Pesisir, Bungku Timur, Petasia Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":133,"raw_title":"915.984442 Geografi Morowali"}]'::jsonb,
            133,
            'Begitu juga geografi Bungku Tengah, Bungku Selatan, Menui Kepulauan, Bungku Barat, Bumi Raya, Bahodopi, Wita Ponda, Bungku
Pesisir, Bungku Timur, Petasia Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984443',
            'Geografi Morowali Utara',
            NULL,
            '915.984443 Geografi Morowali Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98444' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Petasia, Petasia Timur, Lembo Raya, Lembo, Mori Atas, Mori Utara, Soyo Jaya, Bungku Utara, Mamosalato"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":133,"raw_title":"915.984443 Geografi Morowali Utara"}]'::jsonb,
            133,
            'Begitu juga geografi Petasia, Petasia Timur, Lembo Raya, Lembo, Mori Atas, Mori Utara, Soyo Jaya, Bungku Utara, Mamosalato'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984451'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984451',
            'Geografi Banggai',
            NULL,
            '915.984451 Geografi Banggai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Batui, Bunta, Kintom, Luwuk, Lamala, Balantak, Pagimana, Bualemo, Toili, Masama, Luwuk Timur, Toili Barat,"},{"type":"note","text":"Nuhon, Moilong, Batui Selatan, Lobu, Simpang Raya, Balantak Selatan, Balantak Utara, Luwuk Selatan, Luwuk Utara, Mantoh, Nambo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":133,"raw_title":"915.984451 Geografi Banggai"}]'::jsonb,
            133,
            'Begitu juga geografi Batui, Bunta, Kintom, Luwuk, Lamala, Balantak, Pagimana, Bualemo, Toili, Masama, Luwuk Timur, Toili Barat,
Nuhon, Moilong, Batui Selatan, Lobu, Simpang Raya, Balantak Selatan, Balantak Utara, Luwuk Selatan, Luwuk Utara, Mantoh, Nambo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984452',
            'Geografi Banggai Kepulauan',
            NULL,
            '915.984452 Geografi Banggai Kepulauan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Totikum, Tinangkung, Liang, Bulagi, Buko, Bulagi Selatan, Tinangkung Selatan, Totikum Selatan, Peling Tengah,"},{"type":"note","text":"Bulagi Utara, Buko Selatan, Tinangkung Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":133,"raw_title":"915.984452 Geografi Banggai Kepulauan"}]'::jsonb,
            133,
            'Begitu juga geografi Totikum, Tinangkung, Liang, Bulagi, Buko, Bulagi Selatan, Tinangkung Selatan, Totikum Selatan, Peling Tengah,
Bulagi Utara, Buko Selatan, Tinangkung Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984453'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984453',
            'Geografi Banggai Laut',
            NULL,
            '915.984453 Geografi Banggai Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Banggai, Banggai Utara, Bokan Kepulauan, Bangkurung, labobo, Banggai Selatan, Banggai Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":133,"raw_title":"915.984453 Geografi Banggai Laut"}]'::jsonb,
            133,
            'Begitu juga geografi Banggai, Banggai Utara, Bokan Kepulauan, Bangkurung, labobo, Banggai Selatan, Banggai Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984454'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984454',
            'Geografi Tojo Una-Una',
            NULL,
            '915.984454 Geografi Tojo Una-Una',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Una Una, Togean, Walea Kepulauan, Ampana Tete, Ampana Kota, Ulubongka, Tojo Barat, Tojo, Walea Besar"},{"type":"note","text":"Perjalanan Wisata di Sulawesi Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":133,"raw_title":"915.984454 Geografi Tojo Una-Una"}]'::jsonb,
            133,
            'Begitu juga geografi Una Una, Togean, Walea Kepulauan, Ampana Tete, Ampana Kota, Ulubongka, Tojo Barat, Tojo, Walea Besar
Perjalanan Wisata di Sulawesi Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984604',
            'Perjalanan Wisata di Sulawesi Barat',
            NULL,
            '915.984604 Perjalanan Wisata di Sulawesi Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9846' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Sulawesi Barat masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":137,"raw_title":"915.984604 Perjalanan Wisata di Sulawesi Barat"}]'::jsonb,
            137,
            'tempat wisata/pariwisata Sulawesi Barat masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984611'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984611',
            'Geografi Mamuju Utara',
            NULL,
            '915.984611 Geografi Mamuju Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98461' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bambalamotu, Pasangkayu, Baras, Sarudu, Dapurang, Duripoku, Bulu Taba, Tikke Raya, Pedongga, Bambaira,"},{"type":"note","text":"Sarjo, Lariang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":136,"raw_title":"915.984611 Geografi Mamuju Utara"}]'::jsonb,
            136,
            'Begitu juga geografi Bambalamotu, Pasangkayu, Baras, Sarudu, Dapurang, Duripoku, Bulu Taba, Tikke Raya, Pedongga, Bambaira,
Sarjo, Lariang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984612'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984612',
            'Geografi Mamuju',
            NULL,
            '915.984612 Geografi Mamuju',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98461' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mamuju, Tapalang, Kalukku, Kalumpang, Papalang, Sampaga, Tommo, Simboro dan Kepulauan, Tapalang Barat,"},{"type":"note","text":"Bonehau, Kep. Bala Balakang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":136,"raw_title":"915.984612 Geografi Mamuju"}]'::jsonb,
            136,
            'Begitu juga geografi Mamuju, Tapalang, Kalukku, Kalumpang, Papalang, Sampaga, Tommo, Simboro dan Kepulauan, Tapalang Barat,
Bonehau, Kep. Bala Balakang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984621',
            'Geografi Mamasa',
            NULL,
            '915.984621 Geografi Mamasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98462' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mambi, Aralle, Mamasa, Pana, Tabulahan, Sumarorong, Messawa, Sesenapadang, Tanduk Kalua, Tabang,"},{"type":"note","text":"Bambang, Balla, Nosu, Tawalian, Rantebulahan Timur, Buntumalangka, Mehalaan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":137,"raw_title":"915.984621 Geografi Mamasa"}]'::jsonb,
            137,
            'Begitu juga geografi Mambi, Aralle, Mamasa, Pana, Tabulahan, Sumarorong, Messawa, Sesenapadang, Tanduk Kalua, Tabang,
Bambang, Balla, Nosu, Tawalian, Rantebulahan Timur, Buntumalangka, Mehalaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984622',
            'Geografi Mamuju Tengah',
            NULL,
            '915.984622 Geografi Mamuju Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98462' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tobadak, Pangale, Budong Budong, Topoyo, Karossa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":137,"raw_title":"915.984622 Geografi Mamuju Tengah"}]'::jsonb,
            137,
            'Begitu juga geografi Tobadak, Pangale, Budong Budong, Topoyo, Karossa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984631'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984631',
            'Geografi Majene',
            NULL,
            '915.984631 Geografi Majene',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98463' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Banggae, Pamboang, Sendana, Malunda, Ulumunda, Tammerodo Sendana, Tubo Sendana, Banggae Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":137,"raw_title":"915.984631 Geografi Majene"}]'::jsonb,
            137,
            'Begitu juga geografi Banggae, Pamboang, Sendana, Malunda, Ulumunda, Tammerodo Sendana, Tubo Sendana, Banggae Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984632',
            'Geografi Polewali Mandar',
            NULL,
            '915.984632 Geografi Polewali Mandar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98463' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tinambung, Campalagian, Wonomulyo, Polewali, Tutar, Binuang, Tapango, Mapilli, Matangnga, Luyo, Limboro,"},{"type":"note","text":"Balanipa, Anreapi, Matakali, Allu, Bulo"},{"type":"note","text":"Perjalanan Wisata di Sulawesi Barat"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tinambung, Campalagian, Wonomulyo, Polewali, Tutar, Binuang, Tapango, Mapilli, Matangnga,"},{"type":"note","text":"Luyo, Limboro, Balanipa, Anreapi, Matakali, Allu, Bulo"},{"type":"note","text":"Geografi Sulawesi Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":137,"raw_title":"915.984632 Geografi Polewali Mandar"},{"file":"Kelas 915.98.pdf","page":138,"raw_title":"915.984632 Geografi Polewali Mandar"}]'::jsonb,
            137,
            'Begitu juga geografi Tinambung, Campalagian, Wonomulyo, Polewali, Tutar, Binuang, Tapango, Mapilli, Matangnga, Luyo, Limboro,
Balanipa, Anreapi, Matakali, Allu, Bulo
Perjalanan Wisata di Sulawesi Barat
Begitu juga tempat wisata/pariwisata Tinambung, Campalagian, Wonomulyo, Polewali, Tutar, Binuang, Tapango, Mapilli, Matangnga,
Luyo, Limboro, Balanipa, Anreapi, Matakali, Allu, Bulo
Geografi Sulawesi Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984704',
            'Perjalanan Wisata di Sulawesi Selatan',
            NULL,
            '915.984704 Perjalanan Wisata di Sulawesi Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Sulawesi Selatan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":143,"raw_title":"915.984704 Perjalanan Wisata di Sulawesi Selatan"}]'::jsonb,
            143,
            'tempat wisata/pariwisata Sulawesi Selatan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984711'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984711',
            'Geografi Luwu Utara',
            NULL,
            '915.984711 Geografi Luwu Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98471' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Malangke, Bone Bone, Masamba, Sabbang, Limbong, Sukamaju, Seko, Malangke Barat, Rampi, Mappedeceng,"},{"type":"note","text":"Baebunta, Tana Lili"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":139,"raw_title":"915.984711 Geografi Luwu Utara"}]'::jsonb,
            139,
            'Begitu juga geografi Malangke, Bone Bone, Masamba, Sabbang, Limbong, Sukamaju, Seko, Malangke Barat, Rampi, Mappedeceng,
Baebunta, Tana Lili'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984712'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984712',
            'Geografi Luwu Timur',
            NULL,
            '915.984712 Geografi Luwu Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98471' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mangkutana, Nuha, Towuti, Malili, Angkona, Wotu, Burau, Tomoni, Tomoni Timur, Kalaena, Wasuponda"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":139,"raw_title":"915.984712 Geografi Luwu Timur"}]'::jsonb,
            139,
            'Begitu juga geografi Mangkutana, Nuha, Towuti, Malili, Angkona, Wotu, Burau, Tomoni, Tomoni Timur, Kalaena, Wasuponda'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984721'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984721',
            'Geografi Luwu',
            NULL,
            '915.984721 Geografi Luwu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98472' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Basse Sangtempe, Larompong, Suli, Bajo, Bua Ponrang, Walenrang, Belopa, Bua, Lamasi, Larompong Selatan,"},{"type":"note","text":"Ponrang, Latimojong, Kamanre, Belopa Utara, Walenrang Barat, Walenrang Utara, Walenrang Timur, Lamasi Timur, Suli Barat, Bajo"},{"type":"note","text":"Barat, Ponrang Selatan, Basse Sangtempe Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":139,"raw_title":"915.984721 Geografi Luwu"}]'::jsonb,
            139,
            'Begitu juga geografi Basse Sangtempe, Larompong, Suli, Bajo, Bua Ponrang, Walenrang, Belopa, Bua, Lamasi, Larompong Selatan,
Ponrang, Latimojong, Kamanre, Belopa Utara, Walenrang Barat, Walenrang Utara, Walenrang Timur, Lamasi Timur, Suli Barat, Bajo
Barat, Ponrang Selatan, Basse Sangtempe Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984722'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984722',
            'Geografi Palopo',
            NULL,
            '915.984722 Geografi Palopo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98472' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Wara, Wara Utara, Wara Selatan, Telluwanua, Wara Timur, Wara Barat, Sendana, Mungkajang, Bara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":139,"raw_title":"915.984722 Geografi Palopo"}]'::jsonb,
            139,
            'Begitu juga geografi Wara, Wara Utara, Wara Selatan, Telluwanua, Wara Timur, Wara Barat, Sendana, Mungkajang, Bara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984731'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984731',
            'Geografi Tana Toraja',
            NULL,
            '915.984731 Geografi Tana Toraja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98473' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Saluputi, Bittuang, Bonggakaradeng, Makale, Simbuang, Rantetayo, Mengkendek, Sangalla, Gandangbatu"},{"type":"note","text":"Sillanan, Rembon, Makale Utara, Mappak, Makale Selatan, Masanda, Sanalla Selatan, Sangalla Utara, Malimbong Balepe, Rano, Kurra"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":139,"raw_title":"915.984731 Geografi Tana Toraja"}]'::jsonb,
            139,
            'Begitu juga geografi Saluputi, Bittuang, Bonggakaradeng, Makale, Simbuang, Rantetayo, Mengkendek, Sangalla, Gandangbatu
Sillanan, Rembon, Makale Utara, Mappak, Makale Selatan, Masanda, Sanalla Selatan, Sangalla Utara, Malimbong Balepe, Rano, Kurra'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984732'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984732',
            'Geografi Toraja Utara',
            NULL,
            '915.984732 Geografi Toraja Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98473' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Rantepao, Sasean, Nanggala, Rindingallo, Buntao, Sa''dan, Sanggalangi, Sopai, Tikala, Balusu, Tallunglipu, Dende''"},{"type":"note","text":"Piongan Napo, Buntu Pepasan, Baruppu, Kesu, Tondon, Bangkelekila, Rantebua, Sasean Suloara, Kapala Pitu, Awan Rante Karua"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":139,"raw_title":"915.984732 Geografi Toraja Utara"}]'::jsonb,
            139,
            'Begitu juga geografi Rantepao, Sasean, Nanggala, Rindingallo, Buntao, Sa''dan, Sanggalangi, Sopai, Tikala, Balusu, Tallunglipu, Dende''
Piongan Napo, Buntu Pepasan, Baruppu, Kesu, Tondon, Bangkelekila, Rantebua, Sasean Suloara, Kapala Pitu, Awan Rante Karua'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984741'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984741',
            'Geografi Enrekang',
            NULL,
            '915.984741 Geografi Enrekang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98474' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Maiwa, Enrekang, Baraka, Anggeraja, Alla, Bungin, Cendana, Curio, Malua, Buntu Batu, Masalle, Baroko"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":140,"raw_title":"915.984741 Geografi Enrekang"}]'::jsonb,
            140,
            'Begitu juga geografi Maiwa, Enrekang, Baraka, Anggeraja, Alla, Bungin, Cendana, Curio, Malua, Buntu Batu, Masalle, Baroko'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984742'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984742',
            'Geografi Pinrang',
            NULL,
            '915.984742 Geografi Pinrang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98474' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Matirro Sompe, Suppa, Mattiro Bulu, Watang Sawito, Patampanua, Duampanua, Lembang, Cempa, Tiroang,"},{"type":"note","text":"Lansirang, Paleteang, Batu Lappa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":140,"raw_title":"915.984742 Geografi Pinrang"}]'::jsonb,
            140,
            'Begitu juga geografi Matirro Sompe, Suppa, Mattiro Bulu, Watang Sawito, Patampanua, Duampanua, Lembang, Cempa, Tiroang,
Lansirang, Paleteang, Batu Lappa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984743'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984743',
            'Geografi Sidenreng Rappang',
            NULL,
            '915.984743 Geografi Sidenreng Rappang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98474' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Panca Lautan, Tellu Limpoe, Watang Pulu, Baranti, Panca Rijang, Kulo, Maritengngae, WT. Sidenreng, Dua Pitue,"},{"type":"note","text":"Pitu Riawa, Pitu Raise"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":140,"raw_title":"915.984743 Geografi Sidenreng Rappang"}]'::jsonb,
            140,
            'Begitu juga geografi Panca Lautan, Tellu Limpoe, Watang Pulu, Baranti, Panca Rijang, Kulo, Maritengngae, WT. Sidenreng, Dua Pitue,
Pitu Riawa, Pitu Raise'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984751'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984751',
            'Geografi Barru',
            NULL,
            '915.984751 Geografi Barru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tanete Riaja, Tanete Rilau, Barru, Soppeng Riaja, Mallusetasi, Pujananting, Balusu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":140,"raw_title":"915.984751 Geografi Barru"}]'::jsonb,
            140,
            'Begitu juga geografi Tanete Riaja, Tanete Rilau, Barru, Soppeng Riaja, Mallusetasi, Pujananting, Balusu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984752'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984752',
            'Geografi Pare Pare',
            NULL,
            '915.984752 Geografi Pare Pare',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bacukiki, Ujung, Soreang, Bacukiki Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":140,"raw_title":"915.984752 Geografi Pare Pare"}]'::jsonb,
            140,
            'Begitu juga geografi Bacukiki, Ujung, Soreang, Bacukiki Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984753'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984753',
            'Geografi Soppeng',
            NULL,
            '915.984753 Geografi Soppeng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Marioriwawo, Liliraja, Lilirilau, Lalabata, Marioriawa, Donri Donri, Ganra, Citta"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":140,"raw_title":"915.984753 Geografi Soppeng"}]'::jsonb,
            140,
            'Begitu juga geografi Marioriwawo, Liliraja, Lilirilau, Lalabata, Marioriawa, Donri Donri, Ganra, Citta'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984754'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984754',
            'Geografi Pangkajene Kepulauan',
            NULL,
            '915.984754 Geografi Pangkajene Kepulauan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Liukang Tangaya, Liukang Kalmas, Liukang Tupabbiring, Pangkajene, Balocci, Bungoro, Labakkang, Marang,"},{"type":"note","text":"Segeri, Minasa Tene, Mandalle, Tondong Tallasa, Liukang Tupabbiring Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":140,"raw_title":"915.984754 Geografi Pangkajene Kepulauan"}]'::jsonb,
            140,
            'Begitu juga geografi Liukang Tangaya, Liukang Kalmas, Liukang Tupabbiring, Pangkajene, Balocci, Bungoro, Labakkang, Marang,
Segeri, Minasa Tene, Mandalle, Tondong Tallasa, Liukang Tupabbiring Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984761'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984761',
            'Geografi Wajo',
            NULL,
            '915.984761 Geografi Wajo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98476' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sabangparu, Pammana, Takkalalla, Sajoanging, Majauleng, Tempe, Belawa, Tanasitolo, Maniangpajo, Pitumpanua,"},{"type":"note","text":"Bola, Penrang, Gilireng, Keera"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":141,"raw_title":"915.984761 Geografi Wajo"}]'::jsonb,
            141,
            'Begitu juga geografi Sabangparu, Pammana, Takkalalla, Sajoanging, Majauleng, Tempe, Belawa, Tanasitolo, Maniangpajo, Pitumpanua,
Bola, Penrang, Gilireng, Keera'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984762'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984762',
            'Geografi Bone',
            NULL,
            '915.984762 Geografi Bone',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98476' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bontocani, Kahu, Kajuara, Salomekko, Tonra, Libureng, Mare, Sibulue, Barebbo, Cina, Ponre, Lappariaja, Lamuru,"},{"type":"note","text":"Ulaweng, Palakka, Awangpone, Tellu Siattinge, Ajangale, Dua Boccoe, Cenrana, Tanete Riattang, Tanete Riattang Barat, Tanete"},{"type":"note","text":"Riattang Timur, Amali, Tellulimpoe, Bengo, Patimpeng"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":141,"raw_title":"915.984762 Geografi Bone"}]'::jsonb,
            141,
            'Begitu juga geografi Bontocani, Kahu, Kajuara, Salomekko, Tonra, Libureng, Mare, Sibulue, Barebbo, Cina, Ponre, Lappariaja, Lamuru,
Ulaweng, Palakka, Awangpone, Tellu Siattinge, Ajangale, Dua Boccoe, Cenrana, Tanete Riattang, Tanete Riattang Barat, Tanete
Riattang Timur, Amali, Tellulimpoe, Bengo, Patimpeng'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984771'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984771',
            'Geografi Makassar',
            NULL,
            '915.984771 Geografi Makassar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98477' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mariso, Mamajang, Makasar, Ujung Pandang, Wajo, Bontoala, Tallo, Ujun Tanah, Panakukkang, Tamalate,"},{"type":"note","text":"Biringkanaya, Manggala, Rappocini, Tamalanrea"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":141,"raw_title":"915.984771 Geografi Makassar"}]'::jsonb,
            141,
            'Begitu juga geografi Mariso, Mamajang, Makasar, Ujung Pandang, Wajo, Bontoala, Tallo, Ujun Tanah, Panakukkang, Tamalate,
Biringkanaya, Manggala, Rappocini, Tamalanrea'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984772'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984772',
            'Geografi Maros',
            NULL,
            '915.984772 Geografi Maros',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98477' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mandai, Camba, Bantimurung, Maros Baru, Bontoa, Mallawa, Tanralili, Marusu, Simbang, Cenrana, Tompobulu,"},{"type":"note","text":"Lau, Moncong Loe, Turikale"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":141,"raw_title":"915.984772 Geografi Maros"}]'::jsonb,
            141,
            'Begitu juga geografi Mandai, Camba, Bantimurung, Maros Baru, Bontoa, Mallawa, Tanralili, Marusu, Simbang, Cenrana, Tompobulu,
Lau, Moncong Loe, Turikale'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984773'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984773',
            'Geografi Gowa',
            NULL,
            '915.984773 Geografi Gowa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98477' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bontonompo, Bajeng, Tompobullu, Tinggimoncong, Parangloe, Bontomarannu, Palangga, Somba Upu, Bungaya,"},{"type":"note","text":"Tombolopao, Biringbulu, Barombong, Pattalasang, Manuju, Bontolempangang, Bontonompo Selatan, Parigi, Bajeng Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":141,"raw_title":"915.984773 Geografi Gowa"}]'::jsonb,
            141,
            'Begitu juga geografi Bontonompo, Bajeng, Tompobullu, Tinggimoncong, Parangloe, Bontomarannu, Palangga, Somba Upu, Bungaya,
Tombolopao, Biringbulu, Barombong, Pattalasang, Manuju, Bontolempangang, Bontonompo Selatan, Parigi, Bajeng Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984781'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984781',
            'Geografi Takalar',
            NULL,
            '915.984781 Geografi Takalar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98478' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mappakasunggu, Mangarabombang, Polombangkeng Selatan, Polombangkeng Utara, Galesong Selatan,"},{"type":"note","text":"Galesong Utara, Pattallassang, Sanrobone, Galesong"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":142,"raw_title":"915.984781 Geografi Takalar"}]'::jsonb,
            142,
            'Begitu juga geografi Mappakasunggu, Mangarabombang, Polombangkeng Selatan, Polombangkeng Utara, Galesong Selatan,
Galesong Utara, Pattallassang, Sanrobone, Galesong'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984782'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984782',
            'Geografi Jeneponto',
            NULL,
            '915.984782 Geografi Jeneponto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98478' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bangkala, Tamalatea, Binamu, Batang, Kelara, Bangkala Barat, Bontoramba, Turatea, Arungkeke, Rumbia,"},{"type":"note","text":"Tarowang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":142,"raw_title":"915.984782 Geografi Jeneponto"}]'::jsonb,
            142,
            'Begitu juga geografi Bangkala, Tamalatea, Binamu, Batang, Kelara, Bangkala Barat, Bontoramba, Turatea, Arungkeke, Rumbia,
Tarowang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984783'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984783',
            'Geografi Bantaeng',
            NULL,
            '915.984783 Geografi Bantaeng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98478' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bantaeng, Eremerasa, Tompo Bulu, Pajukukang, Uluere, Gantarang Keke, Sinoa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":142,"raw_title":"915.984783 Geografi Bantaeng"}]'::jsonb,
            142,
            'Begitu juga geografi Bantaeng, Eremerasa, Tompo Bulu, Pajukukang, Uluere, Gantarang Keke, Sinoa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984791'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984791',
            'Geografi Sinjai',
            NULL,
            '915.984791 Geografi Sinjai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98479' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sinjai Barat, Sinjai Selatan, Sinjai Timur, Sinjai Tengah, Sinjai Utara, Bulupoddo, Sinjai Borong, Tellu Limpoe, Pulau"},{"type":"note","text":"Sembilan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":142,"raw_title":"915.984791 Geografi Sinjai"}]'::jsonb,
            142,
            'Begitu juga geografi Sinjai Barat, Sinjai Selatan, Sinjai Timur, Sinjai Tengah, Sinjai Utara, Bulupoddo, Sinjai Borong, Tellu Limpoe, Pulau
Sembilan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984792'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984792',
            'Geografi Bulukumba',
            NULL,
            '915.984792 Geografi Bulukumba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98479' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Gantorang, Ujung Bulu, Bonto Bahari, Bonto Tiro, Herlang, Kajang, Bulukumpa, Kindang, Ujungloe, Rilauale"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":142,"raw_title":"915.984792 Geografi Bulukumba"}]'::jsonb,
            142,
            'Begitu juga geografi Gantorang, Ujung Bulu, Bonto Bahari, Bonto Tiro, Herlang, Kajang, Bulukumpa, Kindang, Ujungloe, Rilauale'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984793'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984793',
            'Geografi Kepulauan Selayar',
            NULL,
            '915.984793 Geografi Kepulauan Selayar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98479' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Benteng, Bontoharu, Bontomatene, Bontomanai, Bontosikuyu, Pasimasunggu, Pasimarannu, Taka Bonerate,"},{"type":"note","text":"Pasilambena, Pasimasunggu Timur, Buki"},{"type":"note","text":"Perjalanan Wisata di Sulawesi Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":142,"raw_title":"915.984793 Geografi Kepulauan Selayar"}]'::jsonb,
            142,
            'Begitu juga geografi Benteng, Bontoharu, Bontomatene, Bontomanai, Bontosikuyu, Pasimasunggu, Pasimarannu, Taka Bonerate,
Pasilambena, Pasimasunggu Timur, Buki
Perjalanan Wisata di Sulawesi Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984804',
            'Perjalanan Wisata di Sulawesi Tenggara',
            NULL,
            '915.984804 Perjalanan Wisata di Sulawesi Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Sulawesi Tenggara masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":150,"raw_title":"915.984804 Perjalanan Wisata di Sulawesi Tenggara"}]'::jsonb,
            150,
            'tempat wisata/pariwisata Sulawesi Tenggara masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984811',
            'Geografi Kolaka Utara',
            NULL,
            '915.984811 Geografi Kolaka Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98481' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lasusua, Pakue, Batu Putih, Rante Angin, Kodeoha, Ngapa, Wawo, Lambai, Watunohu, Pakue Tengah, Pakue"},{"type":"note","text":"Utara, Porehu, Tolala, Tiwu, Katoi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":147,"raw_title":"915.984811 Geografi Kolaka Utara"}]'::jsonb,
            147,
            'Begitu juga geografi Lasusua, Pakue, Batu Putih, Rante Angin, Kodeoha, Ngapa, Wawo, Lambai, Watunohu, Pakue Tengah, Pakue
Utara, Porehu, Tolala, Tiwu, Katoi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984812',
            'Geografi Konawe Utara',
            NULL,
            '915.984812 Geografi Konawe Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98481' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Asera, Wiwirano, Langgikima, Molawe, Lasolo, Lembo, Sawa, Oheo, Andowia, Motui"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":147,"raw_title":"915.984812 Geografi Konawe Utara"}]'::jsonb,
            147,
            'Begitu juga geografi Asera, Wiwirano, Langgikima, Molawe, Lasolo, Lembo, Sawa, Oheo, Andowia, Motui'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984821',
            'Geografi Kolaka',
            NULL,
            '915.984821 Geografi Kolaka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98482' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Wundulako, Kolaka, Pomalaa, Watubangga, Wolo, Baula, Latambaga, Tanggetada, Samaturu, Toari, Polinggona"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":147,"raw_title":"915.984821 Geografi Kolaka"}]'::jsonb,
            147,
            'Begitu juga geografi Wundulako, Kolaka, Pomalaa, Watubangga, Wolo, Baula, Latambaga, Tanggetada, Samaturu, Toari, Polinggona'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984822',
            'Geografi Kolaka Timur',
            NULL,
            '915.984822 Geografi Kolaka Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98482' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tirawuta, Loea, Ladongi, Poli Polia, Lambandia, Lalolae, Mowewe, Uluiwoi, Tinondo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":148,"raw_title":"915.984822 Geografi Kolaka Timur"}]'::jsonb,
            148,
            'Begitu juga geografi Tirawuta, Loea, Ladongi, Poli Polia, Lambandia, Lalolae, Mowewe, Uluiwoi, Tinondo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984823',
            'Geografi Konawe',
            NULL,
            '915.984823 Geografi Konawe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98482' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lambuya, Unaaha, Wawotobi, Pondidaha, Sampara, Abuki, Soropia, Tongauna, Latoma, Puriala, Uepai,"},{"type":"note","text":"Wonggeduku, Besulutu, Bondoala, Routa, Anggaberi, Meluhu, Amonggedo, Asinua, Konawe, Kapoiala, Lalonggasumeeto, Onembute"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":148,"raw_title":"915.984823 Geografi Konawe"}]'::jsonb,
            148,
            'Begitu juga geografi Lambuya, Unaaha, Wawotobi, Pondidaha, Sampara, Abuki, Soropia, Tongauna, Latoma, Puriala, Uepai,
Wonggeduku, Besulutu, Bondoala, Routa, Anggaberi, Meluhu, Amonggedo, Asinua, Konawe, Kapoiala, Lalonggasumeeto, Onembute'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984831',
            'Geografi Kendari',
            NULL,
            '915.984831 Geografi Kendari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mandonga, Kendari, Baruga, Poasia, Kendari Barat, Abeli, Wua-Wua, Kadia, Puuwatu, Kambu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":148,"raw_title":"915.984831 Geografi Kendari"}]'::jsonb,
            148,
            'Begitu juga geografi Mandonga, Kendari, Baruga, Poasia, Kendari Barat, Abeli, Wua-Wua, Kadia, Puuwatu, Kambu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984832',
            'Geografi Konawe Selatan',
            NULL,
            '915.984832 Geografi Konawe Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tinanggea, Angata, Andoolo, Palangga, Landono, Lainea, Konda, Ranomeeto, Kolono, Moramo, Laonti, Lalembuu,"},{"type":"note","text":"Benua, Palangga Selatan, Mowila, Moramo Utara, Buke, Wolasi, Laeya, Baito, Basala, Ranomeeta Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":148,"raw_title":"915.984832 Geografi Konawe Selatan"}]'::jsonb,
            148,
            'Begitu juga geografi Tinanggea, Angata, Andoolo, Palangga, Landono, Lainea, Konda, Ranomeeto, Kolono, Moramo, Laonti, Lalembuu,
Benua, Palangga Selatan, Mowila, Moramo Utara, Buke, Wolasi, Laeya, Baito, Basala, Ranomeeta Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984833',
            'Geografi Bombana',
            NULL,
            '915.984833 Geografi Bombana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Poleang, Poleang Timur, Rarowatu, Rumbia, Kabaena, Kabaena Timur, Poleang Barat, Mata Oleo, Rarowatu"},{"type":"note","text":"Utara, Poleang Utara, Poleang Selatan, Poleang Tenggara, Kabaena Selatan, Kabaena Barat, Kabaena Utara, Kabaena Tengah, Kep."},{"type":"note","text":"Masaloka Raya, Rumbia Tengah, Poleang Tengah, Tontonunu, Lantari Jaya, Mata Usu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":148,"raw_title":"915.984833 Geografi Bombana"}]'::jsonb,
            148,
            'Begitu juga geografi Poleang, Poleang Timur, Rarowatu, Rumbia, Kabaena, Kabaena Timur, Poleang Barat, Mata Oleo, Rarowatu
Utara, Poleang Utara, Poleang Selatan, Poleang Tenggara, Kabaena Selatan, Kabaena Barat, Kabaena Utara, Kabaena Tengah, Kep.
Masaloka Raya, Rumbia Tengah, Poleang Tengah, Tontonunu, Lantari Jaya, Mata Usu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984834',
            'Geografi Konawe Kepulauan',
            NULL,
            '915.984834 Geografi Konawe Kepulauan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Wawonii Barat, Wawonii Utara, Wawonii Timur Laut, Wawonii Timur, Wawonii Tenggara, Wawonii Selatan, Wawonii"},{"type":"note","text":"Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":148,"raw_title":"915.984834 Geografi Konawe Kepulauan"}]'::jsonb,
            148,
            'Begitu juga geografi Wawonii Barat, Wawonii Utara, Wawonii Timur Laut, Wawonii Timur, Wawonii Tenggara, Wawonii Selatan, Wawonii
Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984841',
            'Geografi Muna',
            NULL,
            '915.984841 Geografi Muna',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98484' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Maginti, Tiworo Tengah, Tiworo Kepulauan, Sewergadi, Kusambi, Napabalano, Maligano, Wakorumba Selatan,"},{"type":"note","text":"Lasalepa, Batalaiwaru, Katobu, Duruka, Lohia, Watopute, Kontunaga, Barangka, Lawa, Kabangka, Kabawo, Parigi, Bone, Tongkuno,"},{"type":"note","text":"Pasir Putih, Kontu Kowuna, Marobo, Tongkuno Selatan, Pasi Kolaga, Batukara, Wa Daga, Napano Kusambi, Towea, Tiworo Selatan,"},{"type":"note","text":"Tiworo Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":149,"raw_title":"915.984841 Geografi Muna"}]'::jsonb,
            149,
            'Begitu juga geografi Maginti, Tiworo Tengah, Tiworo Kepulauan, Sewergadi, Kusambi, Napabalano, Maligano, Wakorumba Selatan,
Lasalepa, Batalaiwaru, Katobu, Duruka, Lohia, Watopute, Kontunaga, Barangka, Lawa, Kabangka, Kabawo, Parigi, Bone, Tongkuno,
Pasir Putih, Kontu Kowuna, Marobo, Tongkuno Selatan, Pasi Kolaga, Batukara, Wa Daga, Napano Kusambi, Towea, Tiworo Selatan,
Tiworo Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984842',
            'Geografi Buton Utara',
            NULL,
            '915.984842 Geografi Buton Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98484' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kulisusu, Kambowa, Bonegunu, Kulisusu Barat, Kulisusu Utara, Wakorumba Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":149,"raw_title":"915.984842 Geografi Buton Utara"}]'::jsonb,
            149,
            'Begitu juga geografi Kulisusu, Kambowa, Bonegunu, Kulisusu Barat, Kulisusu Utara, Wakorumba Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984851'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984851',
            'Geografi Buton',
            NULL,
            '915.984851 Geografi Buton',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98485' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mawasangka, Mawasanga Timur, Lakudo, Gu, Batauga, Sampolawa, Pasarwajo, Telaga Raya, Kadatua, Siompu,"},{"type":"note","text":"Batu Atas, Kapontori, Lasalimu, Lasalimu Selatan, Mawasangka Tengah, Sangia Wambulu, Siotapina, Wolowa, Wabula, Lapandewa,"},{"type":"note","text":"Siompu Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":149,"raw_title":"915.984851 Geografi Buton"}]'::jsonb,
            149,
            'Begitu juga geografi Mawasangka, Mawasanga Timur, Lakudo, Gu, Batauga, Sampolawa, Pasarwajo, Telaga Raya, Kadatua, Siompu,
Batu Atas, Kapontori, Lasalimu, Lasalimu Selatan, Mawasangka Tengah, Sangia Wambulu, Siotapina, Wolowa, Wabula, Lapandewa,
Siompu Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984852',
            'Geografi Bau Bau',
            NULL,
            '915.984852 Geografi Bau Bau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98485' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Betoambiri, Wolio, Sora Walio, Bungi, Kokalukuna, Murhum, Lea-Lea, Batupoaro"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":149,"raw_title":"915.984852 Geografi Bau Bau"}]'::jsonb,
            149,
            'Begitu juga geografi Betoambiri, Wolio, Sora Walio, Bungi, Kokalukuna, Murhum, Lea-Lea, Batupoaro'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984853'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984853',
            'Geografi Wakatobi',
            NULL,
            '915.984853 Geografi Wakatobi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98485' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Wangi-Wangi, Kaledupa, Tomia, Binongko, Wangi Wangi Selatan, Kaledupa Selatan, Tomia Timur, Togo Binongko"},{"type":"note","text":"Perjalanan Wisata di Sulawesi Tenggara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":149,"raw_title":"915.984853 Geografi Wakatobi"}]'::jsonb,
            149,
            'Begitu juga geografi Wangi-Wangi, Kaledupa, Tomia, Binongko, Wangi Wangi Selatan, Kaledupa Selatan, Tomia Timur, Togo Binongko
Perjalanan Wisata di Sulawesi Tenggara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985204',
            'Perjalanan Wisata di Maluku',
            NULL,
            '915.985204 Perjalanan Wisata di Maluku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Maluku masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":155,"raw_title":"915.985204 Perjalanan Wisata di Maluku"}]'::jsonb,
            155,
            'tempat wisata/pariwisata Maluku masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985211',
            'Geografi Buru',
            NULL,
            '915.985211 Geografi Buru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98521' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Namlea, Air Buaya, Waeapo, Waplau, Batabual, Lolong Guba, Waelata, Fena Leisela, Teluk Kaiely, Lilialy"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":153,"raw_title":"915.985211 Geografi Buru"}]'::jsonb,
            153,
            'Begitu juga geografi Namlea, Air Buaya, Waeapo, Waplau, Batabual, Lolong Guba, Waelata, Fena Leisela, Teluk Kaiely, Lilialy'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985212',
            'Geografi Buru Selatan',
            NULL,
            '915.985212 Geografi Buru Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98521' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Namrole, Waesama, Ambalau, Kepala Madan, Leksula, Fena Fafan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":153,"raw_title":"915.985212 Geografi Buru Selatan"}]'::jsonb,
            153,
            'Begitu juga geografi Namrole, Waesama, Ambalau, Kepala Madan, Leksula, Fena Fafan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985221',
            'Geografi Seram Bagian Barat',
            NULL,
            '915.985221 Geografi Seram Bagian Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kairatu, Seram Barat, Taniwel, Huamual Belakang, Amalatu, Inamosol, Kairatu Barat, Huamual, Kepulauan Manipa,"},{"type":"note","text":"Taniwel Timur, Elpaputih"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":153,"raw_title":"915.985221 Geografi Seram Bagian Barat"}]'::jsonb,
            153,
            'Begitu juga geografi Kairatu, Seram Barat, Taniwel, Huamual Belakang, Amalatu, Inamosol, Kairatu Barat, Huamual, Kepulauan Manipa,
Taniwel Timur, Elpaputih'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985222',
            'Geografi Ambon',
            NULL,
            '915.985222 Geografi Ambon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Nusaniwe, Sirimau, Baguala, Teluk Ambon, Leitimur Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":153,"raw_title":"915.985222 Geografi Ambon"}]'::jsonb,
            153,
            'Begitu juga geografi Nusaniwe, Sirimau, Baguala, Teluk Ambon, Leitimur Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985223'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985223',
            'Geografi Maluku Tengah',
            NULL,
            '915.985223 Geografi Maluku Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Amahai, Teon Nila Serua, Seram Utara, Banda, Tehoru, Saparua, Pulau Haruku, Salahutu, Leihitu, Nusa Laut, Kota"},{"type":"note","text":"Masohi, Seram Utara Barat, Teluk Elpaputih, Leihitu Barat, Telutih, Seram Utara Timur Seti, Seram Utara Timur Kobi, Saparua Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":153,"raw_title":"915.985223 Geografi Maluku Tengah"}]'::jsonb,
            153,
            'Begitu juga geografi Amahai, Teon Nila Serua, Seram Utara, Banda, Tehoru, Saparua, Pulau Haruku, Salahutu, Leihitu, Nusa Laut, Kota
Masohi, Seram Utara Barat, Teluk Elpaputih, Leihitu Barat, Telutih, Seram Utara Timur Seti, Seram Utara Timur Kobi, Saparua Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985224',
            'Geografi Seram Bagian Timur',
            NULL,
            '915.985224 Geografi Seram Bagian Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bula, Seram Timur, Werinama, Pulau Gorong, Wakate, Tutuk Tolu, Siwalalat, Kilmury, Pulau Panjang, Teor, Gorom"},{"type":"note","text":"Timur, Bula Barat, Kian Darat, Siriatun Wida Timur, Teluk Waru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":153,"raw_title":"915.985224 Geografi Seram Bagian Timur"}]'::jsonb,
            153,
            'Begitu juga geografi Bula, Seram Timur, Werinama, Pulau Gorong, Wakate, Tutuk Tolu, Siwalalat, Kilmury, Pulau Panjang, Teor, Gorom
Timur, Bula Barat, Kian Darat, Siriatun Wida Timur, Teluk Waru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985231',
            'Geografi Maluku Barat Daya',
            NULL,
            '915.985231 Geografi Maluku Barat Daya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98523' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Moa Lakor, Damer, Mndona Hiera, Pulau-Pulau Babar, Pulau-Pulau Babar Timur, Wetar, Pulau-pulau Terselatan,"},{"type":"note","text":"Pulau Leti, Pulau Masela, Dawelor Dawera, Pulau Wetang, Pulau Lakor, Wetar Utara, Wetar Barat, Wetar Timur, Kepulauan Romang,"},{"type":"note","text":"Kisar Utama"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":154,"raw_title":"915.985231 Geografi Maluku Barat Daya"}]'::jsonb,
            154,
            'Begitu juga geografi Moa Lakor, Damer, Mndona Hiera, Pulau-Pulau Babar, Pulau-Pulau Babar Timur, Wetar, Pulau-pulau Terselatan,
Pulau Leti, Pulau Masela, Dawelor Dawera, Pulau Wetang, Pulau Lakor, Wetar Utara, Wetar Barat, Wetar Timur, Kepulauan Romang,
Kisar Utama'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985232',
            'Geografi Maluku Tenggara Barat',
            NULL,
            '915.985232 Geografi Maluku Tenggara Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98523' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tanimbar Selatan, Selaru, Wer Tamrian, Wer Maktian, Tanimbar Utara, Yaru, Wuar Labobar, Kormomolin,"},{"type":"note","text":"Nirunmas, Molu Maru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":154,"raw_title":"915.985232 Geografi Maluku Tenggara Barat"}]'::jsonb,
            154,
            'Begitu juga geografi Tanimbar Selatan, Selaru, Wer Tamrian, Wer Maktian, Tanimbar Utara, Yaru, Wuar Labobar, Kormomolin,
Nirunmas, Molu Maru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985241',
            'Geografi Maluku Tenggara',
            NULL,
            '915.985241 Geografi Maluku Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98524' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kei Kecil, Kei Besar, Kei Besar Selatan, Kei Besar Utara Timur, Kei Kecil Timur, Kei Kecil Barat, Manyeuw, Hoat"},{"type":"note","text":"Sorbay, Kei Besar Utara Barat, Kei Besar Selatan Barat, Kei Kecil Timur Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":154,"raw_title":"915.985241 Geografi Maluku Tenggara"}]'::jsonb,
            154,
            'Begitu juga geografi Kei Kecil, Kei Besar, Kei Besar Selatan, Kei Besar Utara Timur, Kei Kecil Timur, Kei Kecil Barat, Manyeuw, Hoat
Sorbay, Kei Besar Utara Barat, Kei Besar Selatan Barat, Kei Kecil Timur Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985242',
            'Geografi Tual',
            NULL,
            '915.985242 Geografi Tual',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98524' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pulau Dullah Utara, Pulau Dullah Selatan, Tayando Tam, Pulau-Pulau Kur, Kur Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":154,"raw_title":"915.985242 Geografi Tual"}]'::jsonb,
            154,
            'Begitu juga geografi Pulau Dullah Utara, Pulau Dullah Selatan, Tayando Tam, Pulau-Pulau Kur, Kur Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985243',
            'Geografi Kepulauan Aru',
            NULL,
            '915.985243 Geografi Kepulauan Aru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98524' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pulau-Pulau Aru, Aru Selatan, Aru Tengah, Aru Utara, Aru Utara Timur Batuley, Sir-Sir, Aru Tengah Timur, Aru"},{"type":"note","text":"Tengah Selatan, Aru Selatan Timur, Aru Selatan Utara"},{"type":"note","text":"Perjalanan Wisata di Maluku"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":154,"raw_title":"915.985243 Geografi Kepulauan Aru"}]'::jsonb,
            154,
            'Begitu juga geografi Pulau-Pulau Aru, Aru Selatan, Aru Tengah, Aru Utara, Aru Utara Timur Batuley, Sir-Sir, Aru Tengah Timur, Aru
Tengah Selatan, Aru Selatan Timur, Aru Selatan Utara
Perjalanan Wisata di Maluku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985404',
            'Perjalanan Wisata di Maluku Utara',
            NULL,
            '915.985404 Perjalanan Wisata di Maluku Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9854' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Maluku Utara mendapatkan notasi - 59856 tempat wisata/pariwisata Maluku Utara masuk ke kelas"},{"type":"note","text":"ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":159,"raw_title":"915.985404 Perjalanan Wisata di Maluku Utara"}]'::jsonb,
            159,
            'Keterangan: dalam Tabel 2 DDC 23 Maluku Utara mendapatkan notasi - 59856 tempat wisata/pariwisata Maluku Utara masuk ke kelas
ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985411',
            'Geografi Kepulauan Sula',
            NULL,
            '915.985411 Geografi Kepulauan Sula',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98541' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mangoli Timur, Sanana, Sulabesi Barat, Mangoli Barat, Sulabesi Tengah, Sulabesi Timur, Sulabesi Selatan,"},{"type":"note","text":"Mangoli Utara Timur, Mangoli Tengah, Mangoli Selatan, Mangoli Utara, Taliabu Timur, Taliabu Selatan, Sanana Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":157,"raw_title":"915.985411 Geografi Kepulauan Sula"}]'::jsonb,
            157,
            'Begitu juga geografi Mangoli Timur, Sanana, Sulabesi Barat, Mangoli Barat, Sulabesi Tengah, Sulabesi Timur, Sulabesi Selatan,
Mangoli Utara Timur, Mangoli Tengah, Mangoli Selatan, Mangoli Utara, Taliabu Timur, Taliabu Selatan, Sanana Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985412',
            'Geografi Pulau Taliabu',
            NULL,
            '915.985412 Geografi Pulau Taliabu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98541' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Taliabu Barat, Taliabu Barat Laut, Lede, Taliabu Utara, Taliabu Timur Selatan, Taliabu, Tabona"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":157,"raw_title":"915.985412 Geografi Pulau Taliabu"}]'::jsonb,
            157,
            'Begitu juga geografi Taliabu Barat, Taliabu Barat Laut, Lede, Taliabu Utara, Taliabu Timur Selatan, Taliabu, Tabona'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985421',
            'Geografi Halmahera Selatan',
            NULL,
            '915.985421 Geografi Halmahera Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pulau Makian, Kayoa, Gane Timur, Gane Barat, Obi Selatan, Obi, Bacan Timur, Bacan, Bacan Barat, Makian Barat,"},{"type":"note","text":"Kayoa Barat, Kayoa Selatan, Kayoa Utara, Bacan Barat Utara, Kasiruta Barat, Kasiruta Timur, Bacan Selatan, Kepulauan"},{"type":"note","text":"Botanglomang, Mandioli Selatan, Mandioli Utara, Bacan Timur Selatan, Bacan Timur Tengah, Gane Barat Selatan, Gane Barat Utara,"},{"type":"note","text":"Kepulauan Jorongga, Gane Timur Selatan, Gane Timur Tengah, Obi Barat, Obi Timur, Obi Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":157,"raw_title":"915.985421 Geografi Halmahera Selatan"}]'::jsonb,
            157,
            'Begitu juga geografi Pulau Makian, Kayoa, Gane Timur, Gane Barat, Obi Selatan, Obi, Bacan Timur, Bacan, Bacan Barat, Makian Barat,
Kayoa Barat, Kayoa Selatan, Kayoa Utara, Bacan Barat Utara, Kasiruta Barat, Kasiruta Timur, Bacan Selatan, Kepulauan
Botanglomang, Mandioli Selatan, Mandioli Utara, Bacan Timur Selatan, Bacan Timur Tengah, Gane Barat Selatan, Gane Barat Utara,
Kepulauan Jorongga, Gane Timur Selatan, Gane Timur Tengah, Obi Barat, Obi Timur, Obi Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985422',
            'Geografi Tidore',
            NULL,
            '915.985422 Geografi Tidore',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tidore, Oba Utara, Oba, Tidore Selatan, Tidore Utara, Oba Tengah, Oba Selatan, Tidore Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":157,"raw_title":"915.985422 Geografi Tidore"}]'::jsonb,
            157,
            'Begitu juga geografi Tidore, Oba Utara, Oba, Tidore Selatan, Tidore Utara, Oba Tengah, Oba Selatan, Tidore Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985423'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985423',
            'Geografi Ternate',
            NULL,
            '915.985423 Geografi Ternate',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pulau Ternate, Kota Ternate Selatan, Kota Ternate Utara, Pulau Moti, Pulau Batang Dua, Kota Ternate Tengah,"},{"type":"note","text":"Pulau Hiri"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":157,"raw_title":"915.985423 Geografi Ternate"}]'::jsonb,
            157,
            'Begitu juga geografi Pulau Ternate, Kota Ternate Selatan, Kota Ternate Utara, Pulau Moti, Pulau Batang Dua, Kota Ternate Tengah,
Pulau Hiri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985431',
            'Geografi Halmahera Timur',
            NULL,
            '915.985431 Geografi Halmahera Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98543' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Wasile, Maba, Maba Selatan, Wasile Selatan, Wasile Tengah, Wasile Utara, Wasile Timur, Maba Tengah, Maba"},{"type":"note","text":"Utara, Kota Maba"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":158,"raw_title":"915.985431 Geografi Halmahera Timur"}]'::jsonb,
            158,
            'Begitu juga geografi Wasile, Maba, Maba Selatan, Wasile Selatan, Wasile Tengah, Wasile Utara, Wasile Timur, Maba Tengah, Maba
Utara, Kota Maba'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985432',
            'Geografi Halmahera Tengah',
            NULL,
            '915.985432 Geografi Halmahera Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98543' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Weda, Patani, Pulau Gebe, Weda Utara, Weda Selatan, Patani Utara, Weda Tengah, Patani Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":158,"raw_title":"915.985432 Geografi Halmahera Tengah"}]'::jsonb,
            158,
            'Begitu juga geografi Weda, Patani, Pulau Gebe, Weda Utara, Weda Selatan, Patani Utara, Weda Tengah, Patani Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985441',
            'Geografi Halmahera Barat',
            NULL,
            '915.985441 Geografi Halmahera Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98544' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Jailolo, Loloda, Ibu, Sahu, Jailolo Selatan, Jailolo Timur, Ibu Utara, Ibu Selatan, Sahu Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":158,"raw_title":"915.985441 Geografi Halmahera Barat"}]'::jsonb,
            158,
            'Begitu juga geografi Jailolo, Loloda, Ibu, Sahu, Jailolo Selatan, Jailolo Timur, Ibu Utara, Ibu Selatan, Sahu Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985442',
            'Geografi Halmahera Utara',
            NULL,
            '915.985442 Geografi Halmahera Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98544' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Galela, Tobelo, Tobelo Selatan, Kao, Malifut, Loloda Utara, Tobelo Utara, Tobelo Tengah, Tobelo Timur, Tobelo"},{"type":"note","text":"Barat, Galela Barat, Galela Utara, Galela Selatan, Loloda Kepulauan, Kao Utara, Kao Barat, Kao Teluk"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":158,"raw_title":"915.985442 Geografi Halmahera Utara"}]'::jsonb,
            158,
            'Begitu juga geografi Galela, Tobelo, Tobelo Selatan, Kao, Malifut, Loloda Utara, Tobelo Utara, Tobelo Tengah, Tobelo Timur, Tobelo
Barat, Galela Barat, Galela Utara, Galela Selatan, Loloda Kepulauan, Kao Utara, Kao Barat, Kao Teluk'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985443',
            'Geografi Pulau Morotai',
            NULL,
            '915.985443 Geografi Pulau Morotai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98544' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Morotai Selatan, Morotai Selatan Barat, Morotai Jaya, Morotai Utara, Morotai Timur"},{"type":"note","text":"Perjalanan Wisata di Maluku Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":158,"raw_title":"915.985443 Geografi Pulau Morotai"}]'::jsonb,
            158,
            'Begitu juga geografi Morotai Selatan, Morotai Selatan Barat, Morotai Jaya, Morotai Utara, Morotai Timur
Perjalanan Wisata di Maluku Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986204',
            'Perjalanan Wisata di Bali',
            NULL,
            '915.986204 Perjalanan Wisata di Bali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Bali masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":162,"raw_title":"915.986204 Perjalanan Wisata di Bali"}]'::jsonb,
            162,
            'tempat wisata/pariwisata Bali masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986211',
            'Geografi Jembrana',
            NULL,
            '915.986211 Geografi Jembrana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Negara, Mendoyo, Pekutatan, Melaya, Jembrana"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":161,"raw_title":"915.986211 Geografi Jembrana"}]'::jsonb,
            161,
            'Begitu juga geografi Negara, Mendoyo, Pekutatan, Melaya, Jembrana'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986212',
            'Geografi Buleleng',
            NULL,
            '915.986212 Geografi Buleleng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Gerokgak, Seririt, Busung biu, Banjar, Sukasada, Buleleng, Sawan, Kubutambahan, Tejakula"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":161,"raw_title":"915.986212 Geografi Buleleng"}]'::jsonb,
            161,
            'Begitu juga geografi Gerokgak, Seririt, Busung biu, Banjar, Sukasada, Buleleng, Sawan, Kubutambahan, Tejakula'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986221',
            'Geografi Denpasar',
            NULL,
            '915.986221 Geografi Denpasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Denpasar Selatan, Denpasar Timur, Denpasar Barat, Denpasar Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":161,"raw_title":"915.986221 Geografi Denpasar"}]'::jsonb,
            161,
            'Begitu juga geografi Denpasar Selatan, Denpasar Timur, Denpasar Barat, Denpasar Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986222',
            'Geografi Tabanan',
            NULL,
            '915.986222 Geografi Tabanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Selemadeg, Salamadeg Timur, Salemadeg Barat, Kerambitan, Tabanan, Kediri, Marga, Penebel, Baturiti, Pupuan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":161,"raw_title":"915.986222 Geografi Tabanan"}]'::jsonb,
            161,
            'Begitu juga geografi Selemadeg, Salamadeg Timur, Salemadeg Barat, Kerambitan, Tabanan, Kediri, Marga, Penebel, Baturiti, Pupuan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986231',
            'Geografi Badung',
            NULL,
            '915.986231 Geografi Badung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kuta, Mengwi, Abiansemal, Petang, KutaSelatan, Kuta Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":161,"raw_title":"915.986231 Geografi Badung"}]'::jsonb,
            161,
            'Begitu juga geografi Kuta, Mengwi, Abiansemal, Petang, KutaSelatan, Kuta Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986232',
            'Geografi Gianyar',
            NULL,
            '915.986232 Geografi Gianyar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sukawati, Blahbatuh, Gianyar, Tampaksiring, Ubud, Tegalallang, Payangan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":161,"raw_title":"915.986232 Geografi Gianyar"}]'::jsonb,
            161,
            'Begitu juga geografi Sukawati, Blahbatuh, Gianyar, Tampaksiring, Ubud, Tegalallang, Payangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986241',
            'Geografi Klungkung',
            NULL,
            '915.986241 Geografi Klungkung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Nusa Penida, Banjarangkan, Klungkung, Dawan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":162,"raw_title":"915.986241 Geografi Klungkung"}]'::jsonb,
            162,
            'Begitu juga geografi Nusa Penida, Banjarangkan, Klungkung, Dawan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986242',
            'Geografi Karangasem',
            NULL,
            '915.986242 Geografi Karangasem',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Rendang, Sidemen, Manggis, Karangasem, Abang, Bebandem, Selat, Kubu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":162,"raw_title":"915.986242 Geografi Karangasem"}]'::jsonb,
            162,
            'Begitu juga geografi Rendang, Sidemen, Manggis, Karangasem, Abang, Bebandem, Selat, Kubu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986243',
            'Geografi Bangli',
            NULL,
            '915.986243 Geografi Bangli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Susut, Bangli, Tembuku, Kintamani"},{"type":"note","text":"Perjalanan Wisata di Bali"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":162,"raw_title":"915.986243 Geografi Bangli"}]'::jsonb,
            162,
            'Begitu juga geografi Susut, Bangli, Tembuku, Kintamani
Perjalanan Wisata di Bali'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986504',
            'Perjalanan Wisata di Nusa Tenggara Barat',
            NULL,
            '915.986504 Perjalanan Wisata di Nusa Tenggara Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9865' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Nusa Tenggara Barat masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":165,"raw_title":"915.986504 Perjalanan Wisata di Nusa Tenggara Barat"}]'::jsonb,
            165,
            'tempat wisata/pariwisata Nusa Tenggara Barat masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986511'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986511',
            'Geografi Mataram',
            NULL,
            '915.986511 Geografi Mataram',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Ampenan, Mataram, Cakranegara, Sekarbela, Selaprang, Sandubaya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":164,"raw_title":"915.986511 Geografi Mataram"}]'::jsonb,
            164,
            'Begitu juga geografi Ampenan, Mataram, Cakranegara, Sekarbela, Selaprang, Sandubaya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [915.983413 … 915.986511] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
