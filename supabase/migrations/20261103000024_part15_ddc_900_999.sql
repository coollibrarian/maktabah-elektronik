-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [915.986512 … 915.9824204] (Bagian 15 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986512'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986512',
            'Geografi Lombok Barat',
            NULL,
            '915.986512 Geografi Lombok Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Gerung, Kediri, Narmada, Sekotong, Labuapi, Gunungsari, Lingsar, Lembar, Batu Layar, Kuripan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":164,"raw_title":"915.986512 Geografi Lombok Barat"}]'::jsonb,
            164,
            'Begitu juga geografi Gerung, Kediri, Narmada, Sekotong, Labuapi, Gunungsari, Lingsar, Lembar, Batu Layar, Kuripan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986513'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986513',
            'Geografi Lombok Tengah',
            NULL,
            '915.986513 Geografi Lombok Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Praya, Jonggat, Batukliang, Pujut, Praya Barat, Praya Timur, Janapria, Pringgarata, Kopang, Praya Tengah, Praya"},{"type":"note","text":"Barat Daya, Batukliang Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":164,"raw_title":"915.986513 Geografi Lombok Tengah"}]'::jsonb,
            164,
            'Begitu juga geografi Praya, Jonggat, Batukliang, Pujut, Praya Barat, Praya Timur, Janapria, Pringgarata, Kopang, Praya Tengah, Praya
Barat Daya, Batukliang Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986514'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986514',
            'Geografi Lombok Utara',
            NULL,
            '915.986514 Geografi Lombok Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tanjung, Gangga, Kayangan, Bayan, Pemenang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":164,"raw_title":"915.986514 Geografi Lombok Utara"}]'::jsonb,
            164,
            'Begitu juga geografi Tanjung, Gangga, Kayangan, Bayan, Pemenang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986515'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986515',
            'Geografi Lombok Timur',
            NULL,
            '915.986515 Geografi Lombok Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Keruak, Sakra, Terara, Sikur, Masbagik, Sukamulia, Selong, Pringgabaya, Aikmel, Sambelia, Montong Gading,"},{"type":"note","text":"Pringgasela, Suralaga, Wanasaba, Sembalun, Suwela, Labuhan Haji, Sakra Timur, Sakra Barat, Jerowaru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":164,"raw_title":"915.986515 Geografi Lombok Timur"}]'::jsonb,
            164,
            'Begitu juga geografi Keruak, Sakra, Terara, Sikur, Masbagik, Sukamulia, Selong, Pringgabaya, Aikmel, Sambelia, Montong Gading,
Pringgasela, Suralaga, Wanasaba, Sembalun, Suwela, Labuhan Haji, Sakra Timur, Sakra Barat, Jerowaru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986521'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986521',
            'Geografi Sumbawa',
            NULL,
            '915.986521 Geografi Sumbawa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98652' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lunyuk, Alas, Utan, Batu Lanteh, Sumbawa, Moyo Hilir, Moyo Hulu, Ropang, Lape, Plampang, Empang, Alas Barat,"},{"type":"note","text":"Labuhan Badas, Labangka, Buer, Rhee, Unter Iwes, Moyo Utara, Maronge, Tarano, Lopok, Lenangguar, Orong Telu, Lantung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":164,"raw_title":"915.986521 Geografi Sumbawa"}]'::jsonb,
            164,
            'Begitu juga geografi Lunyuk, Alas, Utan, Batu Lanteh, Sumbawa, Moyo Hilir, Moyo Hulu, Ropang, Lape, Plampang, Empang, Alas Barat,
Labuhan Badas, Labangka, Buer, Rhee, Unter Iwes, Moyo Utara, Maronge, Tarano, Lopok, Lenangguar, Orong Telu, Lantung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986522'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986522',
            'Geografi Sumbawa Barat',
            NULL,
            '915.986522 Geografi Sumbawa Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98652' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Jereweh, Taliwang, Seteluk, Sekongkang, Brang Rea, Poto Tano, Brang Ene, Maluk"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":165,"raw_title":"915.986522 Geografi Sumbawa Barat"}]'::jsonb,
            165,
            'Begitu juga geografi Jereweh, Taliwang, Seteluk, Sekongkang, Brang Rea, Poto Tano, Brang Ene, Maluk'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986531'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986531',
            'Geografi Dompu',
            NULL,
            '915.986531 Geografi Dompu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98653' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Dompu, Kempo, Hu''u, Kilo, Woja, Pekat, Manggalewa, Pajo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":165,"raw_title":"915.986531 Geografi Dompu"}]'::jsonb,
            165,
            'Begitu juga geografi Dompu, Kempo, Hu''u, Kilo, Woja, Pekat, Manggalewa, Pajo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986532'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986532',
            'Geografi Kota Bima',
            NULL,
            '915.986532 Geografi Kota Bima',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98653' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Rasanae Barat, Rasanae Timur, Asakota, Raba, Mpunda"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":165,"raw_title":"915.986532 Geografi Kota Bima"}]'::jsonb,
            165,
            'Begitu juga geografi Rasanae Barat, Rasanae Timur, Asakota, Raba, Mpunda'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986533'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986533',
            'Geografi Kabupaten Bima',
            NULL,
            '915.986533 Geografi Kabupaten Bima',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98653' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Monta, Bolo, Woha, Belo, Wawo, Sape, Wera, Donggo, Sanggar, Ambalawi, Langgudu, Lambu, Madapangga,"},{"type":"note","text":"Tambora, Soromandi, Parado, Lambitu, Palibelo"},{"type":"note","text":"Perjalanan Wisata di Nusa Tenggara Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":165,"raw_title":"915.986533 Geografi Kabupaten Bima"}]'::jsonb,
            165,
            'Begitu juga geografi Monta, Bolo, Woha, Belo, Wawo, Sape, Wera, Donggo, Sanggar, Ambalawi, Langgudu, Lambu, Madapangga,
Tambora, Soromandi, Parado, Lambitu, Palibelo
Perjalanan Wisata di Nusa Tenggara Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986804',
            'Perjalanan Wisata di Nusa Tenggara Timur',
            NULL,
            '915.986804 Perjalanan Wisata di Nusa Tenggara Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Nusa Tenggara Timur masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":171,"raw_title":"915.986804 Perjalanan Wisata di Nusa Tenggara Timur"}]'::jsonb,
            171,
            'tempat wisata/pariwisata Nusa Tenggara Timur masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986811',
            'Geografi Sumba Barat',
            NULL,
            '915.986811 Geografi Sumba Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tana Righu, Loli, Wanokaka, Lamboya, Kota Waikabubak, Laboya Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":167,"raw_title":"915.986811 Geografi Sumba Barat"}]'::jsonb,
            167,
            'Begitu juga geografi Tana Righu, Loli, Wanokaka, Lamboya, Kota Waikabubak, Laboya Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986812',
            'Geografi Sumba Tengah',
            NULL,
            '915.986812 Geografi Sumba Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Katiku Tana, Umbu Ratu Nggay Barat, Mamboro, Umbu Ratu Nggay, Katiku Tana Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":167,"raw_title":"915.986812 Geografi Sumba Tengah"}]'::jsonb,
            167,
            'Begitu juga geografi Katiku Tana, Umbu Ratu Nggay Barat, Mamboro, Umbu Ratu Nggay, Katiku Tana Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986813',
            'Geografi Sumba Barat Daya',
            NULL,
            '915.986813 Geografi Sumba Barat Daya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Loura, Wewewa Utara, Wewewa Timur, Wewewa Barat, Wewewa Selatan, Kodi Bangedo, Kodi, Kodi Utara, Kota"},{"type":"note","text":"Tambolaka, Wewewa Tengah, Kodi Balaghar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":167,"raw_title":"915.986813 Geografi Sumba Barat Daya"}]'::jsonb,
            167,
            'Begitu juga geografi Loura, Wewewa Utara, Wewewa Timur, Wewewa Barat, Wewewa Selatan, Kodi Bangedo, Kodi, Kodi Utara, Kota
Tambolaka, Wewewa Tengah, Kodi Balaghar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986814'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986814',
            'Geografi Sumba Timur',
            NULL,
            '915.986814 Geografi Sumba Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Waingapu, Haharu, Lewa, Nggaha Ori Angu, Tabundung, Pinu Pahar, Pandawai, Umalulu, Rindi, Pahunga"},{"type":"note","text":"Lodu, Wulla Waijelu, Paberiwai, Karera, Kahungu Eti, Matawai La Pawu, Kambera, Kambata Mapambuhang, Lewa Tidahu, Katala"},{"type":"note","text":"Hamu Lingu, Kanatang, Ngadu Ngala, Mahu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":168,"raw_title":"915.986814 Geografi Sumba Timur"}]'::jsonb,
            168,
            'Begitu juga geografi Kota Waingapu, Haharu, Lewa, Nggaha Ori Angu, Tabundung, Pinu Pahar, Pandawai, Umalulu, Rindi, Pahunga
Lodu, Wulla Waijelu, Paberiwai, Karera, Kahungu Eti, Matawai La Pawu, Kambera, Kambata Mapambuhang, Lewa Tidahu, Katala
Hamu Lingu, Kanatang, Ngadu Ngala, Mahu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986821',
            'Geografi Manggarai',
            NULL,
            '915.986821 Geografi Manggarai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98682' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Wae Rii, Ruteng, Satar Mese, Cibal, Reok, Langke Rembong, Satar Mese Barat, Rahong Utara, Lelak, Reok Barat,"},{"type":"note","text":"Cibal Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":168,"raw_title":"915.986821 Geografi Manggarai"}]'::jsonb,
            168,
            'Begitu juga geografi Wae Rii, Ruteng, Satar Mese, Cibal, Reok, Langke Rembong, Satar Mese Barat, Rahong Utara, Lelak, Reok Barat,
Cibal Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986822',
            'Geografi Manggarai Barat',
            NULL,
            '915.986822 Geografi Manggarai Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98682' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Macang Pacar, Kuwus, Lembor, Sano Nggoang, Komodo, Boleng, Welak, Ndoso, Lembor Selatan, Mbeliling"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":168,"raw_title":"915.986822 Geografi Manggarai Barat"}]'::jsonb,
            168,
            'Begitu juga geografi Macang Pacar, Kuwus, Lembor, Sano Nggoang, Komodo, Boleng, Welak, Ndoso, Lembor Selatan, Mbeliling'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986823',
            'Geografi Manggarai Timur',
            NULL,
            '915.986823 Geografi Manggarai Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98682' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Borong, Poco Ranaka, Lamba Leda, Sambi Rampas, Elar, Kota Komba, Rana Mese, Poco Ranaka Timur, Elar"},{"type":"note","text":"Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":168,"raw_title":"915.986823 Geografi Manggarai Timur"}]'::jsonb,
            168,
            'Begitu juga geografi Borong, Poco Ranaka, Lamba Leda, Sambi Rampas, Elar, Kota Komba, Rana Mese, Poco Ranaka Timur, Elar
Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986831',
            'Geografi Ngada',
            NULL,
            '915.986831 Geografi Ngada',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98683' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Aimere, Golewa, Bajawa, Soa, Riung, Jerebuu, Riung Barat, Bajawa Utara, Wolomeze, Golewa Selatan, Golewa"},{"type":"note","text":"Barat, Inerie"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":168,"raw_title":"915.986831 Geografi Ngada"}]'::jsonb,
            168,
            'Begitu juga geografi Aimere, Golewa, Bajawa, Soa, Riung, Jerebuu, Riung Barat, Bajawa Utara, Wolomeze, Golewa Selatan, Golewa
Barat, Inerie'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986832',
            'Geografi Nagekeo',
            NULL,
            '915.986832 Geografi Nagekeo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98683' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Aesesa, Nangaroro, Boawae, Mauponggo, Wolowae, Keo Tengah, Aesesa Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":168,"raw_title":"915.986832 Geografi Nagekeo"}]'::jsonb,
            168,
            'Begitu juga geografi Aesesa, Nangaroro, Boawae, Mauponggo, Wolowae, Keo Tengah, Aesesa Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986833',
            'Geografi Ende',
            NULL,
            '915.986833 Geografi Ende',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98683' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Nangapanda, Pulau Ende, Ende, Ende Selatan, Ndona, Detusoko, Wewaria, Wolowaru, Wolojita, Maurole,"},{"type":"note","text":"Maukaro, Lio Timur, Kota Baru, Kelimutu, Detukeli, Ndona Timur, Ndori, Ende Utara, Ende Tengah, Ende Timur, Lepembusu, Kelisoke"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":169,"raw_title":"915.986833 Geografi Ende"}]'::jsonb,
            169,
            'Begitu juga geografi Nangapanda, Pulau Ende, Ende, Ende Selatan, Ndona, Detusoko, Wewaria, Wolowaru, Wolojita, Maurole,
Maukaro, Lio Timur, Kota Baru, Kelimutu, Detukeli, Ndona Timur, Ndori, Ende Utara, Ende Tengah, Ende Timur, Lepembusu, Kelisoke'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986841',
            'Geografi Sikka',
            NULL,
            '915.986841 Geografi Sikka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98684' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Paga, Mego, Lela, Nita, Alok, Palue, Nelle, Talibura, Waigete, Kewapante, Bola, Magepanda, Waiblama, Alok Barat,"},{"type":"note","text":"Alok Timur, Koting, Tana Wawo, Hewokloang, Kangae, Doreng, Mapitara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":169,"raw_title":"915.986841 Geografi Sikka"}]'::jsonb,
            169,
            'Begitu juga geografi Paga, Mego, Lela, Nita, Alok, Palue, Nelle, Talibura, Waigete, Kewapante, Bola, Magepanda, Waiblama, Alok Barat,
Alok Timur, Koting, Tana Wawo, Hewokloang, Kangae, Doreng, Mapitara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986842',
            'Geografi Flores Timur',
            NULL,
            '915.986842 Geografi Flores Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98684' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Wulanggitang, Titehena, Larantuka, Ile Mandiri, Tanjung Bunga, Solor Barat, Solor Timur, Adonara Barat, Wotan"},{"type":"note","text":"Ulumando, Adonara Timur, Kelubagolit, Witihama, Ile Boleng, Demon Pagong, Lewolema, Ile Bura, Adonara, Adonara Tengah, Solor"},{"type":"note","text":"Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":169,"raw_title":"915.986842 Geografi Flores Timur"}]'::jsonb,
            169,
            'Begitu juga geografi Wulanggitang, Titehena, Larantuka, Ile Mandiri, Tanjung Bunga, Solor Barat, Solor Timur, Adonara Barat, Wotan
Ulumando, Adonara Timur, Kelubagolit, Witihama, Ile Boleng, Demon Pagong, Lewolema, Ile Bura, Adonara, Adonara Tengah, Solor
Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986851'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986851',
            'Geografi Lembata',
            NULL,
            '915.986851 Geografi Lembata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98685' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Naga Wutung, Atadei, Ile Ape, Lebatukan, Nubatukan, Omesuri, Buyasuri, Wulandoni, Ile Ape Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":169,"raw_title":"915.986851 Geografi Lembata"}]'::jsonb,
            169,
            'Begitu juga geografi Naga Wutung, Atadei, Ile Ape, Lebatukan, Nubatukan, Omesuri, Buyasuri, Wulandoni, Ile Ape Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986852',
            'Geografi Alor',
            NULL,
            '915.986852 Geografi Alor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98685' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Teluk Mutiara, Alor Barat Laut, Alor Barat Daya, Alor Selatan, Alor Timur, Pantar, Alor Tengah Utara, Alor Timur"},{"type":"note","text":"Laut, Pantar Barat, Kabola, Pulau Pura, Mataru, Pureman, Pantar Timur, Lembur, Pantar Tengah, Pantar Baru Laut"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":169,"raw_title":"915.986852 Geografi Alor"}]'::jsonb,
            169,
            'Begitu juga geografi Teluk Mutiara, Alor Barat Laut, Alor Barat Daya, Alor Selatan, Alor Timur, Pantar, Alor Tengah Utara, Alor Timur
Laut, Pantar Barat, Kabola, Pulau Pura, Mataru, Pureman, Pantar Timur, Lembur, Pantar Tengah, Pantar Baru Laut'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986861'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986861',
            'Geografi Rote Ndao',
            NULL,
            '915.986861 Geografi Rote Ndao',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Rote Barat Daya, Rote Barat Laut, Lobalain, Rote Tengah, Pantai Baru, Rote Timur, Rote Barat, Rote Selatan,"},{"type":"note","text":"Ndao Nuse, Landu Leko"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":170,"raw_title":"915.986861 Geografi Rote Ndao"}]'::jsonb,
            170,
            'Begitu juga geografi Rote Barat Daya, Rote Barat Laut, Lobalain, Rote Tengah, Pantai Baru, Rote Timur, Rote Barat, Rote Selatan,
Ndao Nuse, Landu Leko'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986862'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986862',
            'Geografi Kabupaten Kupang',
            NULL,
            '915.986862 Geografi Kabupaten Kupang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Semau, Kupang Barat, Kupang Timur, Sulamu, Kupang Tengah, Amarasi, Fatuleu, Takari, Amfoang Selatan,"},{"type":"note","text":"Amfoang Utara, Nekamese, Amarasi Barat, Amarasi Selatan, Amarasi Timur, Amabi Oefeto Timur, Amfoang Barat Daya, Amfoang Barat"},{"type":"note","text":"Laut, Semau Selatan, Taebenu, Amabi Oefeto, Amfoang Timur, Fatuleu Barat, Fatuleu Tengah, Amfoang Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":170,"raw_title":"915.986862 Geografi Kabupaten Kupang"}]'::jsonb,
            170,
            'Begitu juga geografi Semau, Kupang Barat, Kupang Timur, Sulamu, Kupang Tengah, Amarasi, Fatuleu, Takari, Amfoang Selatan,
Amfoang Utara, Nekamese, Amarasi Barat, Amarasi Selatan, Amarasi Timur, Amabi Oefeto Timur, Amfoang Barat Daya, Amfoang Barat
Laut, Semau Selatan, Taebenu, Amabi Oefeto, Amfoang Timur, Fatuleu Barat, Fatuleu Tengah, Amfoang Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986863'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986863',
            'Geografi Kota Kupang',
            NULL,
            '915.986863 Geografi Kota Kupang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Alak, Maulafa, Kelapa Lima, Oebobo, Kota Raja, Kota Lama"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":170,"raw_title":"915.986863 Geografi Kota Kupang"}]'::jsonb,
            170,
            'Begitu juga geografi Alak, Maulafa, Kelapa Lima, Oebobo, Kota Raja, Kota Lama'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986864'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986864',
            'Geografi Sabu Raijua',
            NULL,
            '915.986864 Geografi Sabu Raijua',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sabu Barat, Sabu Tengah, Sabu Timur, Sabu Liae, Hawu Mehara, Raijua"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":170,"raw_title":"915.986864 Geografi Sabu Raijua"}]'::jsonb,
            170,
            'Begitu juga geografi Sabu Barat, Sabu Tengah, Sabu Timur, Sabu Liae, Hawu Mehara, Raijua'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986871'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986871',
            'Geografi Timor Tengah Selatan',
            NULL,
            '915.986871 Geografi Timor Tengah Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Soe, Mollo Selatan, Mollo Utara, Amanuban Timur, Amanuban Tengah, Amanuban Selatan, Amanuba Barat,"},{"type":"note","text":"Amanatun Utara, KI''E, Kuanfatu, Fatumnasi, Polen, Batu Putih, Boking, Toianas, Nunkolo, Oenino, Kolbano, Kotolin, Kualin, Mollo"},{"type":"note","text":"Barat, Kok Baun, Noebana, Santian, Noebeba, Kuatnana, Fautmolo, Fatukopa, Mollo Tengah, Tobu, Numbena"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":170,"raw_title":"915.986871 Geografi Timor Tengah Selatan"}]'::jsonb,
            170,
            'Begitu juga geografi Kota Soe, Mollo Selatan, Mollo Utara, Amanuban Timur, Amanuban Tengah, Amanuban Selatan, Amanuba Barat,
Amanatun Utara, KI''E, Kuanfatu, Fatumnasi, Polen, Batu Putih, Boking, Toianas, Nunkolo, Oenino, Kolbano, Kotolin, Kualin, Mollo
Barat, Kok Baun, Noebana, Santian, Noebeba, Kuatnana, Fautmolo, Fatukopa, Mollo Tengah, Tobu, Numbena'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986872'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986872',
            'Geografi Timor Tengah Utara',
            NULL,
            '915.986872 Geografi Timor Tengah Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Miomafo Timur, Miomafo Barat, Biboki Selatan, Noemuti, Kota Kefamenanu, Biboki Utara, Biboki Anleu, Insana,"},{"type":"note","text":"Insana Utara, Noemuti Timur, Miomaffo Tengah, Musi, Mutis, Bikomi Selatan, Bikomi Tengah, Bikomi Nilulat, Bikomi Utara, Naibenu,"},{"type":"note","text":"Insana Fafinesu, Insana Barat, Insana Tengah, Biboki Tan Pah, Biboki Moenleu, Biboki Feotleu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":170,"raw_title":"915.986872 Geografi Timor Tengah Utara"}]'::jsonb,
            170,
            'Begitu juga geografi Miomafo Timur, Miomafo Barat, Biboki Selatan, Noemuti, Kota Kefamenanu, Biboki Utara, Biboki Anleu, Insana,
Insana Utara, Noemuti Timur, Miomaffo Tengah, Musi, Mutis, Bikomi Selatan, Bikomi Tengah, Bikomi Nilulat, Bikomi Utara, Naibenu,
Insana Fafinesu, Insana Barat, Insana Tengah, Biboki Tan Pah, Biboki Moenleu, Biboki Feotleu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986873'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986873',
            'Geografi Belu',
            NULL,
            '915.986873 Geografi Belu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lamaknen, Tasifeto Timur, Raihat, Tasifeto Barat, Kakuluk Mesak, Kota Atambua, Raimanuk, Laen Manen, Lasiolat,"},{"type":"note","text":"Lamaknen Selatan, Atambua Barat, Atambua Selatan, Nanaet Duabesi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":171,"raw_title":"915.986873 Geografi Belu"}]'::jsonb,
            171,
            'Begitu juga geografi Lamaknen, Tasifeto Timur, Raihat, Tasifeto Barat, Kakuluk Mesak, Kota Atambua, Raimanuk, Laen Manen, Lasiolat,
Lamaknen Selatan, Atambua Barat, Atambua Selatan, Nanaet Duabesi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986874'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986874',
            'Geografi Malaka',
            NULL,
            '915.986874 Geografi Malaka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Malaka Timur, Kobalimal, Malaka Tengah, Sasitamean, Malaka Barat, Reinhart, Wewiku, Weliman, Lo Kufeu, Botin"},{"type":"note","text":"Leo Bele, Kobalima Timur"},{"type":"note","text":"Perjalanan Wisata di Nusa Tenggara Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":171,"raw_title":"915.986874 Geografi Malaka"}]'::jsonb,
            171,
            'Begitu juga geografi Malaka Timur, Kobalimal, Malaka Tengah, Sasitamean, Malaka Barat, Reinhart, Wewiku, Weliman, Lo Kufeu, Botin
Leo Bele, Kobalima Timur
Perjalanan Wisata di Nusa Tenggara Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988104',
            'Perjalanan Wisata di Provinsi Papua',
            NULL,
            '915.988104 Perjalanan Wisata di Provinsi Papua',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Provinsi Papua mendapatkan notasi -9516 tempat wisata/pariwisata Provinsi Papua masuk ke"},{"type":"note","text":"kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":180,"raw_title":"915.988104 Perjalanan Wisata di Provinsi Papua"}]'::jsonb,
            180,
            'Keterangan: dalam Tabel 2 DDC 23 Provinsi Papua mendapatkan notasi -9516 tempat wisata/pariwisata Provinsi Papua masuk ke
kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988111',
            'Geografi Mimika',
            NULL,
            '915.988111 Geografi Mimika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mimika Baru, Agimuga, Mimika Timur, Mimika Barat, Jita, Jila, Mimika Timur Jauh, Mimika Timur Tengah, Kuala"},{"type":"note","text":"Kencana, Tembagapura, Mimika Barat Jauh, Mimika Barat Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":175,"raw_title":"915.988111 Geografi Mimika"}]'::jsonb,
            175,
            'Begitu juga geografi Mimika Baru, Agimuga, Mimika Timur, Mimika Barat, Jita, Jila, Mimika Timur Jauh, Mimika Timur Tengah, Kuala
Kencana, Tembagapura, Mimika Barat Jauh, Mimika Barat Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988112',
            'Geografi Nabire',
            NULL,
            '915.988112 Geografi Nabire',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Nabire, Napan, Yaur, Uwapa, Wanggar, Siriwo, Makimi, Teluk Umar, Teluk Kimi, Yaro, Wapoga, Nabire Barat,"},{"type":"note","text":"Moora, Dipa, Menou"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":176,"raw_title":"915.988112 Geografi Nabire"}]'::jsonb,
            176,
            'Begitu juga geografi Nabire, Napan, Yaur, Uwapa, Wanggar, Siriwo, Makimi, Teluk Umar, Teluk Kimi, Yaro, Wapoga, Nabire Barat,
Moora, Dipa, Menou'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988113',
            'Geografi Dogiyai',
            NULL,
            '915.988113 Geografi Dogiyai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kamu, Mapia, Piyaiye, Kamu Utara, Sukikai Selatan, Mapia Barat, Kamu Selatan, Kamu Timur, Mapia Tengah,"},{"type":"note","text":"Dogiyai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":176,"raw_title":"915.988113 Geografi Dogiyai"}]'::jsonb,
            176,
            'Begitu juga geografi Kamu, Mapia, Piyaiye, Kamu Utara, Sukikai Selatan, Mapia Barat, Kamu Selatan, Kamu Timur, Mapia Tengah,
Dogiyai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988121',
            'Geografi Paniai',
            NULL,
            '915.988121 Geografi Paniai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Paniai Timur, Paniai Barat, Aradide, Bogabaida, Bibida, Dumadama, Siriwo, Kebo, Yatamo, Ekadide"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":176,"raw_title":"915.988121 Geografi Paniai"}]'::jsonb,
            176,
            'Begitu juga geografi Paniai Timur, Paniai Barat, Aradide, Bogabaida, Bibida, Dumadama, Siriwo, Kebo, Yatamo, Ekadide'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988122',
            'Geografi Intan Jaya',
            NULL,
            '915.988122 Geografi Intan Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sugapa, Homeyo, Wandai, Biandoga, Agisiga, Hitadipa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":176,"raw_title":"915.988122 Geografi Intan Jaya"}]'::jsonb,
            176,
            'Begitu juga geografi Sugapa, Homeyo, Wandai, Biandoga, Agisiga, Hitadipa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988123',
            'Geografi Deiyai',
            NULL,
            '915.988123 Geografi Deiyai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tigi, Tigi Timur, Bowobado, Tigi Barat, Kapiraya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":176,"raw_title":"915.988123 Geografi Deiyai"}]'::jsonb,
            176,
            'Begitu juga geografi Tigi, Tigi Timur, Bowobado, Tigi Barat, Kapiraya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988131',
            'Geografi Biak Numfor',
            NULL,
            '915.988131 Geografi Biak Numfor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Biak Kota, Biak Utara, Biak Timur, Numfor Barat, Numfor Timur, Biak Barat, Warsa, Padaido, Yendidori, Samofa,"},{"type":"note","text":"Yawosi, Andey, Swandiwe, Bruyadori, Orkeri, Poiru, Aimando Padaido, Oridek, Bondifuar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":176,"raw_title":"915.988131 Geografi Biak Numfor"}]'::jsonb,
            176,
            'Begitu juga geografi Biak Kota, Biak Utara, Biak Timur, Numfor Barat, Numfor Timur, Biak Barat, Warsa, Padaido, Yendidori, Samofa,
Yawosi, Andey, Swandiwe, Bruyadori, Orkeri, Poiru, Aimando Padaido, Oridek, Bondifuar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988132',
            'Geografi Supiori',
            NULL,
            '915.988132 Geografi Supiori',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Supiori Selatan, Supiori Utara, Supiori Timur, Kepulauan Aruri, Supiori Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":177,"raw_title":"915.988132 Geografi Supiori"}]'::jsonb,
            177,
            'Begitu juga geografi Supiori Selatan, Supiori Utara, Supiori Timur, Kepulauan Aruri, Supiori Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988141',
            'Geografi Waropen',
            NULL,
            '915.988141 Geografi Waropen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Waropen Bawah, Masirei, Risei Sayati, Urei Faisei, Inggerus, Kirihi, Oudate, Wapoga, Demba"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":177,"raw_title":"915.988141 Geografi Waropen"}]'::jsonb,
            177,
            'Begitu juga geografi Waropen Bawah, Masirei, Risei Sayati, Urei Faisei, Inggerus, Kirihi, Oudate, Wapoga, Demba'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988142',
            'Geografi Kepulauan Yapen',
            NULL,
            '915.988142 Geografi Kepulauan Yapen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Yapen Selatan, Yapen Barat, Yapen Timur, Angkaisera, Poom, Kosiwo, Yapen Utara, Raimbawi, Teluk Ampimoi,"},{"type":"note","text":"Kepulauan Ambai, Wonawa, Windesi, Pulau Kurudu, Pulau Yerui"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":177,"raw_title":"915.988142 Geografi Kepulauan Yapen"}]'::jsonb,
            177,
            'Begitu juga geografi Yapen Selatan, Yapen Barat, Yapen Timur, Angkaisera, Poom, Kosiwo, Yapen Utara, Raimbawi, Teluk Ampimoi,
Kepulauan Ambai, Wonawa, Windesi, Pulau Kurudu, Pulau Yerui'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988151',
            'Geografi Puncak Jaya',
            NULL,
            '915.988151 Geografi Puncak Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mulia, Ilu, Fawi, Mewoluk, Yamo, Jigonikme, Torere, Tingginambut"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":177,"raw_title":"915.988151 Geografi Puncak Jaya"}]'::jsonb,
            177,
            'Begitu juga geografi Mulia, Ilu, Fawi, Mewoluk, Yamo, Jigonikme, Torere, Tingginambut'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988152',
            'Geografi Puncak',
            NULL,
            '915.988152 Geografi Puncak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Ilaga, Wangbe, Beoga, Doufo, Pogoma, Sinak, Agandugume, Gome"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":177,"raw_title":"915.988152 Geografi Puncak"}]'::jsonb,
            177,
            'Begitu juga geografi Ilaga, Wangbe, Beoga, Doufo, Pogoma, Sinak, Agandugume, Gome'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988153'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988153',
            'Geografi Tolikara',
            NULL,
            '915.988153 Geografi Tolikara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Karubaga, Bokondini, Kanggime, Kembu, Goyage, Wunim, Wina, Umagi, Panaga, Woniki, Kubu, Konda/Kondaga,"},{"type":"note","text":"Nelawi, Kuari, Bokoneri, Bewani, Komboneri, Nabunage, Gilubandu, Nunggawi, Gundagi, Numba, Timori, Dundu, Geya, Egiam,"},{"type":"note","text":"Poganeri, Kamboneri, Airgaram, Wari/Taiyeve II, Dow, Tagineri, Yuneri, Wakuwo, Gika, Telenggeme, Anawi, Wenam, Wugi, Danime,"},{"type":"note","text":"Tagime, Kai, Aweku, Bogonuk, Li Anogomma, Biuk, Yuko"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":177,"raw_title":"915.988153 Geografi Tolikara"}]'::jsonb,
            177,
            'Begitu juga geografi Karubaga, Bokondini, Kanggime, Kembu, Goyage, Wunim, Wina, Umagi, Panaga, Woniki, Kubu, Konda/Kondaga,
Nelawi, Kuari, Bokoneri, Bewani, Komboneri, Nabunage, Gilubandu, Nunggawi, Gundagi, Numba, Timori, Dundu, Geya, Egiam,
Poganeri, Kamboneri, Airgaram, Wari/Taiyeve II, Dow, Tagineri, Yuneri, Wakuwo, Gika, Telenggeme, Anawi, Wenam, Wugi, Danime,
Tagime, Kai, Aweku, Bogonuk, Li Anogomma, Biuk, Yuko'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988154'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988154',
            'Geografi Lanny Jaya',
            NULL,
            '915.988154 Geografi Lanny Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tiom, Pirime, Makki, Gamelia, Dimba, Melagineri, Balingga, Tiomneri, Kuyawage, Poga"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":178,"raw_title":"915.988154 Geografi Lanny Jaya"}]'::jsonb,
            178,
            'Begitu juga geografi Tiom, Pirime, Makki, Gamelia, Dimba, Melagineri, Balingga, Tiomneri, Kuyawage, Poga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988161',
            'Geografi Jayawijaya',
            NULL,
            '915.988161 Geografi Jayawijaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Wamena, Kurulu, Asologaima, Hubikosi, Bolakme, Walelagama, Musatfak, Wolo, Asolokobal, Pelebaga, Yalengga,"},{"type":"note","text":"Trikora, Napua, Walaik, Wouma, Hubikiak, Ibele, Taelarek, Itlay Hisage, Siepkosi, Usilimo, Wita Waya, Libarek, Wadangku, Pisugi,"},{"type":"note","text":"Koragi, Tagime, Molagalome, Tagineri, Silo Karno Doga, Piramid, Muliama, Bugi, Bpiri, Welesi, Asotipo, Maima, Popugoba, Wame,"},{"type":"note","text":"Wesaput"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":178,"raw_title":"915.988161 Geografi Jayawijaya"}]'::jsonb,
            178,
            'Begitu juga geografi Wamena, Kurulu, Asologaima, Hubikosi, Bolakme, Walelagama, Musatfak, Wolo, Asolokobal, Pelebaga, Yalengga,
Trikora, Napua, Walaik, Wouma, Hubikiak, Ibele, Taelarek, Itlay Hisage, Siepkosi, Usilimo, Wita Waya, Libarek, Wadangku, Pisugi,
Koragi, Tagime, Molagalome, Tagineri, Silo Karno Doga, Piramid, Muliama, Bugi, Bpiri, Welesi, Asotipo, Maima, Popugoba, Wame,
Wesaput'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988162',
            'Geografi Mamberano Tengah',
            NULL,
            '915.988162 Geografi Mamberano Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kobagma, Kelila, Eragayam, Megambilis, Ilugwa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":178,"raw_title":"915.988162 Geografi Mamberano Tengah"}]'::jsonb,
            178,
            'Begitu juga geografi Kobagma, Kelila, Eragayam, Megambilis, Ilugwa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988163',
            'Geografi Yalimo',
            NULL,
            '915.988163 Geografi Yalimo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Elelim, Apalapsili, Abenaho, Benawa, Welarek"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":178,"raw_title":"915.988163 Geografi Yalimo"}]'::jsonb,
            178,
            'Begitu juga geografi Elelim, Apalapsili, Abenaho, Benawa, Welarek'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988164'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988164',
            'Geografi Nduga',
            NULL,
            '915.988164 Geografi Nduga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kenyam, Mapenduma, Yigi, Wosak, Geselma, Mugi, Mbuwa, Gearek, Koroptak, Kegayem, Paro, Mebarok,"},{"type":"note","text":"Yenggelo, Kilmid, Alama, Yal, Mam, Dai, Nirkuri, Inikgal, Iniye, Mbulmu Yalma, Mbua Tengah, Embetpen, Kora, Wusi, Pija, Moba,"},{"type":"note","text":"Wutpaga, Nenggeagin, Krepkuri, Pasir Putih"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":178,"raw_title":"915.988164 Geografi Nduga"}]'::jsonb,
            178,
            'Begitu juga geografi Kenyam, Mapenduma, Yigi, Wosak, Geselma, Mugi, Mbuwa, Gearek, Koroptak, Kegayem, Paro, Mebarok,
Yenggelo, Kilmid, Alama, Yal, Mam, Dai, Nirkuri, Inikgal, Iniye, Mbulmu Yalma, Mbua Tengah, Embetpen, Kora, Wusi, Pija, Moba,
Wutpaga, Nenggeagin, Krepkuri, Pasir Putih'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988171'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988171',
            'Geografi Sarmi',
            NULL,
            '915.988171 Geografi Sarmi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sarmi, Tor Atas, Pantai Barat, Pantai Timur, Bonggo, Apawer Hulu, Sarmi Selatan, Sarmi Timur, Pantai Timur"},{"type":"note","text":"Bagian Barat, Bonggo Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":178,"raw_title":"915.988171 Geografi Sarmi"}]'::jsonb,
            178,
            'Begitu juga geografi Sarmi, Tor Atas, Pantai Barat, Pantai Timur, Bonggo, Apawer Hulu, Sarmi Selatan, Sarmi Timur, Pantai Timur
Bagian Barat, Bonggo Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988172'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988172',
            'Geografi Mamberano Raya',
            NULL,
            '915.988172 Geografi Mamberano Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mamberamo Tengah, Mamberamo Hulu, Rufaer, Mamberamo Tengah Timur, Mamberamo Hilir, Waropen Atas,"},{"type":"note","text":"Benuki, Sawai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":179,"raw_title":"915.988172 Geografi Mamberano Raya"}]'::jsonb,
            179,
            'Begitu juga geografi Mamberamo Tengah, Mamberamo Hulu, Rufaer, Mamberamo Tengah Timur, Mamberamo Hilir, Waropen Atas,
Benuki, Sawai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988173'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988173',
            'Geografi Kabupaten Jayapura',
            NULL,
            '915.988173 Geografi Kabupaten Jayapura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sentani, Sentani Timur, Depapre, Sentani Barat, Kemtuk, Kemtuk Gresi, Nimboran, Nimbokrang, Unurun Guay,"},{"type":"note","text":"Demta, Kaureh, Ebungfa, Waibu, Nambluong, Yapsi, Airu, Raveni Rara, Gresi Selatan, Yokari"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":179,"raw_title":"915.988173 Geografi Kabupaten Jayapura"}]'::jsonb,
            179,
            'Begitu juga geografi Sentani, Sentani Timur, Depapre, Sentani Barat, Kemtuk, Kemtuk Gresi, Nimboran, Nimbokrang, Unurun Guay,
Demta, Kaureh, Ebungfa, Waibu, Nambluong, Yapsi, Airu, Raveni Rara, Gresi Selatan, Yokari'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988174'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988174',
            'Geografi Kota Jayapura',
            NULL,
            '915.988174 Geografi Kota Jayapura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Jayapura Utara, Jayapura Selatan, Abepura, Muara Tami, Heram"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":179,"raw_title":"915.988174 Geografi Kota Jayapura"}]'::jsonb,
            179,
            'Begitu juga geografi Jayapura Utara, Jayapura Selatan, Abepura, Muara Tami, Heram'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988175'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988175',
            'Geografi Keerom',
            NULL,
            '915.988175 Geografi Keerom',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Waris, Arso, Senggi, Web, Skanto, Arso Timur, Towe"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":179,"raw_title":"915.988175 Geografi Keerom"}]'::jsonb,
            179,
            'Begitu juga geografi Waris, Arso, Senggi, Web, Skanto, Arso Timur, Towe'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988181'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988181',
            'Geografi Asmat',
            NULL,
            '915.988181 Geografi Asmat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Agats, Atsj, Sawa Erma, Akat, Fayit, Pantai Kasuari, Suator, Suru-Suru, Kolf Braza, Unir Sirau, Joerat, Pulau Tiga,"},{"type":"note","text":"Jetsy, Der Koumur, Kopay, Safan, Sirets, Ayip, Betebamu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":179,"raw_title":"915.988181 Geografi Asmat"}]'::jsonb,
            179,
            'Begitu juga geografi Agats, Atsj, Sawa Erma, Akat, Fayit, Pantai Kasuari, Suator, Suru-Suru, Kolf Braza, Unir Sirau, Joerat, Pulau Tiga,
Jetsy, Der Koumur, Kopay, Safan, Sirets, Ayip, Betebamu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988182'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988182',
            'Geografi Yahukimo',
            NULL,
            '915.988182 Geografi Yahukimo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kurima, Anggruk, Ninia, Silimo, Samenage, Nalca, Dekai, Obio, Suru Suru, Wusama, Amuma, Musaik, Pasema,"},{"type":"note","text":"Hogio, Mugi, Soba, Werima, Tangma, Ukha, Panggema, Kosarek, Nipsan, Ubahak, Pronggoli, Walma, Yahuliambut, Hereapini, Ubalihi,"},{"type":"note","text":"Talambo, Puldama, Endomen, Kona, Dirwemna, Holuon, Lolat, Soloikma, Sela, Korupun, Langda, Bomela, Suntamon, Seredela,"},{"type":"note","text":"Sobaham, Kabianggama, Kwelemdua, Kwikma, Hilipuk, Duram, Yogosem, Kayo, Sumo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":179,"raw_title":"915.988182 Geografi Yahukimo"}]'::jsonb,
            179,
            'Begitu juga geografi Kurima, Anggruk, Ninia, Silimo, Samenage, Nalca, Dekai, Obio, Suru Suru, Wusama, Amuma, Musaik, Pasema,
Hogio, Mugi, Soba, Werima, Tangma, Ukha, Panggema, Kosarek, Nipsan, Ubahak, Pronggoli, Walma, Yahuliambut, Hereapini, Ubalihi,
Talambo, Puldama, Endomen, Kona, Dirwemna, Holuon, Lolat, Soloikma, Sela, Korupun, Langda, Bomela, Suntamon, Seredela,
Sobaham, Kabianggama, Kwelemdua, Kwikma, Hilipuk, Duram, Yogosem, Kayo, Sumo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988183'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988183',
            'Geografi Pegunungan Bintang',
            NULL,
            '915.988183 Geografi Pegunungan Bintang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Oksibil, Kiwirok, Okbibab, Iwur, Batom, Borme, Kiwirok Timur, Aboy, Pepera, Bime, Alemsom, Okbape, Kalomdol,"},{"type":"note","text":"Oksop, Serambakon, Ok Aom, Kawor, Awinbon, Tarup, Okhika, Oksamol, Oklip, Okbemtau, Oksebang, Okbab, Batani, Weime, Murkim,"},{"type":"note","text":"Mofinop, Jetfa, Teiraplu, Eipumek, Pamek, Nongme"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":180,"raw_title":"915.988183 Geografi Pegunungan Bintang"}]'::jsonb,
            180,
            'Begitu juga geografi Oksibil, Kiwirok, Okbibab, Iwur, Batom, Borme, Kiwirok Timur, Aboy, Pepera, Bime, Alemsom, Okbape, Kalomdol,
Oksop, Serambakon, Ok Aom, Kawor, Awinbon, Tarup, Okhika, Oksamol, Oklip, Okbemtau, Oksebang, Okbab, Batani, Weime, Murkim,
Mofinop, Jetfa, Teiraplu, Eipumek, Pamek, Nongme'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988191'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988191',
            'Geografi Boven Digoel',
            NULL,
            '915.988191 Geografi Boven Digoel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mandobo, Mindiptana, Waropko, Kouh, Jair, Bomakia, Kombut, Iniyandit, Arimop, Fofi, Ambatkwi, Manggelum,"},{"type":"note","text":"Firiwage, Yaniruma, Subur, Kombay, Ninati, Sesnuk, Ki, Kawagit"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":180,"raw_title":"915.988191 Geografi Boven Digoel"}]'::jsonb,
            180,
            'Begitu juga geografi Mandobo, Mindiptana, Waropko, Kouh, Jair, Bomakia, Kombut, Iniyandit, Arimop, Fofi, Ambatkwi, Manggelum,
Firiwage, Yaniruma, Subur, Kombay, Ninati, Sesnuk, Ki, Kawagit'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988192'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988192',
            'Geografi Mappi',
            NULL,
            '915.988192 Geografi Mappi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Obaa, Mambioman Bapai, Citak- Mitak, Edera, Haju, Assue, Kaibar, Passue, Minyamur, Venaha, Syahcame,"},{"type":"note","text":"Yakomi, Bamgi, Passue Bawah, Ti Zain"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":180,"raw_title":"915.988192 Geografi Mappi"}]'::jsonb,
            180,
            'Begitu juga geografi Obaa, Mambioman Bapai, Citak- Mitak, Edera, Haju, Assue, Kaibar, Passue, Minyamur, Venaha, Syahcame,
Yakomi, Bamgi, Passue Bawah, Ti Zain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988193'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988193',
            'Geografi Merauke',
            NULL,
            '915.988193 Geografi Merauke',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Merauke, Muting, Okaba, Kimaam, Semangga, Tanah Miring, Jagebob, Sota, Ulilin, Elikobal, Kurik, Naukenjerai,"},{"type":"note","text":"Animha, Malind, Tubang, Ngguti, Kaptel, Tabonji, Waan, Ilwayab"},{"type":"note","text":"Perjalanan Wisata di Provinsi Papua"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":180,"raw_title":"915.988193 Geografi Merauke"}]'::jsonb,
            180,
            'Begitu juga geografi Merauke, Muting, Okaba, Kimaam, Semangga, Tanah Miring, Jagebob, Sota, Ulilin, Elikobal, Kurik, Naukenjerai,
Animha, Malind, Tubang, Ngguti, Kaptel, Tabonji, Waan, Ilwayab
Perjalanan Wisata di Provinsi Papua'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988304',
            'Perjalanan Wisata di Papua Barat',
            NULL,
            '915.988304 Perjalanan Wisata di Papua Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9883' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Papua Barat mendapatkan notasi -9512 tempat wisata/pariwisata Bird''s Head Peninsula, tempat"},{"type":"note","text":"wisata/pariwisata kawasan Kepala Burung masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":188,"raw_title":"915.988304 Perjalanan Wisata di Papua Barat"}]'::jsonb,
            188,
            'Keterangan: dalam Tabel 2 DDC 23 Papua Barat mendapatkan notasi -9512 tempat wisata/pariwisata Bird''s Head Peninsula, tempat
wisata/pariwisata kawasan Kepala Burung masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988311',
            'Geografi Raja Ampat',
            NULL,
            '915.988311 Geografi Raja Ampat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Misool (Misool Utara), Waigeo Utara, Waigeo Selatan, Salawati Utara, Kepulauan Ayau, Misool Timur, Waigeo"},{"type":"note","text":"Barat, Waigeo Timur, Teluk Mayalibit, Kofiau, Meos Mansar, Selat Sagawin, Misool Selatan, Warwarbomi, Waigeo Barat, Kepulauan,"},{"type":"note","text":"Misool Barat, Kepulauan Sembilan, Kota Waisai, Tiplol Mayalibit, Batanta Utara, Salawati Barat, Salawati Tengah, Supnin, Ayau,"},{"type":"note","text":"Batanta Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":186,"raw_title":"915.988311 Geografi Raja Ampat"}]'::jsonb,
            186,
            'Begitu juga geografi Misool (Misool Utara), Waigeo Utara, Waigeo Selatan, Salawati Utara, Kepulauan Ayau, Misool Timur, Waigeo
Barat, Waigeo Timur, Teluk Mayalibit, Kofiau, Meos Mansar, Selat Sagawin, Misool Selatan, Warwarbomi, Waigeo Barat, Kepulauan,
Misool Barat, Kepulauan Sembilan, Kota Waisai, Tiplol Mayalibit, Batanta Utara, Salawati Barat, Salawati Tengah, Supnin, Ayau,
Batanta Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988312',
            'Geografi Kabupaten Sorong',
            NULL,
            '915.988312 Geografi Kabupaten Sorong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Makbon, Beraur, Salawati, Seget, Aimas, Klamono, Sayosa, Segun, Mayamuk, Salawati Selatan, Klabot, Klawak,"},{"type":"note","text":"Kwoor, Maudus, Mariat, Klayili, Klaso, Moisegen"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":186,"raw_title":"915.988312 Geografi Kabupaten Sorong"}]'::jsonb,
            186,
            'Begitu juga geografi Makbon, Beraur, Salawati, Seget, Aimas, Klamono, Sayosa, Segun, Mayamuk, Salawati Selatan, Klabot, Klawak,
Kwoor, Maudus, Mariat, Klayili, Klaso, Moisegen'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988313'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988313',
            'Geografi Kota Sorong',
            NULL,
            '915.988313 Geografi Kota Sorong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sorong, Sorong Timur, Sorong Barat, Sorong Kepulauan, Sorong Utara, Sorong Manoi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":186,"raw_title":"915.988313 Geografi Kota Sorong"}]'::jsonb,
            186,
            'Begitu juga geografi Sorong, Sorong Timur, Sorong Barat, Sorong Kepulauan, Sorong Utara, Sorong Manoi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988314'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988314',
            'Geografi Tambraw',
            NULL,
            '915.988314 Geografi Tambraw',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Fef, Miyah, Yembun, Kwoor, Sausapor, Abun, Syujak, Moraid, Kebar, Amberbaken, Senopi, Mubrani"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":186,"raw_title":"915.988314 Geografi Tambraw"}]'::jsonb,
            186,
            'Begitu juga geografi Fef, Miyah, Yembun, Kwoor, Sausapor, Abun, Syujak, Moraid, Kebar, Amberbaken, Senopi, Mubrani'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988315'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988315',
            'Geografi Maybrat',
            NULL,
            '915.988315 Geografi Maybrat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Aifat, Aifat Utara, Aifat Timur, Aifat Selatan, Aitinyo Barat, Aitinyo, Aitinyo Utara, Ayamaru, Ayamaru Utara, Ayamaru"},{"type":"note","text":"Timur, Mare, Aifat Timur Tengah, Aifat Timur Jauh, Aifat Timur Selatan, Ayamaru Jaya, Ayamaru Selatan Jaya, Ayamaru Timur Selatan,"},{"type":"note","text":"Ayamaru Utara Timur, Ayamaru Tengah, Ayamaru Barat, Aitinyo Tengah, Aitinyo Raya, Mare Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":187,"raw_title":"915.988315 Geografi Maybrat"}]'::jsonb,
            187,
            'Begitu juga geografi Aifat, Aifat Utara, Aifat Timur, Aifat Selatan, Aitinyo Barat, Aitinyo, Aitinyo Utara, Ayamaru, Ayamaru Utara, Ayamaru
Timur, Mare, Aifat Timur Tengah, Aifat Timur Jauh, Aifat Timur Selatan, Ayamaru Jaya, Ayamaru Selatan Jaya, Ayamaru Timur Selatan,
Ayamaru Utara Timur, Ayamaru Tengah, Ayamaru Barat, Aitinyo Tengah, Aitinyo Raya, Mare Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988316'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988316',
            'Geografi Sorong Selatan',
            NULL,
            '915.988316 Geografi Sorong Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Teminabuan, Inanwatan, Sawiat, Kokoda, Moswaren, Seremuk, Wayer, Kais, Konda, Matemani, Kokoda Utara,"},{"type":"note","text":"Saifi, Fokour"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":187,"raw_title":"915.988316 Geografi Sorong Selatan"}]'::jsonb,
            187,
            'Begitu juga geografi Teminabuan, Inanwatan, Sawiat, Kokoda, Moswaren, Seremuk, Wayer, Kais, Konda, Matemani, Kokoda Utara,
Saifi, Fokour'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988321',
            'Geografi Fakfak',
            NULL,
            '915.988321 Geografi Fakfak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Fakfak, Fakfak Barat, Fakfak Timur, Kokas, Fakfak Tengah, Karas, Bomberay, Kramongmongga, Teluk Patipi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":187,"raw_title":"915.988321 Geografi Fakfak"}]'::jsonb,
            187,
            'Begitu juga geografi Fakfak, Fakfak Barat, Fakfak Timur, Kokas, Fakfak Tengah, Karas, Bomberay, Kramongmongga, Teluk Patipi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988322',
            'Geografi Teluk Bintuni',
            NULL,
            '915.988322 Geografi Teluk Bintuni',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bintuni, Merdey, Babo, Aranday, Moskona Selatan, Moskona Utara, Wamesa, Fafurwar, Tembuni, Kuri, Manimeri,"},{"type":"note","text":"Tuhiba, Dataran Beimes, Sumuri, Kaitaro, Aroba, Masyeta, Biscoop, Tomu, Kamundan, Weriagar, Moskona Barat, Meyado, Moskona"},{"type":"note","text":"Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":187,"raw_title":"915.988322 Geografi Teluk Bintuni"}]'::jsonb,
            187,
            'Begitu juga geografi Bintuni, Merdey, Babo, Aranday, Moskona Selatan, Moskona Utara, Wamesa, Fafurwar, Tembuni, Kuri, Manimeri,
Tuhiba, Dataran Beimes, Sumuri, Kaitaro, Aroba, Masyeta, Biscoop, Tomu, Kamundan, Weriagar, Moskona Barat, Meyado, Moskona
Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988323',
            'Geografi Manokwari',
            NULL,
            '915.988323 Geografi Manokwari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Warmare, Prafi, Masni, Minyambouw, Manokwari Barat, Manokwari Timur, Manokwari Utara, Manokwari Selatan,"},{"type":"note","text":"Tanah Rubuh, Sidey, Hink"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":187,"raw_title":"915.988323 Geografi Manokwari"}]'::jsonb,
            187,
            'Begitu juga geografi Warmare, Prafi, Masni, Minyambouw, Manokwari Barat, Manokwari Timur, Manokwari Utara, Manokwari Selatan,
Tanah Rubuh, Sidey, Hink'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988324'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988324',
            'Geografi Manokwari Selatan',
            NULL,
            '915.988324 Geografi Manokwari Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Ransiki, Oransbari, Neney, Dataran Isim, Momi Waren, Tohota"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":187,"raw_title":"915.988324 Geografi Manokwari Selatan"}]'::jsonb,
            187,
            'Begitu juga geografi Ransiki, Oransbari, Neney, Dataran Isim, Momi Waren, Tohota'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988325'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988325',
            'Geografi Pegunungan Arfak',
            NULL,
            '915.988325 Geografi Pegunungan Arfak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Anggi, Anggi Gida, Membey, Sururey, Didohu, Taige, Catubouw, Testega"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":188,"raw_title":"915.988325 Geografi Pegunungan Arfak"}]'::jsonb,
            188,
            'Begitu juga geografi Anggi, Anggi Gida, Membey, Sururey, Didohu, Taige, Catubouw, Testega'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988331',
            'Geografi Kaimana',
            NULL,
            '915.988331 Geografi Kaimana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98833' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kaimana, Buruway, Teluk Arguni Atas, Teluk Etna, Kambrau, Teluk Arguni Bawah, Yamor"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":188,"raw_title":"915.988331 Geografi Kaimana"}]'::jsonb,
            188,
            'Begitu juga geografi Kaimana, Buruway, Teluk Arguni Atas, Teluk Etna, Kambrau, Teluk Arguni Bawah, Yamor'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988332',
            'Geografi Teluk Wondama',
            NULL,
            '915.988332 Geografi Teluk Wondama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98833' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Wasior, Windesi, Teluk Duairi, Wondiboy, Wamesa, Rumberpon, Naikere, Rasici, Kuri Wamesa, Roon, Roswar,"},{"type":"note","text":"Nikiwar, Soug Jaya"},{"type":"note","text":"Perjalanan Wisata di Papua Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":188,"raw_title":"915.988332 Geografi Teluk Wondama"}]'::jsonb,
            188,
            'Begitu juga geografi Wasior, Windesi, Teluk Duairi, Wondiboy, Wamesa, Rumberpon, Naikere, Rasici, Kuri Wamesa, Roon, Roswar,
Nikiwar, Soug Jaya
Perjalanan Wisata di Papua Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9811104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9811104',
            'Perjalanan Wisata di Aceh Besar dan sekitarnya',
            NULL,
            '915.9811104 Perjalanan Wisata di Aceh Besar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Banda Aceh, Sabang, Pidie, dan Pidie Jaya."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":5,"raw_title":"915.9811104 Perjalanan Wisata di Aceh Besar dan sekitarnya"}]'::jsonb,
            5,
            'Begitu juga tempat wisata/pariwisata Banda Aceh, Sabang, Pidie, dan Pidie Jaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9811204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9811204',
            'Perjalanan Wisata di Aceh Barat dan sekitarnya',
            NULL,
            '915.9811204 Perjalanan Wisata di Aceh Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Aceh Jaya, Simeuleu, dan Nagan Raya."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":6,"raw_title":"915.9811204 Perjalanan Wisata di Aceh Barat dan sekitarnya"}]'::jsonb,
            6,
            'Begitu juga tempat wisata/pariwisata Aceh Jaya, Simeuleu, dan Nagan Raya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9811304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9811304',
            'Perjalanan Wisata di Aceh Tengah dan sekitarnya',
            NULL,
            '915.9811304 Perjalanan Wisata di Aceh Tengah dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bener Meriah dan Gayo Lues."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":7,"raw_title":"915.9811304 Perjalanan Wisata di Aceh Tengah dan sekitarnya"}]'::jsonb,
            7,
            'Begitu juga tempat wisata/pariwisata Bener Meriah dan Gayo Lues.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9811404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9811404',
            'Perjalanan Wisata di Aceh Utara dan sekitarnya',
            NULL,
            '915.9811404 Perjalanan Wisata di Aceh Utara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98114' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lhokseumawe dan Bireuen."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":8,"raw_title":"915.9811404 Perjalanan Wisata di Aceh Utara dan sekitarnya"}]'::jsonb,
            8,
            'Begitu juga tempat wisata/pariwisata Lhokseumawe dan Bireuen.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9811504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9811504',
            'Perjalanan Wisata di Aceh Tenggara',
            NULL,
            '915.9811504 Perjalanan Wisata di Aceh Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98115' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lawe Alas, Lawe Sigala-Gala, Bambel, Babussalam, Badar, Babul Makmur, Darul Hasanah, Lawe"},{"type":"note","text":"Bulan, Bukit Tusam, Semadam, Babul Rahmah, Ketambe, Deleng Pokhkisen, Lawe Sumur, Tanoh Alas, Leuser."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":8,"raw_title":"915.9811504 Perjalanan Wisata di Aceh Tenggara"}]'::jsonb,
            8,
            'Begitu juga tempat wisata/pariwisata Lawe Alas, Lawe Sigala-Gala, Bambel, Babussalam, Badar, Babul Makmur, Darul Hasanah, Lawe
Bulan, Bukit Tusam, Semadam, Babul Rahmah, Ketambe, Deleng Pokhkisen, Lawe Sumur, Tanoh Alas, Leuser.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9811604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9811604',
            'Perjalanan Wisata di Aceh Selatan dan sekitarnya',
            NULL,
            '915.9811604 Perjalanan Wisata di Aceh Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98116' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Aceh Barat Daya, Aceh Singkil dan Subulussalam."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":8,"raw_title":"915.9811604 Perjalanan Wisata di Aceh Selatan dan sekitarnya"}]'::jsonb,
            8,
            'Begitu juga tempat wisata/pariwisata Aceh Barat Daya, Aceh Singkil dan Subulussalam.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9811704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9811704',
            'Perjalanan Wisata di Aceh Timur dan sekitarnya',
            NULL,
            '915.9811704 Perjalanan Wisata di Aceh Timur dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98117' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Langsa dan Aceh Tamiang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":9,"raw_title":"915.9811704 Perjalanan Wisata di Aceh Timur dan sekitarnya"}]'::jsonb,
            9,
            'Begitu juga tempat wisata/pariwisata Langsa dan Aceh Tamiang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9812104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9812104',
            'Perjalanan Wisata di Medan dan sekitarnya',
            NULL,
            '915.9812104 Perjalanan Wisata di Medan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Deli Serdang dan Serdang Bedagai."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":15,"raw_title":"915.9812104 Perjalanan Wisata di Medan dan sekitarnya"}]'::jsonb,
            15,
            'Begitu juga tempat wisata/pariwisata Deli Serdang dan Serdang Bedagai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9812204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9812204',
            'Perjalanan Wisata di Binjai dan Langkat',
            NULL,
            '915.9812204 Perjalanan Wisata di Binjai dan Langkat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98122' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":16,"raw_title":"915.9812204 Perjalanan Wisata di Binjai dan Langkat"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9812304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9812304',
            'Perjalanan Wisata di Pematangsiantar dan sekitarnya',
            NULL,
            '915.9812304 Perjalanan Wisata di Pematangsiantar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Asahan, Simalungun, Tebing Tinggi, Tanjung Balai, dan Batu Bara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":16,"raw_title":"915.9812304 Perjalanan Wisata di Pematangsiantar dan sekitarnya"}]'::jsonb,
            16,
            'Begitu juga tempat wisata/pariwisata Asahan, Simalungun, Tebing Tinggi, Tanjung Balai, dan Batu Bara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9812404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9812404',
            'Perjalanan Wisata di Tapanuli Tengah dan sekitarnya',
            NULL,
            '915.9812404 Perjalanan Wisata di Tapanuli Tengah dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tapanuli Utara, Tapanuli Selatan, Mandailing Natal, Sibolga, dan Humbang Hasundut"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":17,"raw_title":"915.9812404 Perjalanan Wisata di Tapanuli Tengah dan sekitarnya"}]'::jsonb,
            17,
            'Begitu juga tempat wisata/pariwisata Tapanuli Utara, Tapanuli Selatan, Mandailing Natal, Sibolga, dan Humbang Hasundut'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9812504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9812504',
            'Perjalanan Wisata di Samosir dan Toba Samosir',
            NULL,
            '915.9812504 Perjalanan Wisata di Samosir dan Toba Samosir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98125' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":18,"raw_title":"915.9812504 Perjalanan Wisata di Samosir dan Toba Samosir"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9812604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9812604',
            'Perjalanan Wisata di Labuhanbatu dan sekitarnya',
            NULL,
            '915.9812604 Perjalanan Wisata di Labuhanbatu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98126' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Labuhanbatu Selatan dan Labuhanbatu Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":19,"raw_title":"915.9812604 Perjalanan Wisata di Labuhanbatu dan sekitarnya"}]'::jsonb,
            19,
            'Begitu juga tempat wisata/pariwisata Labuhanbatu Selatan dan Labuhanbatu Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9812704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9812704',
            'Perjalanan Wisata di Padangsidempuan dan sekitarnya',
            NULL,
            '915.9812704 Perjalanan Wisata di Padangsidempuan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98127' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Padang Lawas dan Padang Lawas Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":19,"raw_title":"915.9812704 Perjalanan Wisata di Padangsidempuan dan sekitarnya"}]'::jsonb,
            19,
            'Begitu juga tempat wisata/pariwisata Padang Lawas dan Padang Lawas Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9812804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9812804',
            'Perjalanan Wisata di Dairi dan sekitarnya',
            NULL,
            '915.9812804 Perjalanan Wisata di Dairi dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pakpak Barat dan Karo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":20,"raw_title":"915.9812804 Perjalanan Wisata di Dairi dan sekitarnya"}]'::jsonb,
            20,
            'Begitu juga tempat wisata/pariwisata Pakpak Barat dan Karo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9812904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9812904',
            'Perjalanan Wisata di Nias dan sekitarnya',
            NULL,
            '915.9812904 Perjalanan Wisata di Nias dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Nias Utara, Nias Selatan, Nias Barat dan Gunung Sitoli"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":20,"raw_title":"915.9812904 Perjalanan Wisata di Nias dan sekitarnya"}]'::jsonb,
            20,
            'Begitu juga tempat wisata/pariwisata Nias Utara, Nias Selatan, Nias Barat dan Gunung Sitoli'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9813104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9813104',
            'Perjalanan Wisata di Pesisir Selatan',
            NULL,
            '915.9813104 Perjalanan Wisata di Pesisir Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98131' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pancung Soal, Ranah Pesisir, Lengayang, Batang Kapas, IV Jurai, Bayang, Koto XI Tarusan,"},{"type":"note","text":"Sutera, Linggo Sari Baganti, Lunang, Basa Ampek Balai Tapan, IV Nagari Bayang Utara, Airpura, Ranah Ampek Hulu Tapan, Silaut"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":25,"raw_title":"915.9813104 Perjalanan Wisata di Pesisir Selatan"}]'::jsonb,
            25,
            'Begitu juga tempat wisata/pariwisata Pancung Soal, Ranah Pesisir, Lengayang, Batang Kapas, IV Jurai, Bayang, Koto XI Tarusan,
Sutera, Linggo Sari Baganti, Lunang, Basa Ampek Balai Tapan, IV Nagari Bayang Utara, Airpura, Ranah Ampek Hulu Tapan, Silaut'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9813204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9813204',
            'Perjalanan Wisata di Kabupaten Solok dan sekitarnya',
            NULL,
            '915.9813204 Perjalanan Wisata di Kabupaten Solok dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Solok, Solok Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":25,"raw_title":"915.9813204 Perjalanan Wisata di Kabupaten Solok dan sekitarnya"}]'::jsonb,
            25,
            'Begitu juga tempat wisata/pariwisata Kota Solok, Solok Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9813304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9813304',
            'Perjalanan Wisata di Sijunjung dan sekitarnya',
            NULL,
            '915.9813304 Perjalanan Wisata di Sijunjung dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Dharmasraya dan Sawah Lunto"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":25,"raw_title":"915.9813304 Perjalanan Wisata di Sijunjung dan sekitarnya"}]'::jsonb,
            25,
            'Begitu juga tempat wisata/pariwisata Dharmasraya dan Sawah Lunto'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9813404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9813404',
            'Perjalanan Wisata di Tanah Datar dan Padang Panjang',
            NULL,
            '915.9813404 Perjalanan Wisata di Tanah Datar dan Padang Panjang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98134' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":26,"raw_title":"915.9813404 Perjalanan Wisata di Tanah Datar dan Padang Panjang"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9813504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9813504',
            'Perjalanan Wisata di Padang Pariaman dan sekitarnya',
            NULL,
            '915.9813504 Perjalanan Wisata di Padang Pariaman dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98135' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kepulauan Mentawai dan Pariaman"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":26,"raw_title":"915.9813504 Perjalanan Wisata di Padang Pariaman dan sekitarnya"}]'::jsonb,
            26,
            'Begitu juga tempat wisata/pariwisata Kepulauan Mentawai dan Pariaman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9813604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9813604',
            'Perjalanan Wisata di Pasaman dan Pasaman Barat',
            NULL,
            '915.9813604 Perjalanan Wisata di Pasaman dan Pasaman Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98136' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":27,"raw_title":"915.9813604 Perjalanan Wisata di Pasaman dan Pasaman Barat"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9813704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9813704',
            'Perjalanan Wisata di Padang',
            NULL,
            '915.9813704 Perjalanan Wisata di Padang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98137' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Padang Selatan, Padang Timur, Padang Barat, Padang Utara, Bungus Teluk Kabung, Lubuk"},{"type":"note","text":"Begalung, Lubuk Kilangan, Pauh, Kuranji, Nanggalo, Koto Tangah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":27,"raw_title":"915.9813704 Perjalanan Wisata di Padang"}]'::jsonb,
            27,
            'Begitu juga tempat wisata/pariwisata Padang Selatan, Padang Timur, Padang Barat, Padang Utara, Bungus Teluk Kabung, Lubuk
Begalung, Lubuk Kilangan, Pauh, Kuranji, Nanggalo, Koto Tangah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9813804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9813804',
            'Perjalanan Wisata di Bukittinggi dan Agam',
            NULL,
            '915.9813804 Perjalanan Wisata di Bukittinggi dan Agam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98138' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":27,"raw_title":"915.9813804 Perjalanan Wisata di Bukittinggi dan Agam"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9813904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9813904',
            'Perjalanan Wisata di Payakumbuh dan Limapuluh Kota',
            NULL,
            '915.9813904 Perjalanan Wisata di Payakumbuh dan Limapuluh Kota',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98139' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":27,"raw_title":"915.9813904 Perjalanan Wisata di Payakumbuh dan Limapuluh Kota"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9814104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9814104',
            'Perjalanan Wisata di Riau',
            NULL,
            '915.9814104 Perjalanan Wisata di Riau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814"},{"type":"note","text":"tempat wisata/pariwisata Riau masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk tempat wisata/pariwisata Kepulauan Riau saja; kelaskan di 915.9814304"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":31,"raw_title":"915.9814104 Perjalanan Wisata di Riau"}]'::jsonb,
            31,
            'Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814
tempat wisata/pariwisata Riau masuk ke kelas ini
Jangan digunakan untuk tempat wisata/pariwisata Kepulauan Riau saja; kelaskan di 915.9814304'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9814111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9814111',
            'Geografi Pekanbaru',
            NULL,
            '915.9814111 Geografi Pekanbaru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981411' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sukajadi, Pekanbaru Kota, Sail, Lima Puluh, Senapelan, Rumbai, Bukit Raya, Tampan, Marpoyan Damai, Tenayan"},{"type":"note","text":"Raya, Payung Sekaki, Rumbai Pesisir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":28,"raw_title":"915.9814111 Geografi Pekanbaru"}]'::jsonb,
            28,
            'Begitu juga geografi Sukajadi, Pekanbaru Kota, Sail, Lima Puluh, Senapelan, Rumbai, Bukit Raya, Tampan, Marpoyan Damai, Tenayan
Raya, Payung Sekaki, Rumbai Pesisir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9814112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9814112',
            'Geografi Kampar',
            NULL,
            '915.9814112 Geografi Kampar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981411' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bangkinang, Kampar, Tambang, XIII Koto Kampar, Kuok, Siak Hulu, Kampar Kiri, Kampar Kiri Hilir, Kampar Kiri"},{"type":"note","text":"Hulu, Tapung, Tapung Hilir, Tapung Hulu, Salo, Rumbio Jaya, Bangkinang Seberang, Perhentian Raja, Kampar Timur, Kampar Utara,"},{"type":"note","text":"Kampar Kiri Tengah, Gunung Sahilan, Koto Kampar Hulu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":28,"raw_title":"915.9814112 Geografi Kampar"}]'::jsonb,
            28,
            'Begitu juga geografi Bangkinang, Kampar, Tambang, XIII Koto Kampar, Kuok, Siak Hulu, Kampar Kiri, Kampar Kiri Hilir, Kampar Kiri
Hulu, Tapung, Tapung Hilir, Tapung Hulu, Salo, Rumbio Jaya, Bangkinang Seberang, Perhentian Raja, Kampar Timur, Kampar Utara,
Kampar Kiri Tengah, Gunung Sahilan, Koto Kampar Hulu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9814121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9814121',
            'Geografi Pelalawan',
            NULL,
            '915.9814121 Geografi Pelalawan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981412' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Ukui, Pangkalan Kerinci, Pangkalan Kuras, Pangkalan Lesung, Langgam, Pelalawan, Kerumutan, Bunut, Teluk"},{"type":"note","text":"Meranti, Kuala Kampar, Bandar Sei Kijang, Bandar Petalangan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":29,"raw_title":"915.9814121 Geografi Pelalawan"}]'::jsonb,
            29,
            'Begitu juga geografi Ukui, Pangkalan Kerinci, Pangkalan Kuras, Pangkalan Lesung, Langgam, Pelalawan, Kerumutan, Bunut, Teluk
Meranti, Kuala Kampar, Bandar Sei Kijang, Bandar Petalangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9814122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9814122',
            'Geografi Siak',
            NULL,
            '915.9814122 Geografi Siak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981412' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Siak, Sungai Apit, Minas, Tualang, Sungai Mandau, Dayun, Kerinci Kanan, Bunga Raya, Koto Gasib, Kandis,"},{"type":"note","text":"Lubuk Dalam, Sabak Auh, Mempura, Pusako"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":29,"raw_title":"915.9814122 Geografi Siak"}]'::jsonb,
            29,
            'Begitu juga geografi Siak, Sungai Apit, Minas, Tualang, Sungai Mandau, Dayun, Kerinci Kanan, Bunga Raya, Koto Gasib, Kandis,
Lubuk Dalam, Sabak Auh, Mempura, Pusako'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9814131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9814131',
            'Geografi Bengkalis',
            NULL,
            '915.9814131 Geografi Bengkalis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981413' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bengkalis, Bantan, Bukit Batu, Mandau, Rupat, Rupat Utara, Siak Kecil, Pinggir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":29,"raw_title":"915.9814131 Geografi Bengkalis"}]'::jsonb,
            29,
            'Begitu juga geografi Bengkalis, Bantan, Bukit Batu, Mandau, Rupat, Rupat Utara, Siak Kecil, Pinggir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9814132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9814132',
            'Geografi Kepulauan Meranti',
            NULL,
            '915.9814132 Geografi Kepulauan Meranti',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981413' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tebing Tinggi, Rangsang Barat, Rangsang, Tebing Tinggi Barat, Merbau, Pulaumerbau, Tebing Tinggi Timur, Tasik"},{"type":"note","text":"Putri Puyu, Rangsang Pesisir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":29,"raw_title":"915.9814132 Geografi Kepulauan Meranti"}]'::jsonb,
            29,
            'Begitu juga geografi Tebing Tinggi, Rangsang Barat, Rangsang, Tebing Tinggi Barat, Merbau, Pulaumerbau, Tebing Tinggi Timur, Tasik
Putri Puyu, Rangsang Pesisir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9814151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9814151',
            'Geografi Indragiri Hulu',
            NULL,
            '915.9814151 Geografi Indragiri Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981415' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Rengat, Rengat Barat, Kelayang, Pasir Penyu, Peranap, Siberida, Batang Cenaku, Batang Gangsal, Lirik, Kuala"},{"type":"note","text":"Cenaku, Sungai Lala, Lubuk Batu Jaya, Rakit Kulim, Batang Peranap"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":30,"raw_title":"915.9814151 Geografi Indragiri Hulu"}]'::jsonb,
            30,
            'Begitu juga geografi Rengat, Rengat Barat, Kelayang, Pasir Penyu, Peranap, Siberida, Batang Cenaku, Batang Gangsal, Lirik, Kuala
Cenaku, Sungai Lala, Lubuk Batu Jaya, Rakit Kulim, Batang Peranap'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9814152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9814152',
            'Geografi Indragiri Hilir',
            NULL,
            '915.9814152 Geografi Indragiri Hilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981415' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Reteh, Enok, Kuala Indragiri, Tembilahan, Tempuling, Gaung Anak Serka, Mandah, Kateman, Keritang, Tanah"},{"type":"note","text":"Merah, Batang Tuaka, Gaung, Tembilahan Hulu, Kemuning, Pelangiran, Teluk Belengkong, Pulau Burung, Concong, Kempas, Sungai"},{"type":"note","text":"Batang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":30,"raw_title":"915.9814152 Geografi Indragiri Hilir"}]'::jsonb,
            30,
            'Begitu juga geografi Reteh, Enok, Kuala Indragiri, Tembilahan, Tempuling, Gaung Anak Serka, Mandah, Kateman, Keritang, Tanah
Merah, Batang Tuaka, Gaung, Tembilahan Hulu, Kemuning, Pelangiran, Teluk Belengkong, Pulau Burung, Concong, Kempas, Sungai
Batang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9814161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9814161',
            'Geografi Rokan Hilir',
            NULL,
            '915.9814161 Geografi Rokan Hilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981416' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kubu, Bangko, Tanah Putih, Rimba Melintang, Bagan Sinembah, Pasir Limau Kapas, Sinaboi, Pujud, Tanah Putih"},{"type":"note","text":"Tanjung Melawan, Bangko Pusako, Simpang Kanan, Batu Hampar, Rantau Kopar, Pekaitan, Kubu Babussalam"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":30,"raw_title":"915.9814161 Geografi Rokan Hilir"}]'::jsonb,
            30,
            'Begitu juga geografi Kubu, Bangko, Tanah Putih, Rimba Melintang, Bagan Sinembah, Pasir Limau Kapas, Sinaboi, Pujud, Tanah Putih
Tanjung Melawan, Bangko Pusako, Simpang Kanan, Batu Hampar, Rantau Kopar, Pekaitan, Kubu Babussalam'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9814162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9814162',
            'Geografi Rokan Hulu',
            NULL,
            '915.9814162 Geografi Rokan Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981416' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Ujung Batu, Rokan IV Koto, Rambah, Tambusai, Kepenuhan, Kunto Darussalam, Rambah Samo, Rambah Hilir,"},{"type":"note","text":"Tambusai Utara, Bangun Purba, Tandun, Kabun, Bonai Darussalam, Pagaran Tapah Darussalam, Kepenuhan Hulu, Pendalian IV Koto"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":30,"raw_title":"915.9814162 Geografi Rokan Hulu"}]'::jsonb,
            30,
            'Begitu juga geografi Ujung Batu, Rokan IV Koto, Rambah, Tambusai, Kepenuhan, Kunto Darussalam, Rambah Samo, Rambah Hilir,
Tambusai Utara, Bangun Purba, Tandun, Kabun, Bonai Darussalam, Pagaran Tapah Darussalam, Kepenuhan Hulu, Pendalian IV Koto'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9814304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9814304',
            'Perjalanan Wisata di Kepulauan Riau',
            NULL,
            '915.9814304 Perjalanan Wisata di Kepulauan Riau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Kepulauan Riau mendapatkan notasi -598192"},{"type":"note","text":"tempat wisata/pariwisata Kepulauan Riau masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":34,"raw_title":"915.9814304 Perjalanan Wisata di Kepulauan Riau"}]'::jsonb,
            34,
            'Keterangan: dalam Tabel 2 DDC 23 Kepulauan Riau mendapatkan notasi -598192
tempat wisata/pariwisata Kepulauan Riau masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9815104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9815104',
            'Perjalanan Wisata di Kerinci dan sekitarnya',
            NULL,
            '915.9815104 Perjalanan Wisata di Kerinci dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sungai Penuh dan Merangin"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":37,"raw_title":"915.9815104 Perjalanan Wisata di Kerinci dan sekitarnya"}]'::jsonb,
            37,
            'Begitu juga tempat wisata/pariwisata Sungai Penuh dan Merangin'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9815204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9815204',
            'Perjalanan Wisata di Sarolangun dan Batanghari',
            NULL,
            '915.9815204 Perjalanan Wisata di Sarolangun dan Batanghari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98152' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":38,"raw_title":"915.9815204 Perjalanan Wisata di Sarolangun dan Batanghari"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9815304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9815304',
            'Perjalanan Wisata di Bungo dan Tebo',
            NULL,
            '915.9815304 Perjalanan Wisata di Bungo dan Tebo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98153' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":38,"raw_title":"915.9815304 Perjalanan Wisata di Bungo dan Tebo"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9815404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9815404',
            'Perjalanan Wisata di Kota Jambi dan Muaro Jambi',
            NULL,
            '915.9815404 Perjalanan Wisata di Kota Jambi dan Muaro Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98154' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":39,"raw_title":"915.9815404 Perjalanan Wisata di Kota Jambi dan Muaro Jambi"}]'::jsonb,
            39,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9815504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9815504',
            'Perjalanan Wisata di Tanjung Jabung Barat dan Tanjung Jabung Timur',
            NULL,
            '915.9815504 Perjalanan Wisata di Tanjung Jabung Barat dan Tanjung Jabung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98155' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":39,"raw_title":"915.9815504 Perjalanan Wisata di Tanjung Jabung Barat dan Tanjung Jabung Timur"}]'::jsonb,
            39,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816104',
            'Perjalanan Wisata di Sumatera Selatan',
            NULL,
            '915.9816104 Perjalanan Wisata di Sumatera Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi -59816"},{"type":"note","text":"tempat wisata/pariwisata Sumatera Selatan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":43,"raw_title":"915.9816104 Perjalanan Wisata di Sumatera Selatan"}]'::jsonb,
            43,
            'Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi -59816
tempat wisata/pariwisata Sumatera Selatan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816111',
            'Geografi Ogan Komering Ulu',
            NULL,
            '915.9816111 Geografi Ogan Komering Ulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sosoh Buay Rayap, Pengandonan, Peninjauan, Baturaja Barat, Baturaja Timur, Ulu Ogan, Semidang Aji, Lubuk"},{"type":"note","text":"Batang, Lengkiti, Sinar Peninjauan, Lubuk Raja, Muara Jaya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":40,"raw_title":"915.9816111 Geografi Ogan Komering Ulu"}]'::jsonb,
            40,
            'Begitu juga geografi Sosoh Buay Rayap, Pengandonan, Peninjauan, Baturaja Barat, Baturaja Timur, Ulu Ogan, Semidang Aji, Lubuk
Batang, Lengkiti, Sinar Peninjauan, Lubuk Raja, Muara Jaya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816112',
            'Geografi Ogan Komering Ulu Timur',
            NULL,
            '915.9816112 Geografi Ogan Komering Ulu Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Martapura, Buay Madang, Belitang, Cempaka, Buay Pemuka Peliung, Madang Suku II, Madang Suku I,"},{"type":"note","text":"Semendawai Suku III, Belitang II, Belitang III, Bunga Mayang, Buay Madang Timur, Madang Suku III, Semendawai Barat, Semendawai"},{"type":"note","text":"Timur, Jayapura, Belitang Jaya, Belitang Madang Raya, Belitang Mulya, Buay Pemuka Bangsa Raja"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":40,"raw_title":"915.9816112 Geografi Ogan Komering Ulu Timur"}]'::jsonb,
            40,
            'Begitu juga geografi Martapura, Buay Madang, Belitang, Cempaka, Buay Pemuka Peliung, Madang Suku II, Madang Suku I,
Semendawai Suku III, Belitang II, Belitang III, Bunga Mayang, Buay Madang Timur, Madang Suku III, Semendawai Barat, Semendawai
Timur, Jayapura, Belitang Jaya, Belitang Madang Raya, Belitang Mulya, Buay Pemuka Bangsa Raja'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816113',
            'Geografi Ogan Komering Ulu Selatan',
            NULL,
            '915.9816113 Geografi Ogan Komering Ulu Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Muara Dua, Pulau Beringin, Banding Agung, Muara Dua Kisam, Simpang, Buay Sandang Aji, Buay Runjung,"},{"type":"note","text":"Mekakau Ilir, Buay Pemaca, Kisam Tinggi, Kisam Ilir, Buay Pematang Ribu Ranau Tengah, Warkuk Ranau Selatan, Runjung Agung,"},{"type":"note","text":"Sungai Are, Sindang Danau, Buana Pemaca, Tiga Dihaji, Buay Rawan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":40,"raw_title":"915.9816113 Geografi Ogan Komering Ulu Selatan"}]'::jsonb,
            40,
            'Begitu juga geografi Muara Dua, Pulau Beringin, Banding Agung, Muara Dua Kisam, Simpang, Buay Sandang Aji, Buay Runjung,
Mekakau Ilir, Buay Pemaca, Kisam Tinggi, Kisam Ilir, Buay Pematang Ribu Ranau Tengah, Warkuk Ranau Selatan, Runjung Agung,
Sungai Are, Sindang Danau, Buana Pemaca, Tiga Dihaji, Buay Rawan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816121',
            'Geografi Pagar Alam',
            NULL,
            '915.9816121 Geografi Pagar Alam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981612' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pagar Alam Utara, Pagar Alam Selatan, Dempo Utara, Dempo Selatan, Dempo Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":40,"raw_title":"915.9816121 Geografi Pagar Alam"}]'::jsonb,
            40,
            'Begitu juga geografi Pagar Alam Utara, Pagar Alam Selatan, Dempo Utara, Dempo Selatan, Dempo Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816122',
            'Geografi Lahat',
            NULL,
            '915.9816122 Geografi Lahat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981612' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tanjungsakti Pumu, Jarai, Kota Agung, Pulaupinang, Merapi Barat, Lahat, Pajar Bulan, Mulak Ulu, Kikim Selatan,"},{"type":"note","text":"Kikim Timur, Kikim Tengah, Kikim Barat, Pseksu, Gumay Talang, Pagar Gunung, Merapi Timur, Tanjung Sakti Pumi, Gumay Ulu, Merapi"},{"type":"note","text":"Selatan, Tanjungtebat, Muarapayang, Sukamerindu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":41,"raw_title":"915.9816122 Geografi Lahat"}]'::jsonb,
            41,
            'Begitu juga geografi Tanjungsakti Pumu, Jarai, Kota Agung, Pulaupinang, Merapi Barat, Lahat, Pajar Bulan, Mulak Ulu, Kikim Selatan,
Kikim Timur, Kikim Tengah, Kikim Barat, Pseksu, Gumay Talang, Pagar Gunung, Merapi Timur, Tanjung Sakti Pumi, Gumay Ulu, Merapi
Selatan, Tanjungtebat, Muarapayang, Sukamerindu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816123',
            'Geografi Empat Lawang',
            NULL,
            '915.9816123 Geografi Empat Lawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981612' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Muara Pinang, Pendopo, Ulu Musi, Tebing Tinggi, Lintang Kanan, Talang Padang, Pasemah Air Keruh, Sikap"},{"type":"note","text":"Dalam, Saling, Pendopo Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":41,"raw_title":"915.9816123 Geografi Empat Lawang"}]'::jsonb,
            41,
            'Begitu juga geografi Muara Pinang, Pendopo, Ulu Musi, Tebing Tinggi, Lintang Kanan, Talang Padang, Pasemah Air Keruh, Sikap
Dalam, Saling, Pendopo Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816131',
            'Geografi Lubuk Linggau',
            NULL,
            '915.9816131 Geografi Lubuk Linggau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lubuk Linggau Timur I, Lubuk Linggau Barat I, Lubuk Linggau Selatan I, Lubuk Linggau Utara I, Lubuk Linggau"},{"type":"note","text":"Timur II, Lubuk Linggau Barat II, Lubuk Linggau Selatan II, Lubuk Linggau Utara II"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":41,"raw_title":"915.9816131 Geografi Lubuk Linggau"}]'::jsonb,
            41,
            'Begitu juga geografi Lubuk Linggau Timur I, Lubuk Linggau Barat I, Lubuk Linggau Selatan I, Lubuk Linggau Utara I, Lubuk Linggau
Timur II, Lubuk Linggau Barat II, Lubuk Linggau Selatan II, Lubuk Linggau Utara II'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816132',
            'Geografi Musi Rawas',
            NULL,
            '915.9816132 Geografi Musi Rawas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tugumulyo, Muara Lakitan, Muara Kelingi, Jayaloka, Muara Beliti, BTL Ulu Terawas, Selangit, Megang Sakti,"},{"type":"note","text":"Purwodadi, BTS. Ulu, Tiang Pumpung Kepungut, Sumber Harta, Tuah Negeri, Suka Karya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":41,"raw_title":"915.9816132 Geografi Musi Rawas"}]'::jsonb,
            41,
            'Begitu juga geografi Tugumulyo, Muara Lakitan, Muara Kelingi, Jayaloka, Muara Beliti, BTL Ulu Terawas, Selangit, Megang Sakti,
Purwodadi, BTS. Ulu, Tiang Pumpung Kepungut, Sumber Harta, Tuah Negeri, Suka Karya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816133',
            'Geografi Musi Rawas Utara',
            NULL,
            '915.9816133 Geografi Musi Rawas Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Rupit, Karang Jaya, Ulu Rawas, Karang Dapo, Rawas Ulu, Nibung, Rawas Ilir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":41,"raw_title":"915.9816133 Geografi Musi Rawas Utara"}]'::jsonb,
            41,
            'Begitu juga geografi Rupit, Karang Jaya, Ulu Rawas, Karang Dapo, Rawas Ulu, Nibung, Rawas Ilir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816141',
            'Geografi Prabumulih',
            NULL,
            '915.9816141 Geografi Prabumulih',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Prabumulih Barat, Prabumulih Timur, Cambai, Rambang Kpk Tengah, Prabumulih Utara, Prabumulih Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":42,"raw_title":"915.9816141 Geografi Prabumulih"}]'::jsonb,
            42,
            'Begitu juga geografi Prabumulih Barat, Prabumulih Timur, Cambai, Rambang Kpk Tengah, Prabumulih Utara, Prabumulih Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816142',
            'Geografi Muara Enim',
            NULL,
            '915.9816142 Geografi Muara Enim',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tanjung Agung, Muara Enim, Rambang Dangku, Gunung Megang, Gelumbang, Lawang Kidul, Semende Darat"},{"type":"note","text":"Laut, Semende Darat Tengah, Semende Darat Ulu, Ujan Mas, Lubai, Rambang, Sungai Rotan, Lembak, Benakat, Kelekar, Muara"},{"type":"note","text":"Belida"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":42,"raw_title":"915.9816142 Geografi Muara Enim"}]'::jsonb,
            42,
            'Begitu juga geografi Tanjung Agung, Muara Enim, Rambang Dangku, Gunung Megang, Gelumbang, Lawang Kidul, Semende Darat
Laut, Semende Darat Tengah, Semende Darat Ulu, Ujan Mas, Lubai, Rambang, Sungai Rotan, Lembak, Benakat, Kelekar, Muara
Belida'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816143',
            'Geografi Penukal Abab Lematang Ilir',
            NULL,
            '915.9816143 Geografi Penukal Abab Lematang Ilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Talang Ubi, Penukal Utara, Penukal, Abab, Tanah Abang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":42,"raw_title":"915.9816143 Geografi Penukal Abab Lematang Ilir"}]'::jsonb,
            42,
            'Begitu juga geografi Talang Ubi, Penukal Utara, Penukal, Abab, Tanah Abang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816161',
            'Geografi Ogan Ilir',
            NULL,
            '915.9816161 Geografi Ogan Ilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981616' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Muara Kuang, Tanjung Batu, Tanjung Raja, Indralaya, Pemulutan, Rantau Alai, Indralaya Utara, Indralaya Selatan,"},{"type":"note","text":"Pemulutan Selatan, Pemulutan Barat, Rantau Panjang, Sungai Pinang, Kandis, Rambang Kuang, Lubuk Keliat, Payaraman"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":42,"raw_title":"915.9816161 Geografi Ogan Ilir"}]'::jsonb,
            42,
            'Begitu juga geografi Muara Kuang, Tanjung Batu, Tanjung Raja, Indralaya, Pemulutan, Rantau Alai, Indralaya Utara, Indralaya Selatan,
Pemulutan Selatan, Pemulutan Barat, Rantau Panjang, Sungai Pinang, Kandis, Rambang Kuang, Lubuk Keliat, Payaraman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816162',
            'Geografi Palembang',
            NULL,
            '915.9816162 Geografi Palembang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981616' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Ilir Barat II, Seberang Ulu I, Seberang Ulu II, Ilir Barat I, Ilir Timur I, Ilir Timur II, Sukarami, Sako, Kemuning,"},{"type":"note","text":"Kalidoni, Bukit Kecil, Gandus, Kertapati, Plaju, Alang-alang Lebar, Sematang Borang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":42,"raw_title":"915.9816162 Geografi Palembang"}]'::jsonb,
            42,
            'Begitu juga geografi Ilir Barat II, Seberang Ulu I, Seberang Ulu II, Ilir Barat I, Ilir Timur I, Ilir Timur II, Sukarami, Sako, Kemuning,
Kalidoni, Bukit Kecil, Gandus, Kertapati, Plaju, Alang-alang Lebar, Sematang Borang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816304',
            'Perjalanan Wisata di Kepulauan Bangka Belitung',
            NULL,
            '915.9816304 Perjalanan Wisata di Kepulauan Bangka Belitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98163' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Kepulauan Bangka Belitung mendapatkan notasi -598196"},{"type":"note","text":"tempat wisata/pariwisata Bangka saja atau tempat wisata/pariwisata Belitung saja masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":48,"raw_title":"915.9816304 Perjalanan Wisata di Kepulauan Bangka Belitung"}]'::jsonb,
            48,
            'Keterangan: dalam Tabel 2 DDC 23 Kepulauan Bangka Belitung mendapatkan notasi -598196
tempat wisata/pariwisata Bangka saja atau tempat wisata/pariwisata Belitung saja masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816311',
            'Geografi Pangkal Pinang',
            NULL,
            '915.9816311 Geografi Pangkal Pinang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bukitintan, Taman Sari, Pangkal Balam, Rangkui, Gerunggang, Gabek, Girimaya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":47,"raw_title":"915.9816311 Geografi Pangkal Pinang"}]'::jsonb,
            47,
            'Begitu juga geografi Bukitintan, Taman Sari, Pangkal Balam, Rangkui, Gerunggang, Gabek, Girimaya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816312',
            'Geografi Bangka',
            NULL,
            '915.9816312 Geografi Bangka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sungailiat, Belinyu, Merawang, Mendo Barat, Pemali, Bakam, Riau Silip, Puding Besar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":47,"raw_title":"915.9816312 Geografi Bangka"}]'::jsonb,
            47,
            'Begitu juga geografi Sungailiat, Belinyu, Merawang, Mendo Barat, Pemali, Bakam, Riau Silip, Puding Besar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816313'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816313',
            'Geografi Bangka Barat',
            NULL,
            '915.9816313 Geografi Bangka Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mentok, Simpang Teritip, Jebus, Kelapa, Tempilang, Parittiga"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":47,"raw_title":"915.9816313 Geografi Bangka Barat"}]'::jsonb,
            47,
            'Begitu juga geografi Mentok, Simpang Teritip, Jebus, Kelapa, Tempilang, Parittiga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816321',
            'Geografi Bangka Selatan',
            NULL,
            '915.9816321 Geografi Bangka Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Toboali, Lepar Pongok, Air Gegas, Simpang Rimba, Payung, Tukak Sadai, Pulaubesar, Kepulauan Pongok"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":47,"raw_title":"915.9816321 Geografi Bangka Selatan"}]'::jsonb,
            47,
            'Begitu juga geografi Toboali, Lepar Pongok, Air Gegas, Simpang Rimba, Payung, Tukak Sadai, Pulaubesar, Kepulauan Pongok'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816322',
            'Geografi Bangka Tengah',
            NULL,
            '915.9816322 Geografi Bangka Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Koba, Pangkalan Baru, Sungai Selan, Simpang Katis, Namang, Lubuk Besar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":47,"raw_title":"915.9816322 Geografi Bangka Tengah"}]'::jsonb,
            47,
            'Begitu juga geografi Koba, Pangkalan Baru, Sungai Selan, Simpang Katis, Namang, Lubuk Besar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816331',
            'Geografi Belitung',
            NULL,
            '915.9816331 Geografi Belitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tanjung Pandan, Membalong, Selat Nasik, Sijuk, Badau"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":47,"raw_title":"915.9816331 Geografi Belitung"}]'::jsonb,
            47,
            'Begitu juga geografi Tanjung Pandan, Membalong, Selat Nasik, Sijuk, Badau'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816332',
            'Geografi Belitung Timur',
            NULL,
            '915.9816332 Geografi Belitung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Manggar, Gantung, Dendang, Kelapa Kampit, Damar, Simpang Renggiang, Simpang Pesak"},{"type":"note","text":"Perjalanan Wisata di Kepulauan Bangka Belitung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":47,"raw_title":"915.9816332 Geografi Belitung Timur"}]'::jsonb,
            47,
            'Begitu juga geografi Manggar, Gantung, Dendang, Kelapa Kampit, Damar, Simpang Renggiang, Simpang Pesak
Perjalanan Wisata di Kepulauan Bangka Belitung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9817104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9817104',
            'Perjalanan Wisata di Bengkulu Utara dan sekitarnya',
            NULL,
            '915.9817104 Perjalanan Wisata di Bengkulu Utara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":51,"raw_title":"915.9817104 Perjalanan Wisata di Bengkulu Utara dan sekitarnya"}]'::jsonb,
            51,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9817204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9817204',
            'Perjalanan Wisata di Kaur dan sekitarnya',
            NULL,
            '915.9817204 Perjalanan Wisata di Kaur dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bengkulu Selatan dan Seluma"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":51,"raw_title":"915.9817204 Perjalanan Wisata di Kaur dan sekitarnya"}]'::jsonb,
            51,
            'Begitu juga tempat wisata/pariwisata Bengkulu Selatan dan Seluma'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9817304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9817304',
            'Perjalanan Wisata di Kota Bengkulu dan sekitarnya',
            NULL,
            '915.9817304 Perjalanan Wisata di Kota Bengkulu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kepahiang, Rejang Lebong, Lebong"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":52,"raw_title":"915.9817304 Perjalanan Wisata di Kota Bengkulu dan sekitarnya"}]'::jsonb,
            52,
            'Begitu juga tempat wisata/pariwisata Kepahiang, Rejang Lebong, Lebong'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9818104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9818104',
            'Perjalanan Wisata di Lampung Barat dan sekitarnya',
            NULL,
            '915.9818104 Perjalanan Wisata di Lampung Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tanggamus, Pringsewu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":55,"raw_title":"915.9818104 Perjalanan Wisata di Lampung Barat dan sekitarnya"}]'::jsonb,
            55,
            'Begitu juga tempat wisata/pariwisata Tanggamus, Pringsewu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9818204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9818204',
            'Perjalanan Wisata di Lampung Utara dan Way Kanan',
            NULL,
            '915.9818204 Perjalanan Wisata di Lampung Utara dan Way Kanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":56,"raw_title":"915.9818204 Perjalanan Wisata di Lampung Utara dan Way Kanan"}]'::jsonb,
            56,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9818304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9818304',
            'Perjalanan Wisata di Lampung Selatan dan sekitarnya',
            NULL,
            '915.9818304 Perjalanan Wisata di Lampung Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pesawaran, Bandar Lampung, dan Metro"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":56,"raw_title":"915.9818304 Perjalanan Wisata di Lampung Selatan dan sekitarnya"}]'::jsonb,
            56,
            'Begitu juga tempat wisata/pariwisata Pesawaran, Bandar Lampung, dan Metro'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9818404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9818404',
            'Perjalanan Wisata di Lampung Timur dan Lampung Tengah',
            NULL,
            '915.9818404 Perjalanan Wisata di Lampung Timur dan Lampung Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98184' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":57,"raw_title":"915.9818404 Perjalanan Wisata di Lampung Timur dan Lampung Tengah"}]'::jsonb,
            57,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9818504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9818504',
            'Perjalanan Wisata di Tulang Bawang dan sekitarnya',
            NULL,
            '915.9818504 Perjalanan Wisata di Tulang Bawang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98185' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tulang Bawang Barat dan Mesuji"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":57,"raw_title":"915.9818504 Perjalanan Wisata di Tulang Bawang dan sekitarnya"}]'::jsonb,
            57,
            'Begitu juga tempat wisata/pariwisata Tulang Bawang Barat dan Mesuji'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9822104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9822104',
            'Perjalanan Wisata di Jakarta Pusat',
            NULL,
            '915.9822104 Perjalanan Wisata di Jakarta Pusat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Gambir, Sawah Besar, Kemayoran, Senen, Cempaka Putih, Menteng, Tanah Abang, Johar Baru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":60,"raw_title":"915.9822104 Perjalanan Wisata di Jakarta Pusat"}]'::jsonb,
            60,
            'Begitu juga tempat wisata/pariwisata Gambir, Sawah Besar, Kemayoran, Senen, Cempaka Putih, Menteng, Tanah Abang, Johar Baru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9822204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9822204',
            'Perjalanan Wisata di Jakarta Utara',
            NULL,
            '915.9822204 Perjalanan Wisata di Jakarta Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Penjaringan, Tanjung Priok, Koja, Cilincing, Pademangan, Kelapa Gading"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":60,"raw_title":"915.9822204 Perjalanan Wisata di Jakarta Utara"}]'::jsonb,
            60,
            'Begitu juga tempat wisata/pariwisata Penjaringan, Tanjung Priok, Koja, Cilincing, Pademangan, Kelapa Gading'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9822304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9822304',
            'Perjalanan Wisata di Jakarta Barat',
            NULL,
            '915.9822304 Perjalanan Wisata di Jakarta Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98223' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Cengkareng, Grogol Petamburan, Taman Sari, Tambora, Kebon Jeruk, Kalideres, Pal Merah,"},{"type":"note","text":"Kembangan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":60,"raw_title":"915.9822304 Perjalanan Wisata di Jakarta Barat"}]'::jsonb,
            60,
            'Begitu juga tempat wisata/pariwisata Cengkareng, Grogol Petamburan, Taman Sari, Tambora, Kebon Jeruk, Kalideres, Pal Merah,
Kembangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9822404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9822404',
            'Perjalanan Wisata di Jakarta Selatan',
            NULL,
            '915.9822404 Perjalanan Wisata di Jakarta Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tebet, Setiabudi, Mampang Prapatan, Pasar Minggu, Kebayoran Lama, Cilandak, Kebayoran"},{"type":"note","text":"Baru, Pancoran, Jagakarsa, Pesanggrahan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":60,"raw_title":"915.9822404 Perjalanan Wisata di Jakarta Selatan"}]'::jsonb,
            60,
            'Begitu juga tempat wisata/pariwisata Tebet, Setiabudi, Mampang Prapatan, Pasar Minggu, Kebayoran Lama, Cilandak, Kebayoran
Baru, Pancoran, Jagakarsa, Pesanggrahan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9822504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9822504',
            'Perjalanan Wisata di Jakarta Timur',
            NULL,
            '915.9822504 Perjalanan Wisata di Jakarta Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98225' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Matraman, Pulogadung, Jatinegara, Kramatjati, Pasar Rebo, Cakung, Duren Sawit, Makasar,"},{"type":"note","text":"Ciracas, Cipayung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":60,"raw_title":"915.9822504 Perjalanan Wisata di Jakarta Timur"}]'::jsonb,
            60,
            'Begitu juga tempat wisata/pariwisata Matraman, Pulogadung, Jatinegara, Kramatjati, Pasar Rebo, Cakung, Duren Sawit, Makasar,
Ciracas, Cipayung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9822604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9822604',
            'Perjalanan Wisata di Kepulauan Seribu',
            NULL,
            '915.9822604 Perjalanan Wisata di Kepulauan Seribu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kepulauan Seribu Utara dan Kepulauan Seribu Selatan"},{"type":"note","text":"Geografi Banten"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":60,"raw_title":"915.9822604 Perjalanan Wisata di Kepulauan Seribu"}]'::jsonb,
            60,
            'Begitu juga tempat wisata/pariwisata Kepulauan Seribu Utara dan Kepulauan Seribu Selatan
Geografi Banten'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9823104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9823104',
            'Perjalanan Wisata di Pandeglang dan Lebak',
            NULL,
            '915.9823104 Perjalanan Wisata di Pandeglang dan Lebak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":62,"raw_title":"915.9823104 Perjalanan Wisata di Pandeglang dan Lebak"}]'::jsonb,
            62,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9823204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9823204',
            'Perjalanan Wisata di Kabupaten Tangerang dan sekitarnya',
            NULL,
            '915.9823204 Perjalanan Wisata di Kabupaten Tangerang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Tangerang dan Tangerang Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":62,"raw_title":"915.9823204 Perjalanan Wisata di Kabupaten Tangerang dan sekitarnya"}]'::jsonb,
            62,
            'Begitu juga tempat wisata/pariwisata Kota Tangerang dan Tangerang Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9823304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9823304',
            'Perjalanan Wisata di Serang dan sekitarnya',
            NULL,
            '915.9823304 Perjalanan Wisata di Serang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":63,"raw_title":"915.9823304 Perjalanan Wisata di Serang dan sekitarnya"}]'::jsonb,
            63,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9824104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9824104',
            'Perjalanan Wisata di Kabupaten Bogor dan sekitarnya',
            NULL,
            '915.9824104 Perjalanan Wisata di Kabupaten Bogor dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Bogor, Depok, Kabupaten Sukabumi, Kota Sukabumi, dan Cianjur."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":69,"raw_title":"915.9824104 Perjalanan Wisata di Kabupaten Bogor dan sekitarnya"}]'::jsonb,
            69,
            'Begitu juga tempat wisata/pariwisata Kota Bogor, Depok, Kabupaten Sukabumi, Kota Sukabumi, dan Cianjur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9824204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9824204',
            'Perjalanan Wisata di Kabupaten Bekasi dan sekitarnya',
            NULL,
            '915.9824204 Perjalanan Wisata di Kabupaten Bekasi dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Bekasi, Karawang, Purwakarta, dan Subang."},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Purwakarta, Campaka, Jatiluhur, Plered, Sukatani, Darangdan, Maniis, Tegalwaru, Wanayasa,"},{"type":"note","text":"Pasawahan, Bojong, Babakancikao, Bungursari, Cibatu, Sukasari, Pondoksalam, Kiarapedes."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":70,"raw_title":"915.9824204 Perjalanan Wisata di Kabupaten Bekasi dan sekitarnya"},{"file":"Kelas 915.98.pdf","page":71,"raw_title":"915.9824204 Perjalanan Wisata di Purwakarta"}]'::jsonb,
            70,
            'Begitu juga tempat wisata/pariwisata Kota Bekasi, Karawang, Purwakarta, dan Subang.
Begitu juga tempat wisata/pariwisata Purwakarta, Campaka, Jatiluhur, Plered, Sukatani, Darangdan, Maniis, Tegalwaru, Wanayasa,
Pasawahan, Bojong, Babakancikao, Bungursari, Cibatu, Sukasari, Pondoksalam, Kiarapedes.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [915.986512 … 915.9824204] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
