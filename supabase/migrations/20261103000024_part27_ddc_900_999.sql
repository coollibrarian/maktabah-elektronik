-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [959.86513 … 966.701] (Bagian 27 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86513'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86513',
            'Sejarah Lombok Tengah',
            NULL,
            '959.86513 Sejarah Lombok Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Praya, Jonggat, Batukliang, Pujut, Praya Barat, Praya Timur, Janapria, Pringgarata, Kopang, Praya Tengah, Praya"},{"type":"note","text":"Barat Daya, Batukliang Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":108,"raw_title":"959.86513 Sejarah Lombok Tengah"}]'::jsonb,
            108,
            'Begitu juga sejarah Praya, Jonggat, Batukliang, Pujut, Praya Barat, Praya Timur, Janapria, Pringgarata, Kopang, Praya Tengah, Praya
Barat Daya, Batukliang Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86514'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86514',
            'Sejarah Lombok Utara',
            NULL,
            '959.86514 Sejarah Lombok Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tanjung, Gangga, Kayangan, Bayan, Pemenang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":108,"raw_title":"959.86514 Sejarah Lombok Utara"}]'::jsonb,
            108,
            'Begitu juga sejarah Tanjung, Gangga, Kayangan, Bayan, Pemenang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86515'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86515',
            'Sejarah Lombok Timur',
            NULL,
            '959.86515 Sejarah Lombok Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Keruak, Sakra, Terara, Sikur, Masbagik, Sukamulia, Selong, Pringgabaya, Aikmel, Sambelia, Montong Gading,"},{"type":"note","text":"Pringgasela, Suralaga, Wanasaba, Sembalun, Suwela, Labuhan Haji, Sakra Timur, Sakra Barat, Jerowaru."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":108,"raw_title":"959.86515 Sejarah Lombok Timur"}]'::jsonb,
            108,
            'Begitu juga sejarah Keruak, Sakra, Terara, Sikur, Masbagik, Sukamulia, Selong, Pringgabaya, Aikmel, Sambelia, Montong Gading,
Pringgasela, Suralaga, Wanasaba, Sembalun, Suwela, Labuhan Haji, Sakra Timur, Sakra Barat, Jerowaru.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86521'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86521',
            'Sejarah Sumbawa',
            NULL,
            '959.86521 Sejarah Sumbawa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8652' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lunyuk, Alas, Utan, Batu Lanteh, Sumbawa, Moyo Hilir, Moyo Hulu, Ropang, Lape, Plampang, Empang, Alas Barat,"},{"type":"note","text":"Labuhan Badas, Labangka, Buer, Rhee, Unter Iwes, Moyo Utara, Maronge, Tarano, Lopok, Lenangguar, Orong Telu, Lantung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":108,"raw_title":"959.86521 Sejarah Sumbawa"}]'::jsonb,
            108,
            'Begitu juga sejarah Lunyuk, Alas, Utan, Batu Lanteh, Sumbawa, Moyo Hilir, Moyo Hulu, Ropang, Lape, Plampang, Empang, Alas Barat,
Labuhan Badas, Labangka, Buer, Rhee, Unter Iwes, Moyo Utara, Maronge, Tarano, Lopok, Lenangguar, Orong Telu, Lantung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86522'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86522',
            'Sejarah Sumbawa Barat',
            NULL,
            '959.86522 Sejarah Sumbawa Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8652' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Jereweh, Taliwang, Seteluk, Sekongkang, Brang Rea, Poto Tano, Brang Ene, Maluk."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":109,"raw_title":"959.86522 Sejarah Sumbawa Barat"}]'::jsonb,
            109,
            'Begitu juga sejarah Jereweh, Taliwang, Seteluk, Sekongkang, Brang Rea, Poto Tano, Brang Ene, Maluk.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86531'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86531',
            'Sejarah Dompu',
            NULL,
            '959.86531 Sejarah Dompu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8653' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Dompu, Kempo, Hu''u, Kilo, Woja, Pekat, Manggalewa, Pajo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":109,"raw_title":"959.86531 Sejarah Dompu"}]'::jsonb,
            109,
            'Begitu juga sejarah Dompu, Kempo, Hu''u, Kilo, Woja, Pekat, Manggalewa, Pajo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86532'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86532',
            'Sejarah Kota Bima',
            NULL,
            '959.86532 Sejarah Kota Bima',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8653' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Rasanae Barat, Rasanae Timur, Asakota, Raba, Mpunda."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":109,"raw_title":"959.86532 Sejarah Kota Bima"}]'::jsonb,
            109,
            'Begitu juga sejarah Rasanae Barat, Rasanae Timur, Asakota, Raba, Mpunda.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86533'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86533',
            'Sejarah Kabupaten Bima',
            NULL,
            '959.86533 Sejarah Kabupaten Bima',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8653' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Monta, Bolo, Woha, Belo, Wawo, Sape, Wera, Donggo, Sanggar, Ambalawi, Langgudu, Lambu, Madapangga,"},{"type":"note","text":"Tambora, Soromandi, Parado, Lambitu, Palibelo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Nusa Tenggara Timur"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":109,"raw_title":"959.86533 Sejarah Kabupaten Bima"}]'::jsonb,
            109,
            'Begitu juga sejarah Monta, Bolo, Woha, Belo, Wawo, Sape, Wera, Donggo, Sanggar, Ambalawi, Langgudu, Lambu, Madapangga,
Tambora, Soromandi, Parado, Lambitu, Palibelo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Nusa Tenggara Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86811',
            'Sejarah Sumba Barat',
            NULL,
            '959.86811 Sejarah Sumba Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tana Righu, Loli, Wanokaka, Lamboya, Kota Waikabubak, Laboya Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":110,"raw_title":"959.86811 Sejarah Sumba Barat"}]'::jsonb,
            110,
            'Begitu juga sejarah Tana Righu, Loli, Wanokaka, Lamboya, Kota Waikabubak, Laboya Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86812',
            'Sejarah Sumba Tengah',
            NULL,
            '959.86812 Sejarah Sumba Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Katiku Tana, Umbu Ratu Nggay Barat, Mamboro, Umbu Ratu Nggay, Katiku Tana Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":110,"raw_title":"959.86812 Sejarah Sumba Tengah"}]'::jsonb,
            110,
            'Begitu juga sejarah Katiku Tana, Umbu Ratu Nggay Barat, Mamboro, Umbu Ratu Nggay, Katiku Tana Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86813',
            'Sejarah Sumba Barat Daya',
            NULL,
            '959.86813 Sejarah Sumba Barat Daya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Loura, Wewewa Utara, Wewewa Timur, Wewewa Barat, Wewewa Selatan, Kodi Bangedo, Kodi, Kodi Utara, Kota"},{"type":"note","text":"Tambolaka, Wewewa Tengah, Kodi Balaghar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":110,"raw_title":"959.86813 Sejarah Sumba Barat Daya"}]'::jsonb,
            110,
            'Begitu juga sejarah Loura, Wewewa Utara, Wewewa Timur, Wewewa Barat, Wewewa Selatan, Kodi Bangedo, Kodi, Kodi Utara, Kota
Tambolaka, Wewewa Tengah, Kodi Balaghar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86814'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86814',
            'Sejarah Sumba Timur',
            NULL,
            '959.86814 Sejarah Sumba Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Waingapu, Haharu, Lewa, Nggaha Ori Angu, Tabundung, Pinu Pahar, Pandawai, Umalulu, Rindi, Pahunga"},{"type":"note","text":"Lodu, Wulla Waijelu, Paberiwai, Karera, Kahungu Eti, Matawai La Pawu, Kambera, Kambata Mapambuhang, Lewa Tidahu, Katala"},{"type":"note","text":"Hamu Lingu, Kanatang, Ngadu Ngala, Mahu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":110,"raw_title":"959.86814 Sejarah Sumba Timur"}]'::jsonb,
            110,
            'Begitu juga sejarah Kota Waingapu, Haharu, Lewa, Nggaha Ori Angu, Tabundung, Pinu Pahar, Pandawai, Umalulu, Rindi, Pahunga
Lodu, Wulla Waijelu, Paberiwai, Karera, Kahungu Eti, Matawai La Pawu, Kambera, Kambata Mapambuhang, Lewa Tidahu, Katala
Hamu Lingu, Kanatang, Ngadu Ngala, Mahu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86821',
            'Sejarah Manggarai',
            NULL,
            '959.86821 Sejarah Manggarai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8682' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Wae Rii, Ruteng, Satar Mese, Cibal, Reok, Langke Rembong, Satar Mese Barat, Rahong Utara, Lelak, Reok Barat,"},{"type":"note","text":"Cibal Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":111,"raw_title":"959.86821 Sejarah Manggarai"}]'::jsonb,
            111,
            'Begitu juga sejarah Wae Rii, Ruteng, Satar Mese, Cibal, Reok, Langke Rembong, Satar Mese Barat, Rahong Utara, Lelak, Reok Barat,
Cibal Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86822',
            'Sejarah Manggarai Barat',
            NULL,
            '959.86822 Sejarah Manggarai Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8682' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Macang Pacar, Kuwus, Lembor, Sano Nggoang, Komodo, Boleng, Welak, Ndoso, Lembor Selatan, Mbeliling."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":111,"raw_title":"959.86822 Sejarah Manggarai Barat"}]'::jsonb,
            111,
            'Begitu juga sejarah Macang Pacar, Kuwus, Lembor, Sano Nggoang, Komodo, Boleng, Welak, Ndoso, Lembor Selatan, Mbeliling.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86823',
            'Sejarah Manggarai Timur',
            NULL,
            '959.86823 Sejarah Manggarai Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8682' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Borong, Poco Ranaka, Lamba Leda, Sambi Rampas, Elar, Kota Komba, Rana Mese, Poco Ranaka Timur, Elar"},{"type":"note","text":"Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":111,"raw_title":"959.86823 Sejarah Manggarai Timur"}]'::jsonb,
            111,
            'Begitu juga sejarah Borong, Poco Ranaka, Lamba Leda, Sambi Rampas, Elar, Kota Komba, Rana Mese, Poco Ranaka Timur, Elar
Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86831',
            'Sejarah Ngada',
            NULL,
            '959.86831 Sejarah Ngada',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8683' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Aimere, Golewa, Bajawa, Soa, Riung, Jerebuu, Riung Barat, Bajawa Utara, Wolomeze, Golewa Selatan, Golewa"},{"type":"note","text":"Barat, Inerie."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":111,"raw_title":"959.86831 Sejarah Ngada"}]'::jsonb,
            111,
            'Begitu juga sejarah Aimere, Golewa, Bajawa, Soa, Riung, Jerebuu, Riung Barat, Bajawa Utara, Wolomeze, Golewa Selatan, Golewa
Barat, Inerie.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86832',
            'Sejarah Nagekeo',
            NULL,
            '959.86832 Sejarah Nagekeo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8683' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Aesesa, Nangaroro, Boawae, Mauponggo, Wolowae, Keo Tengah, Aesesa Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":111,"raw_title":"959.86832 Sejarah Nagekeo"}]'::jsonb,
            111,
            'Begitu juga sejarah Aesesa, Nangaroro, Boawae, Mauponggo, Wolowae, Keo Tengah, Aesesa Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86833',
            'Sejarah Ende',
            NULL,
            '959.86833 Sejarah Ende',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8683' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Nangapanda, Pulau Ende, Ende, Ende Selatan, Ndona, Detusoko, Wewaria, Wolowaru, Wolojita, Maurole,"},{"type":"note","text":"Maukaro, Lio Timur, Kota Baru, Kelimutu, Detukeli, Ndona Timur, Ndori, Ende Utara, Ende Tengah, Ende Timur, Lepembusu, Kelisoke."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":112,"raw_title":"959.86833 Sejarah Ende"}]'::jsonb,
            112,
            'Begitu juga sejarah Nangapanda, Pulau Ende, Ende, Ende Selatan, Ndona, Detusoko, Wewaria, Wolowaru, Wolojita, Maurole,
Maukaro, Lio Timur, Kota Baru, Kelimutu, Detukeli, Ndona Timur, Ndori, Ende Utara, Ende Tengah, Ende Timur, Lepembusu, Kelisoke.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86841',
            'Sejarah Sikka',
            NULL,
            '959.86841 Sejarah Sikka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8684' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Paga, Mego, Lela, Nita, Alok, Palue, Nelle, Talibura, Waigete, Kewapante, Bola, Magepanda, Waiblama, Alok Barat,"},{"type":"note","text":"Alok Timur, Koting, Tana Wawo, Hewokloang, Kangae, Doreng, Mapitara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":112,"raw_title":"959.86841 Sejarah Sikka"}]'::jsonb,
            112,
            'Begitu juga sejarah Paga, Mego, Lela, Nita, Alok, Palue, Nelle, Talibura, Waigete, Kewapante, Bola, Magepanda, Waiblama, Alok Barat,
Alok Timur, Koting, Tana Wawo, Hewokloang, Kangae, Doreng, Mapitara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86842',
            'Sejarah Flores Timur',
            NULL,
            '959.86842 Sejarah Flores Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8684' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Wulanggitang, Titehena, Larantuka, Ile Mandiri, Tanjung Bunga, Solor Barat, Solor Timur, Adonara Barat, Wotan"},{"type":"note","text":"Ulumando, Adonara Timur, Kelubagolit, Witihama, Ile Boleng, Demon Pagong, Lewolema, Ile Bura, Adonara, Adonara Tengah, Solor"},{"type":"note","text":"Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":112,"raw_title":"959.86842 Sejarah Flores Timur"}]'::jsonb,
            112,
            'Begitu juga sejarah Wulanggitang, Titehena, Larantuka, Ile Mandiri, Tanjung Bunga, Solor Barat, Solor Timur, Adonara Barat, Wotan
Ulumando, Adonara Timur, Kelubagolit, Witihama, Ile Boleng, Demon Pagong, Lewolema, Ile Bura, Adonara, Adonara Tengah, Solor
Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86851'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86851',
            'Sejarah Lembata',
            NULL,
            '959.86851 Sejarah Lembata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8685' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Naga Wutung, Atadei, Ile Ape, Lebatukan, Nubatukan, Omesuri, Buyasuri, Wulandoni, Ile Ape Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":112,"raw_title":"959.86851 Sejarah Lembata"}]'::jsonb,
            112,
            'Begitu juga sejarah Naga Wutung, Atadei, Ile Ape, Lebatukan, Nubatukan, Omesuri, Buyasuri, Wulandoni, Ile Ape Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86852',
            'Sejarah Alor',
            NULL,
            '959.86852 Sejarah Alor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8685' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Teluk Mutiara, Alor Barat Laut, Alor Barat Daya, Alor Selatan, Alor Timur, Pantar, Alor Tengah Utara, Alor Timur Laut,"},{"type":"note","text":"Pantar Barat, Kabola, Pulau Pura, Mataru, Pureman, Pantar Timur, Lembur, Pantar Tengah, Pantar Baru Laut."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":113,"raw_title":"959.86852 Sejarah Alor"}]'::jsonb,
            113,
            'Begitu juga sejarah Teluk Mutiara, Alor Barat Laut, Alor Barat Daya, Alor Selatan, Alor Timur, Pantar, Alor Tengah Utara, Alor Timur Laut,
Pantar Barat, Kabola, Pulau Pura, Mataru, Pureman, Pantar Timur, Lembur, Pantar Tengah, Pantar Baru Laut.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86861'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86861',
            'Sejarah Rote Ndao',
            NULL,
            '959.86861 Sejarah Rote Ndao',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Rote Barat Daya, Rote Barat Laut, Lobalain, Rote Tengah, Pantai Baru, Rote Timur, Rote Barat, Rote Selatan, Ndao"},{"type":"note","text":"Nuse, Landu Leko."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":113,"raw_title":"959.86861 Sejarah Rote Ndao"}]'::jsonb,
            113,
            'Begitu juga sejarah Rote Barat Daya, Rote Barat Laut, Lobalain, Rote Tengah, Pantai Baru, Rote Timur, Rote Barat, Rote Selatan, Ndao
Nuse, Landu Leko.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86862'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86862',
            'Sejarah Kabupaten Kupang',
            NULL,
            '959.86862 Sejarah Kabupaten Kupang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Semau, Kupang Barat, Kupang Timur, Sulamu, Kupang Tengah, Amarasi, Fatuleu, Takari, Amfoang Selatan,"},{"type":"note","text":"Amfoang Utara, Nekamese, Amarasi Barat, Amarasi Selatan, Amarasi Timur, Amabi Oefeto Timur, Amfoang Barat Daya, Amfoang Barat"},{"type":"note","text":"Laut, Semau Selatan, Taebenu, Amabi Oefeto, Amfoang Timur, Fatuleu Barat, Fatuleu Tengah, Amfoang Tengah."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":113,"raw_title":"959.86862 Sejarah Kabupaten Kupang"}]'::jsonb,
            113,
            'Begitu juga sejarah Semau, Kupang Barat, Kupang Timur, Sulamu, Kupang Tengah, Amarasi, Fatuleu, Takari, Amfoang Selatan,
Amfoang Utara, Nekamese, Amarasi Barat, Amarasi Selatan, Amarasi Timur, Amabi Oefeto Timur, Amfoang Barat Daya, Amfoang Barat
Laut, Semau Selatan, Taebenu, Amabi Oefeto, Amfoang Timur, Fatuleu Barat, Fatuleu Tengah, Amfoang Tengah.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86863'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86863',
            'Sejarah Kota Kupang',
            NULL,
            '959.86863 Sejarah Kota Kupang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Alak, Maulafa, Kelapa Lima, Oebobo, Kota Raja, Kota Lama."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":113,"raw_title":"959.86863 Sejarah Kota Kupang"}]'::jsonb,
            113,
            'Begitu juga sejarah Alak, Maulafa, Kelapa Lima, Oebobo, Kota Raja, Kota Lama.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86864'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86864',
            'Sejarah Sabu Raijua',
            NULL,
            '959.86864 Sejarah Sabu Raijua',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sabu Barat, Sabu Tengah, Sabu Timur, Sabu Liae, Hawu Mehara, Raijua."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":113,"raw_title":"959.86864 Sejarah Sabu Raijua"}]'::jsonb,
            113,
            'Begitu juga sejarah Sabu Barat, Sabu Tengah, Sabu Timur, Sabu Liae, Hawu Mehara, Raijua.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86871'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86871',
            'Sejarah Timor Tengah Selatan',
            NULL,
            '959.86871 Sejarah Timor Tengah Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Soe, Mollo Selatan, Mollo Utara, Amanuban Timur, Amanuban Tengah, Amanuban Selatan, Amanuba Barat,"},{"type":"note","text":"Amanatun Utara, KI''E, Kuanfatu, Fatumnasi, Polen, Batu Putih, Boking, Toianas, Nunkolo, Oenino, Kolbano, Kotolin, Kualin, Mollo"},{"type":"note","text":"Barat, Kok Baun, Noebana, Santian, Noebeba, Kuatnana, Fautmolo, Fatukopa, Mollo Tengah, Tobu, Numbena."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":114,"raw_title":"959.86871 Sejarah Timor Tengah Selatan"}]'::jsonb,
            114,
            'Begitu juga sejarah Kota Soe, Mollo Selatan, Mollo Utara, Amanuban Timur, Amanuban Tengah, Amanuban Selatan, Amanuba Barat,
Amanatun Utara, KI''E, Kuanfatu, Fatumnasi, Polen, Batu Putih, Boking, Toianas, Nunkolo, Oenino, Kolbano, Kotolin, Kualin, Mollo
Barat, Kok Baun, Noebana, Santian, Noebeba, Kuatnana, Fautmolo, Fatukopa, Mollo Tengah, Tobu, Numbena.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86872'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86872',
            'Sejarah Timor Tengah Utara',
            NULL,
            '959.86872 Sejarah Timor Tengah Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Miomafo Timur, Miomafo Barat, Biboki Selatan, Noemuti, Kota Kefamenanu, Biboki Utara, Biboki Anleu, Insana,"},{"type":"note","text":"Insana Utara, Noemuti Timur, Miomaffo Tengah, Musi, Mutis, Bikomi Selatan, Bikomi Tengah, Bikomi Nilulat, Bikomi Utara, Naibenu,"},{"type":"note","text":"Insana Fafinesu, Insana Barat, Insana Tengah, Biboki Tan Pah, Biboki Moenleu, Biboki Feotleu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":114,"raw_title":"959.86872 Sejarah Timor Tengah Utara"}]'::jsonb,
            114,
            'Begitu juga sejarah Miomafo Timur, Miomafo Barat, Biboki Selatan, Noemuti, Kota Kefamenanu, Biboki Utara, Biboki Anleu, Insana,
Insana Utara, Noemuti Timur, Miomaffo Tengah, Musi, Mutis, Bikomi Selatan, Bikomi Tengah, Bikomi Nilulat, Bikomi Utara, Naibenu,
Insana Fafinesu, Insana Barat, Insana Tengah, Biboki Tan Pah, Biboki Moenleu, Biboki Feotleu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86873'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86873',
            'Sejarah Belu',
            NULL,
            '959.86873 Sejarah Belu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lamaknen, Tasifeto Timur, Raihat, Tasifeto Barat, Kakuluk Mesak, Kota Atambua, Raimanuk, Laen Manen, Lasiolat,"},{"type":"note","text":"Lamaknen Selatan, Atambua Barat, Atambua Selatan, Nanaet Duabesi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":114,"raw_title":"959.86873 Sejarah Belu"}]'::jsonb,
            114,
            'Begitu juga sejarah Lamaknen, Tasifeto Timur, Raihat, Tasifeto Barat, Kakuluk Mesak, Kota Atambua, Raimanuk, Laen Manen, Lasiolat,
Lamaknen Selatan, Atambua Barat, Atambua Selatan, Nanaet Duabesi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86874'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86874',
            'Sejarah Malaka',
            NULL,
            '959.86874 Sejarah Malaka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Malaka Timur, Kobalimal, Malaka Tengah, Sasitamean, Malaka Barat, Reinhart, Wewiku, Weliman, Lo Kufeu, Botin"},{"type":"note","text":"Leo Bele, Kobalima Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Irian Barat"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":114,"raw_title":"959.86874 Sejarah Malaka"}]'::jsonb,
            114,
            'Begitu juga sejarah Malaka Timur, Kobalimal, Malaka Tengah, Sasitamean, Malaka Barat, Reinhart, Wewiku, Weliman, Lo Kufeu, Botin
Leo Bele, Kobalima Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Irian Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88111',
            'Sejarah Mimika',
            NULL,
            '959.88111 Sejarah Mimika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mimika Baru, Agimuga, Mimika Timur, Mimika Barat, Jita, Jila, Mimika Timur Jauh, Mimika Timur Tengah, Kuala"},{"type":"note","text":"Kencana, Tembagapura, Mimika Barat Jauh, Mimika Barat Tengah."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":115,"raw_title":"959.88111 Sejarah Mimika"}]'::jsonb,
            115,
            'Begitu juga sejarah Mimika Baru, Agimuga, Mimika Timur, Mimika Barat, Jita, Jila, Mimika Timur Jauh, Mimika Timur Tengah, Kuala
Kencana, Tembagapura, Mimika Barat Jauh, Mimika Barat Tengah.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88112',
            'Sejarah Nabire',
            NULL,
            '959.88112 Sejarah Nabire',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Nabire, Napan, Yaur, Uwapa, Wanggar, Siriwo, Makimi, Teluk Umar, Teluk Kimi, Yaro, Wapoga, Nabire Barat, Moora,"},{"type":"note","text":"Dipa, Menou."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":115,"raw_title":"959.88112 Sejarah Nabire"}]'::jsonb,
            115,
            'Begitu juga sejarah Nabire, Napan, Yaur, Uwapa, Wanggar, Siriwo, Makimi, Teluk Umar, Teluk Kimi, Yaro, Wapoga, Nabire Barat, Moora,
Dipa, Menou.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88113',
            'Sejarah Dogiyai',
            NULL,
            '959.88113 Sejarah Dogiyai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kamu, Mapia, Piyaiye, Kamu Utara, Sukikai Selatan, Mapia Barat, Kamu Selatan, Kamu Timur, Mapia Tengah,"},{"type":"note","text":"Dogiyai."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":116,"raw_title":"959.88113 Sejarah Dogiyai"}]'::jsonb,
            116,
            'Begitu juga sejarah Kamu, Mapia, Piyaiye, Kamu Utara, Sukikai Selatan, Mapia Barat, Kamu Selatan, Kamu Timur, Mapia Tengah,
Dogiyai.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88121',
            'Sejarah Paniai',
            NULL,
            '959.88121 Sejarah Paniai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Paniai Timur, Paniai Barat, Aradide, Bogabaida, Bibida, Dumadama, Siriwo, Kebo, Yatamo, Ekadide."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":116,"raw_title":"959.88121 Sejarah Paniai"}]'::jsonb,
            116,
            'Begitu juga sejarah Paniai Timur, Paniai Barat, Aradide, Bogabaida, Bibida, Dumadama, Siriwo, Kebo, Yatamo, Ekadide.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88122',
            'Sejarah Intan Jaya',
            NULL,
            '959.88122 Sejarah Intan Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sugapa, Homeyo, Wandai, Biandoga, Agisiga, Hitadipa."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":116,"raw_title":"959.88122 Sejarah Intan Jaya"}]'::jsonb,
            116,
            'Begitu juga sejarah Sugapa, Homeyo, Wandai, Biandoga, Agisiga, Hitadipa.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88123',
            'Sejarah Deiyai',
            NULL,
            '959.88123 Sejarah Deiyai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tigi, Tigi Timur, Bowobado, Tigi Barat, Kapiraya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":116,"raw_title":"959.88123 Sejarah Deiyai"}]'::jsonb,
            116,
            'Begitu juga sejarah Tigi, Tigi Timur, Bowobado, Tigi Barat, Kapiraya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88131',
            'Sejarah Biak Numfor',
            NULL,
            '959.88131 Sejarah Biak Numfor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Biak Kota, Biak Utara, Biak Timur, Numfor Barat, Numfor Timur, Biak Barat, Warsa, Padaido, Yendidori, Samofa,"},{"type":"note","text":"Yawosi, Andey, Swandiwe, Bruyadori, Orkeri, Poiru, Aimando Padaido, Oridek, Bondifuar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":116,"raw_title":"959.88131 Sejarah Biak Numfor"}]'::jsonb,
            116,
            'Begitu juga sejarah Biak Kota, Biak Utara, Biak Timur, Numfor Barat, Numfor Timur, Biak Barat, Warsa, Padaido, Yendidori, Samofa,
Yawosi, Andey, Swandiwe, Bruyadori, Orkeri, Poiru, Aimando Padaido, Oridek, Bondifuar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88132',
            'Sejarah Supiori',
            NULL,
            '959.88132 Sejarah Supiori',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Supiori Selatan, Supiori Utara, Supiori Timur, Kepulauan Aruri, Supiori Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":117,"raw_title":"959.88132 Sejarah Supiori"}]'::jsonb,
            117,
            'Begitu juga sejarah Supiori Selatan, Supiori Utara, Supiori Timur, Kepulauan Aruri, Supiori Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88141',
            'Sejarah Waropen',
            NULL,
            '959.88141 Sejarah Waropen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Waropen Bawah, Masirei, Risei Sayati, Urei Faisei, Inggerus, Kirihi, Oudate, Wapoga, Demba."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":117,"raw_title":"959.88141 Sejarah Waropen"}]'::jsonb,
            117,
            'Begitu juga sejarah Waropen Bawah, Masirei, Risei Sayati, Urei Faisei, Inggerus, Kirihi, Oudate, Wapoga, Demba.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88142',
            'Sejarah Kepulauan Yapen',
            NULL,
            '959.88142 Sejarah Kepulauan Yapen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Yapen Selatan, Yapen Barat, Yapen Timur, Angkaisera, Poom, Kosiwo, Yapen Utara, Raimbawi, Teluk Ampimoi,"},{"type":"note","text":"Kepulauan Ambai, Wonawa, Windesi, Pulau Kurudu, Pulau Yerui."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":117,"raw_title":"959.88142 Sejarah Kepulauan Yapen"}]'::jsonb,
            117,
            'Begitu juga sejarah Yapen Selatan, Yapen Barat, Yapen Timur, Angkaisera, Poom, Kosiwo, Yapen Utara, Raimbawi, Teluk Ampimoi,
Kepulauan Ambai, Wonawa, Windesi, Pulau Kurudu, Pulau Yerui.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88151',
            'Sejarah Puncak Jaya',
            NULL,
            '959.88151 Sejarah Puncak Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mulia, Ilu, Fawi, Mewoluk, Yamo, Jigonikme, Torere, Tingginambut."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":117,"raw_title":"959.88151 Sejarah Puncak Jaya"}]'::jsonb,
            117,
            'Begitu juga sejarah Mulia, Ilu, Fawi, Mewoluk, Yamo, Jigonikme, Torere, Tingginambut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88152',
            'Sejarah Puncak',
            NULL,
            '959.88152 Sejarah Puncak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Ilaga, Wangbe, Beoga, Doufo, Pogoma, Sinak, Agandugume, Gome."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":117,"raw_title":"959.88152 Sejarah Puncak"}]'::jsonb,
            117,
            'Begitu juga sejarah Ilaga, Wangbe, Beoga, Doufo, Pogoma, Sinak, Agandugume, Gome.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88153'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88153',
            'Sejarah Tolikara',
            NULL,
            '959.88153 Sejarah Tolikara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Karubaga, Bokondini, Kanggime, Kembu, Goyage, Wunim, Wina, Umagi, Panaga, Woniki, Kubu, Konda/Kondaga,"},{"type":"note","text":"Nelawi, Kuari, Bokoneri, Bewani, Komboneri, Nabunage, Gilubandu, Nunggawi, Gundagi, Numba, Timori, Dundu, Geya, Egiam,"},{"type":"note","text":"Poganeri, Kamboneri, Airgaram, Wari/Taiyeve II, Dow, Tagineri, Yuneri, Wakuwo, Gika, Telenggeme, Anawi, Wenam, Wugi, Danime,"},{"type":"note","text":"Tagime, Kai, Aweku, Bogonuk, Li Anogomma, Biuk, Yuko."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":118,"raw_title":"959.88153 Sejarah Tolikara"}]'::jsonb,
            118,
            'Begitu juga sejarah Karubaga, Bokondini, Kanggime, Kembu, Goyage, Wunim, Wina, Umagi, Panaga, Woniki, Kubu, Konda/Kondaga,
Nelawi, Kuari, Bokoneri, Bewani, Komboneri, Nabunage, Gilubandu, Nunggawi, Gundagi, Numba, Timori, Dundu, Geya, Egiam,
Poganeri, Kamboneri, Airgaram, Wari/Taiyeve II, Dow, Tagineri, Yuneri, Wakuwo, Gika, Telenggeme, Anawi, Wenam, Wugi, Danime,
Tagime, Kai, Aweku, Bogonuk, Li Anogomma, Biuk, Yuko.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88154'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88154',
            'Sejarah Lanny Jaya',
            NULL,
            '959.88154 Sejarah Lanny Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tiom, Pirime, Makki, Gamelia, Dimba, Melagineri, Balingga, Tiomneri, Kuyawage, Poga."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":118,"raw_title":"959.88154 Sejarah Lanny Jaya"}]'::jsonb,
            118,
            'Begitu juga sejarah Tiom, Pirime, Makki, Gamelia, Dimba, Melagineri, Balingga, Tiomneri, Kuyawage, Poga.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88161',
            'Sejarah Jayawijaya',
            NULL,
            '959.88161 Sejarah Jayawijaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Wamena, Kurulu, Asologaima, Hubikosi, Bolakme, Walelagama, Musatfak, Wolo, Asolokobal, Pelebaga, Yalengga,"},{"type":"note","text":"Trikora, Napua, Walaik, Wouma, Hubikiak, Ibele, Taelarek, Itlay Hisage, Siepkosi, Usilimo, Wita Waya, Libarek, Wadangku, Pisugi,"},{"type":"note","text":"Koragi, Tagime, Molagalome, Tagineri, Silo Karno Doga, Piramid, Muliama, Bugi, Bpiri, Welesi, Asotipo, Maima, Popugoba, Wame,"},{"type":"note","text":"Wesaput."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":118,"raw_title":"959.88161 Sejarah Jayawijaya"}]'::jsonb,
            118,
            'Begitu juga sejarah Wamena, Kurulu, Asologaima, Hubikosi, Bolakme, Walelagama, Musatfak, Wolo, Asolokobal, Pelebaga, Yalengga,
Trikora, Napua, Walaik, Wouma, Hubikiak, Ibele, Taelarek, Itlay Hisage, Siepkosi, Usilimo, Wita Waya, Libarek, Wadangku, Pisugi,
Koragi, Tagime, Molagalome, Tagineri, Silo Karno Doga, Piramid, Muliama, Bugi, Bpiri, Welesi, Asotipo, Maima, Popugoba, Wame,
Wesaput.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88162',
            'Sejarah Mamberano Tengah',
            NULL,
            '959.88162 Sejarah Mamberano Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kobagma, Kelila, Eragayam, Megambilis, Ilugwa."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":118,"raw_title":"959.88162 Sejarah Mamberano Tengah"}]'::jsonb,
            118,
            'Begitu juga sejarah Kobagma, Kelila, Eragayam, Megambilis, Ilugwa.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88163',
            'Sejarah Yalimo',
            NULL,
            '959.88163 Sejarah Yalimo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Elelim, Apalapsili, Abenaho, Benawa, Welarek."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":118,"raw_title":"959.88163 Sejarah Yalimo"}]'::jsonb,
            118,
            'Begitu juga sejarah Elelim, Apalapsili, Abenaho, Benawa, Welarek.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88164'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88164',
            'Sejarah Nduga',
            NULL,
            '959.88164 Sejarah Nduga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kenyam, Mapenduma, Yigi, Wosak, Geselma, Mugi, Mbuwa, Gearek, Koroptak, Kegayem, Paro, Mebarok,"},{"type":"note","text":"Yenggelo, Kilmid, Alama, Yal, Mam, Dai, Nirkuri, Inikgal, Iniye, Mbulmu Yalma, Mbua Tengah, Embetpen, Kora, Wusi, Pija, Moba,"},{"type":"note","text":"Wutpaga, Nenggeagin, Krepkuri, Pasir Putih."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":119,"raw_title":"959.88164 Sejarah Nduga"}]'::jsonb,
            119,
            'Begitu juga sejarah Kenyam, Mapenduma, Yigi, Wosak, Geselma, Mugi, Mbuwa, Gearek, Koroptak, Kegayem, Paro, Mebarok,
Yenggelo, Kilmid, Alama, Yal, Mam, Dai, Nirkuri, Inikgal, Iniye, Mbulmu Yalma, Mbua Tengah, Embetpen, Kora, Wusi, Pija, Moba,
Wutpaga, Nenggeagin, Krepkuri, Pasir Putih.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88171'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88171',
            'Sejarah Sarmi',
            NULL,
            '959.88171 Sejarah Sarmi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sarmi, Tor Atas, Pantai Barat, Pantai Timur, Bonggo, Apawer Hulu, Sarmi Selatan, Sarmi Timur, Pantai Timur Bagian"},{"type":"note","text":"Barat, Bonggo Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":119,"raw_title":"959.88171 Sejarah Sarmi"}]'::jsonb,
            119,
            'Begitu juga sejarah Sarmi, Tor Atas, Pantai Barat, Pantai Timur, Bonggo, Apawer Hulu, Sarmi Selatan, Sarmi Timur, Pantai Timur Bagian
Barat, Bonggo Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88172'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88172',
            'Sejarah Mamberano Raya',
            NULL,
            '959.88172 Sejarah Mamberano Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mamberamo Tengah, Mamberamo Hulu, Rufaer, Mamberamo Tengah Timur, Mamberamo Hilir, Waropen Atas,"},{"type":"note","text":"Benuki, Sawai."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":119,"raw_title":"959.88172 Sejarah Mamberano Raya"}]'::jsonb,
            119,
            'Begitu juga sejarah Mamberamo Tengah, Mamberamo Hulu, Rufaer, Mamberamo Tengah Timur, Mamberamo Hilir, Waropen Atas,
Benuki, Sawai.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88173'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88173',
            'Sejarah Kabupaten Jayapura',
            NULL,
            '959.88173 Sejarah Kabupaten Jayapura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sentani, Sentani Timur, Depapre, Sentani Barat, Kemtuk, Kemtuk Gresi, Nimboran, Nimbokrang, Unurun Guay,"},{"type":"note","text":"Demta, Kaureh, Ebungfa, Waibu, Nambluong, Yapsi, Airu, Raveni Rara, Gresi Selatan, Yokari."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":119,"raw_title":"959.88173 Sejarah Kabupaten Jayapura"}]'::jsonb,
            119,
            'Begitu juga sejarah Sentani, Sentani Timur, Depapre, Sentani Barat, Kemtuk, Kemtuk Gresi, Nimboran, Nimbokrang, Unurun Guay,
Demta, Kaureh, Ebungfa, Waibu, Nambluong, Yapsi, Airu, Raveni Rara, Gresi Selatan, Yokari.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88174'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88174',
            'Sejarah Kota Jayapura',
            NULL,
            '959.88174 Sejarah Kota Jayapura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Jayapura Utara, Jayapura Selatan, Abepura, Muara Tami, Heram."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":120,"raw_title":"959.88174 Sejarah Kota Jayapura"}]'::jsonb,
            120,
            'Begitu juga sejarah Jayapura Utara, Jayapura Selatan, Abepura, Muara Tami, Heram.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88175'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88175',
            'Sejarah Keerom',
            NULL,
            '959.88175 Sejarah Keerom',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Waris, Arso, Senggi, Web, Skanto, Arso Timur, Towe."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":120,"raw_title":"959.88175 Sejarah Keerom"}]'::jsonb,
            120,
            'Begitu juga sejarah Waris, Arso, Senggi, Web, Skanto, Arso Timur, Towe.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88181'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88181',
            'Sejarah Asmat',
            NULL,
            '959.88181 Sejarah Asmat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Agats, Atsj, Sawa Erma, Akat, Fayit, Pantai Kasuari, Suator, Suru-Suru, Kolf Braza, Unir Sirau, Joerat, Pulau Tiga,"},{"type":"note","text":"Jetsy, Der Koumur, Kopay, Safan, Sirets, Ayip, Betebamu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":120,"raw_title":"959.88181 Sejarah Asmat"}]'::jsonb,
            120,
            'Begitu juga sejarah Agats, Atsj, Sawa Erma, Akat, Fayit, Pantai Kasuari, Suator, Suru-Suru, Kolf Braza, Unir Sirau, Joerat, Pulau Tiga,
Jetsy, Der Koumur, Kopay, Safan, Sirets, Ayip, Betebamu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88182'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88182',
            'Sejarah Yahukimo',
            NULL,
            '959.88182 Sejarah Yahukimo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kurima, Anggruk, Ninia, Silimo, Samenage, Nalca, Dekai, Obio, Suru Suru, Wusama, Amuma, Musaik, Pasema,"},{"type":"note","text":"Hogio, Mugi, Soba, Werima, Tangma, Ukha, Panggema, Kosarek, Nipsan, Ubahak, Pronggoli, Walma, Yahuliambut, Hereapini, Ubalihi,"},{"type":"note","text":"Talambo, Puldama, Endomen, Kona, Dirwemna, Holuon, Lolat, Soloikma, Sela, Korupun, Langda, Bomela, Suntamon, Seredela,"},{"type":"note","text":"Sobaham, Kabianggama, Kwelemdua, Kwikma, Hilipuk, Duram, Yogosem, Kayo, Sumo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":120,"raw_title":"959.88182 Sejarah Yahukimo"}]'::jsonb,
            120,
            'Begitu juga sejarah Kurima, Anggruk, Ninia, Silimo, Samenage, Nalca, Dekai, Obio, Suru Suru, Wusama, Amuma, Musaik, Pasema,
Hogio, Mugi, Soba, Werima, Tangma, Ukha, Panggema, Kosarek, Nipsan, Ubahak, Pronggoli, Walma, Yahuliambut, Hereapini, Ubalihi,
Talambo, Puldama, Endomen, Kona, Dirwemna, Holuon, Lolat, Soloikma, Sela, Korupun, Langda, Bomela, Suntamon, Seredela,
Sobaham, Kabianggama, Kwelemdua, Kwikma, Hilipuk, Duram, Yogosem, Kayo, Sumo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88183'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88183',
            'Sejarah Pegunungan Bintang',
            NULL,
            '959.88183 Sejarah Pegunungan Bintang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Oksibil, Kiwirok, Okbibab, Iwur, Batom, Borme, Kiwirok Timur, Aboy, Pepera, Bime, Alemsom, Okbape, Kalomdol,"},{"type":"note","text":"Oksop, Serambakon, Ok Aom, Kawor, Awinbon, Tarup, Okhika, Oksamol, Oklip, Okbemtau, Oksebang, Okbab, Batani, Weime, Murkim,"},{"type":"note","text":"Mofinop, Jetfa, Teiraplu, Eipumek, Pamek, Nongme."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":120,"raw_title":"959.88183 Sejarah Pegunungan Bintang"}]'::jsonb,
            120,
            'Begitu juga sejarah Oksibil, Kiwirok, Okbibab, Iwur, Batom, Borme, Kiwirok Timur, Aboy, Pepera, Bime, Alemsom, Okbape, Kalomdol,
Oksop, Serambakon, Ok Aom, Kawor, Awinbon, Tarup, Okhika, Oksamol, Oklip, Okbemtau, Oksebang, Okbab, Batani, Weime, Murkim,
Mofinop, Jetfa, Teiraplu, Eipumek, Pamek, Nongme.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88191'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88191',
            'Boven Digoel',
            NULL,
            '959.88191 Boven Digoel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mandobo, Mindiptana, Waropko, Kouh, Jair, Bomakia, Kombut, Iniyandit, Arimop, Fofi, Ambatkwi, Manggelum,"},{"type":"note","text":"Firiwage, Yaniruma, Subur, Kombay, Ninati, Sesnuk, Ki, Kawagit."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":121,"raw_title":"959.88191 Boven Digoel"}]'::jsonb,
            121,
            'Begitu juga sejarah Mandobo, Mindiptana, Waropko, Kouh, Jair, Bomakia, Kombut, Iniyandit, Arimop, Fofi, Ambatkwi, Manggelum,
Firiwage, Yaniruma, Subur, Kombay, Ninati, Sesnuk, Ki, Kawagit.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88192'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88192',
            'Sejarah Mappi',
            NULL,
            '959.88192 Sejarah Mappi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Obaa, Mambioman Bapai, Citak- Mitak, Edera, Haju, Assue, Kaibar, Passue, Minyamur, Venaha, Syahcame,"},{"type":"note","text":"Yakomi, Bamgi, Passue Bawah, Ti Zain."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":121,"raw_title":"959.88192 Sejarah Mappi"}]'::jsonb,
            121,
            'Begitu juga sejarah Obaa, Mambioman Bapai, Citak- Mitak, Edera, Haju, Assue, Kaibar, Passue, Minyamur, Venaha, Syahcame,
Yakomi, Bamgi, Passue Bawah, Ti Zain.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88193'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88193',
            'Sejarah Merauke',
            NULL,
            '959.88193 Sejarah Merauke',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Merauke, Muting, Okaba, Kimaam, Semangga, Tanah Miring, Jagebob, Sota, Ulilin, Elikobal, Kurik, Naukenjerai,"},{"type":"note","text":"Animha, Malind, Tubang, Ngguti, Kaptel, Tabonji, Waan, Ilwayab."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Papua Barat"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":121,"raw_title":"959.88193 Sejarah Merauke"}]'::jsonb,
            121,
            'Begitu juga sejarah Merauke, Muting, Okaba, Kimaam, Semangga, Tanah Miring, Jagebob, Sota, Ulilin, Elikobal, Kurik, Naukenjerai,
Animha, Malind, Tubang, Ngguti, Kaptel, Tabonji, Waan, Ilwayab.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Papua Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88311',
            'Sejarah Raja Ampat',
            NULL,
            '959.88311 Sejarah Raja Ampat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Misool (Misool Utara), Waigeo Utara, Waigeo Selatan, Salawati Utara, Kepulauan Ayau, Misool Timur, Waigeo"},{"type":"note","text":"Barat, Waigeo Timur, Teluk Mayalibit, Kofiau, Meos Mansar, Selat Sagawin, Misool Selatan, Warwarbomi, Waigeo Barat, Kepulauan,"},{"type":"note","text":"Misool Barat, Kepulauan Sembilan, Kota Waisai, Tiplol Mayalibit, Batanta Utara, Salawati Barat, Salawati Tengah, Supnin, Ayau,"},{"type":"note","text":"Batanta Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":122,"raw_title":"959.88311 Sejarah Raja Ampat"}]'::jsonb,
            122,
            'Begitu juga sejarah Misool (Misool Utara), Waigeo Utara, Waigeo Selatan, Salawati Utara, Kepulauan Ayau, Misool Timur, Waigeo
Barat, Waigeo Timur, Teluk Mayalibit, Kofiau, Meos Mansar, Selat Sagawin, Misool Selatan, Warwarbomi, Waigeo Barat, Kepulauan,
Misool Barat, Kepulauan Sembilan, Kota Waisai, Tiplol Mayalibit, Batanta Utara, Salawati Barat, Salawati Tengah, Supnin, Ayau,
Batanta Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88312',
            'Sejarah Kabupaten Sorong',
            NULL,
            '959.88312 Sejarah Kabupaten Sorong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Makbon, Beraur, Salawati, Seget, Aimas, Klamono, Sayosa, Segun, Mayamuk, Salawati Selatan, Klabot, Klawak,"},{"type":"note","text":"Kwoor, Maudus, Mariat, Klayili, Klaso, Moisegen."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":122,"raw_title":"959.88312 Sejarah Kabupaten Sorong"}]'::jsonb,
            122,
            'Begitu juga sejarah Makbon, Beraur, Salawati, Seget, Aimas, Klamono, Sayosa, Segun, Mayamuk, Salawati Selatan, Klabot, Klawak,
Kwoor, Maudus, Mariat, Klayili, Klaso, Moisegen.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88313'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88313',
            'Sejarah Kota Sorong',
            NULL,
            '959.88313 Sejarah Kota Sorong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sorong, Sorong Timur, Sorong Barat, Sorong Kepulauan, Sorong Utara, Sorong Manoi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":122,"raw_title":"959.88313 Sejarah Kota Sorong"}]'::jsonb,
            122,
            'Begitu juga sejarah Sorong, Sorong Timur, Sorong Barat, Sorong Kepulauan, Sorong Utara, Sorong Manoi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88314'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88314',
            'Sejarah Tambraw',
            NULL,
            '959.88314 Sejarah Tambraw',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Fef, Miyah, Yembun, Kwoor, Sausapor, Abun, Syujak, Moraid, Kebar, Amberbaken, Senopi, Mubrani."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":122,"raw_title":"959.88314 Sejarah Tambraw"}]'::jsonb,
            122,
            'Begitu juga sejarah Fef, Miyah, Yembun, Kwoor, Sausapor, Abun, Syujak, Moraid, Kebar, Amberbaken, Senopi, Mubrani.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88315'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88315',
            'Sejarah Maybrat',
            NULL,
            '959.88315 Sejarah Maybrat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Aifat, Aifat Utara, Aifat Timur, Aifat Selatan, Aitinyo Barat, Aitinyo, Aitinyo Utara, Ayamaru, Ayamaru Utara, Ayamaru"},{"type":"note","text":"Timur, Mare, Aifat Timur Tengah, Aifat Timur Jauh, Aifat Timur Selatan, Ayamaru Jaya, Ayamaru Selatan Jaya, Ayamaru Timur Selatan,"},{"type":"note","text":"Ayamaru Utara Timur, Ayamaru Tengah, Ayamaru Barat, Aitinyo Tengah, Aitinyo Raya, Mare Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":122,"raw_title":"959.88315 Sejarah Maybrat"}]'::jsonb,
            122,
            'Begitu juga sejarah Aifat, Aifat Utara, Aifat Timur, Aifat Selatan, Aitinyo Barat, Aitinyo, Aitinyo Utara, Ayamaru, Ayamaru Utara, Ayamaru
Timur, Mare, Aifat Timur Tengah, Aifat Timur Jauh, Aifat Timur Selatan, Ayamaru Jaya, Ayamaru Selatan Jaya, Ayamaru Timur Selatan,
Ayamaru Utara Timur, Ayamaru Tengah, Ayamaru Barat, Aitinyo Tengah, Aitinyo Raya, Mare Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88316'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88316',
            'Sejarah Sorong Selatan',
            NULL,
            '959.88316 Sejarah Sorong Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Teminabuan, Inanwatan, Sawiat, Kokoda, Moswaren, Seremuk, Wayer, Kais, Konda, Matemani, Kokoda Utara,"},{"type":"note","text":"Saifi, Fokour."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":123,"raw_title":"959.88316 Sejarah Sorong Selatan"}]'::jsonb,
            123,
            'Begitu juga sejarah Teminabuan, Inanwatan, Sawiat, Kokoda, Moswaren, Seremuk, Wayer, Kais, Konda, Matemani, Kokoda Utara,
Saifi, Fokour.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88321',
            'Sejarah Fakfak',
            NULL,
            '959.88321 Sejarah Fakfak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Fakfak, Fakfak Barat, Fakfak Timur, Kokas, Fakfak Tengah, Karas, Bomberay, Kramongmongga, Teluk Patipi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":123,"raw_title":"959.88321 Sejarah Fakfak"}]'::jsonb,
            123,
            'Begitu juga sejarah Fakfak, Fakfak Barat, Fakfak Timur, Kokas, Fakfak Tengah, Karas, Bomberay, Kramongmongga, Teluk Patipi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88322',
            'Sejarah Teluk Bintuni',
            NULL,
            '959.88322 Sejarah Teluk Bintuni',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bintuni, Merdey, Babo, Aranday, Moskona Selatan, Moskona Utara, Wamesa, Fafurwar, Tembuni, Kuri, Manimeri,"},{"type":"note","text":"Tuhiba, Dataran Beimes, Sumuri, Kaitaro, Aroba, Masyeta, Biscoop, Tomu, Kamundan, Weriagar, Moskona Barat, Meyado, Moskona"},{"type":"note","text":"Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":123,"raw_title":"959.88322 Sejarah Teluk Bintuni"}]'::jsonb,
            123,
            'Begitu juga sejarah Bintuni, Merdey, Babo, Aranday, Moskona Selatan, Moskona Utara, Wamesa, Fafurwar, Tembuni, Kuri, Manimeri,
Tuhiba, Dataran Beimes, Sumuri, Kaitaro, Aroba, Masyeta, Biscoop, Tomu, Kamundan, Weriagar, Moskona Barat, Meyado, Moskona
Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88323',
            'Sejarah Manokwari',
            NULL,
            '959.88323 Sejarah Manokwari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Warmare, Prafi, Masni, Minyambouw, Manokwari Barat, Manokwari Timur, Manokwari Utara, Manokwari Selatan,"},{"type":"note","text":"Tanah Rubuh, Sidey, Hink."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":123,"raw_title":"959.88323 Sejarah Manokwari"}]'::jsonb,
            123,
            'Begitu juga sejarah Warmare, Prafi, Masni, Minyambouw, Manokwari Barat, Manokwari Timur, Manokwari Utara, Manokwari Selatan,
Tanah Rubuh, Sidey, Hink.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88324'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88324',
            'Sejarah Manokwari Selatan',
            NULL,
            '959.88324 Sejarah Manokwari Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Ransiki, Oransbari, Neney, Dataran Isim, Momi Waren, Tohota."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":123,"raw_title":"959.88324 Sejarah Manokwari Selatan"}]'::jsonb,
            123,
            'Begitu juga sejarah Ransiki, Oransbari, Neney, Dataran Isim, Momi Waren, Tohota.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88325'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88325',
            'Sejarah Pegunungan Arfak',
            NULL,
            '959.88325 Sejarah Pegunungan Arfak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Anggi, Anggi Gida, Membey, Sururey, Didohu, Taige, Catubouw, Testega."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":124,"raw_title":"959.88325 Sejarah Pegunungan Arfak"}]'::jsonb,
            124,
            'Begitu juga sejarah Anggi, Anggi Gida, Membey, Sururey, Didohu, Taige, Catubouw, Testega.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88331',
            'Sejarah Kaimana',
            NULL,
            '959.88331 Sejarah Kaimana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8833' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kaimana, Buruway, Teluk Arguni Atas, Teluk Etna, Kambrau, Teluk Arguni Bawah, Yamor."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":124,"raw_title":"959.88331 Sejarah Kaimana"}]'::jsonb,
            124,
            'Begitu juga sejarah Kaimana, Buruway, Teluk Arguni Atas, Teluk Etna, Kambrau, Teluk Arguni Bawah, Yamor.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.88332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.88332',
            'Sejarah Teluk Wondama',
            NULL,
            '959.88332 Sejarah Teluk Wondama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8833' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Wasior, Windesi, Teluk Duairi, Wondiboy, Wamesa, Rumberpon, Naikere, Rasici, Kuri Wamesa, Roon, Roswar,"},{"type":"note","text":"Nikiwar, Soug Jaya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":124,"raw_title":"959.88332 Sejarah Teluk Wondama"}]'::jsonb,
            124,
            'Begitu juga sejarah Wasior, Windesi, Teluk Duairi, Wondiboy, Wamesa, Rumberpon, Naikere, Rasici, Kuri Wamesa, Roon, Roswar,
Nikiwar, Soug Jaya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.814111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.814111',
            'Sejarah Pekanbaru',
            NULL,
            '959.814111 Sejarah Pekanbaru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81411' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sukajadi, Pekanbaru Kota, Sail, Lima Puluh, Senapelan, Rumbai, Bukit Raya, Tampan, Marpoyan Damai, Tenayan"},{"type":"note","text":"Raya, Payung Sekaki, Rumbai Pesisir."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":22,"raw_title":"959.814111 Sejarah Pekanbaru"}]'::jsonb,
            22,
            'Begitu juga sejarah Sukajadi, Pekanbaru Kota, Sail, Lima Puluh, Senapelan, Rumbai, Bukit Raya, Tampan, Marpoyan Damai, Tenayan
Raya, Payung Sekaki, Rumbai Pesisir.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.814112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.814112',
            'Sejarah Kampar',
            NULL,
            '959.814112 Sejarah Kampar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81411' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bangkinang, Kampar, Tambang, XIII Koto Kampar, Kuok, Siak Hulu, Kampar Kiri, Kampar Kiri Hilir, Kampar Kiri"},{"type":"note","text":"Hulu, Tapung, Tapung Hilir, Tapung Hulu, Salo, Rumbio Jaya, Bangkinang Seberang, Perhentian Raja, Kampar Timur, Kampar Utara,"},{"type":"note","text":"Kampar Kiri Tengah, Gunung Sahilan, Koto Kampar Hulu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":22,"raw_title":"959.814112 Sejarah Kampar"}]'::jsonb,
            22,
            'Begitu juga sejarah Bangkinang, Kampar, Tambang, XIII Koto Kampar, Kuok, Siak Hulu, Kampar Kiri, Kampar Kiri Hilir, Kampar Kiri
Hulu, Tapung, Tapung Hilir, Tapung Hulu, Salo, Rumbio Jaya, Bangkinang Seberang, Perhentian Raja, Kampar Timur, Kampar Utara,
Kampar Kiri Tengah, Gunung Sahilan, Koto Kampar Hulu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.814121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.814121',
            'Sejarah Pelalawan',
            NULL,
            '959.814121 Sejarah Pelalawan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81412' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Ukui, Pangkalan Kerinci, Pangkalan Kuras, Pangkalan Lesung, Langgam, Pelalawan, Kerumutan, Bunut, Teluk"},{"type":"note","text":"Meranti, Kuala Kampar, Bandar Sei Kijang, Bandar Petalangan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":22,"raw_title":"959.814121 Sejarah Pelalawan"}]'::jsonb,
            22,
            'Begitu juga sejarah Ukui, Pangkalan Kerinci, Pangkalan Kuras, Pangkalan Lesung, Langgam, Pelalawan, Kerumutan, Bunut, Teluk
Meranti, Kuala Kampar, Bandar Sei Kijang, Bandar Petalangan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.814122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.814122',
            'Sejarah Siak',
            NULL,
            '959.814122 Sejarah Siak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81412' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Siak, Sungai Apit, Minas, Tualang, Sungai Mandau, Dayun, Kerinci Kanan, Bunga Raya, Koto Gasib, Kandis, Lubuk"},{"type":"note","text":"Dalam, Sabak Auh, Mempura, Pusako."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":22,"raw_title":"959.814122 Sejarah Siak"}]'::jsonb,
            22,
            'Begitu juga sejarah Siak, Sungai Apit, Minas, Tualang, Sungai Mandau, Dayun, Kerinci Kanan, Bunga Raya, Koto Gasib, Kandis, Lubuk
Dalam, Sabak Auh, Mempura, Pusako.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.814131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.814131',
            'Sejarah Bengkalis',
            NULL,
            '959.814131 Sejarah Bengkalis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81413' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bengkalis, Bantan, Bukit Batu, Mandau, Rupat, Rupat Utara, Siak Kecil, Pinggir."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":23,"raw_title":"959.814131 Sejarah Bengkalis"}]'::jsonb,
            23,
            'Begitu juga sejarah Bengkalis, Bantan, Bukit Batu, Mandau, Rupat, Rupat Utara, Siak Kecil, Pinggir.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.814132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.814132',
            'Sejarah Kepulauan Meranti',
            NULL,
            '959.814132 Sejarah Kepulauan Meranti',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81413' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tebing Tinggi, Rangsang Barat, Rangsang, Tebing Tinggi Barat, Merbau, Pulaumerbau, Tebing Tinggi Timur, Tasik"},{"type":"note","text":"Putri Puyu, Rangsang Pesisir."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":23,"raw_title":"959.814132 Sejarah Kepulauan Meranti"}]'::jsonb,
            23,
            'Begitu juga sejarah Tebing Tinggi, Rangsang Barat, Rangsang, Tebing Tinggi Barat, Merbau, Pulaumerbau, Tebing Tinggi Timur, Tasik
Putri Puyu, Rangsang Pesisir.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.814151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.814151',
            'Sejarah Indragiri Hulu',
            NULL,
            '959.814151 Sejarah Indragiri Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81415' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Rengat, Rengat Barat, Kelayang, Pasir Penyu, Peranap, Siberida, Batang Cenaku, Batang Gangsal, Lirik, Kuala"},{"type":"note","text":"Cenaku, Sungai Lala, Lubuk Batu Jaya, Rakit Kulim, Batang Peranap."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":23,"raw_title":"959.814151 Sejarah Indragiri Hulu"}]'::jsonb,
            23,
            'Begitu juga sejarah Rengat, Rengat Barat, Kelayang, Pasir Penyu, Peranap, Siberida, Batang Cenaku, Batang Gangsal, Lirik, Kuala
Cenaku, Sungai Lala, Lubuk Batu Jaya, Rakit Kulim, Batang Peranap.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.814152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.814152',
            'Sejarah Indragiri Hilir',
            NULL,
            '959.814152 Sejarah Indragiri Hilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81415' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Reteh, Enok, Kuala Indragiri, Tembilahan, Tempuling, Gaung Anak Serka, Mandah, Kateman, Keritang, Tanah"},{"type":"note","text":"Merah, Batang Tuaka, Gaung, Tembilahan Hulu, Kemuning, Pelangiran, Teluk Belengkong, Pulau Burung, Concong, Kempas, Sungai"},{"type":"note","text":"Batang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":24,"raw_title":"959.814152 Sejarah Indragiri Hilir"}]'::jsonb,
            24,
            'Begitu juga sejarah Reteh, Enok, Kuala Indragiri, Tembilahan, Tempuling, Gaung Anak Serka, Mandah, Kateman, Keritang, Tanah
Merah, Batang Tuaka, Gaung, Tembilahan Hulu, Kemuning, Pelangiran, Teluk Belengkong, Pulau Burung, Concong, Kempas, Sungai
Batang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.814161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.814161',
            'Sejarah Rokan Hilir',
            NULL,
            '959.814161 Sejarah Rokan Hilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81416' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kubu, Bangko, Tanah Putih, Rimba Melintang, Bagan Sinembah, Pasir Limau Kapas, Sinaboi, Pujud, Tanah Putih"},{"type":"note","text":"Tanjung Melawan, Bangko Pusako, Simpang Kanan, Batu Hampar, Rantau Kopar, Pekaitan, Kubu Babussalam."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":24,"raw_title":"959.814161 Sejarah Rokan Hilir"}]'::jsonb,
            24,
            'Begitu juga sejarah Kubu, Bangko, Tanah Putih, Rimba Melintang, Bagan Sinembah, Pasir Limau Kapas, Sinaboi, Pujud, Tanah Putih
Tanjung Melawan, Bangko Pusako, Simpang Kanan, Batu Hampar, Rantau Kopar, Pekaitan, Kubu Babussalam.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.814162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.814162',
            'Sejarah Rokan Hulu',
            NULL,
            '959.814162 Sejarah Rokan Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81416' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Ujung Batu, Rokan IV Koto, Rambah, Tambusai, Kepenuhan, Kunto Darussalam, Rambah Samo, Rambah Hilir,"},{"type":"note","text":"Tambusai Utara, Bangun Purba, Tandun, Kabun, Bonai Darussalam, Pagaran Tapah Darussalam, Kepenuhan Hulu, Pendalian IV Koto."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":24,"raw_title":"959.814162 Sejarah Rokan Hulu"}]'::jsonb,
            24,
            'Begitu juga sejarah Ujung Batu, Rokan IV Koto, Rambah, Tambusai, Kepenuhan, Kunto Darussalam, Rambah Samo, Rambah Hilir,
Tambusai Utara, Bangun Purba, Tandun, Kabun, Bonai Darussalam, Pagaran Tapah Darussalam, Kepenuhan Hulu, Pendalian IV Koto.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816111',
            'Sejarah Ogan Komering Ulu',
            NULL,
            '959.816111 Sejarah Ogan Komering Ulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sosoh Buay Rayap, Pengandonan, Peninjauan, Baturaja Barat, Baturaja Timur, Ulu Ogan, Semidang Aji, Lubuk"},{"type":"note","text":"Batang, Lengkiti, Sinar Peninjauan, Lubuk Raja, Muara Jaya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":29,"raw_title":"959.816111 Sejarah Ogan Komering Ulu"}]'::jsonb,
            29,
            'Begitu juga sejarah Sosoh Buay Rayap, Pengandonan, Peninjauan, Baturaja Barat, Baturaja Timur, Ulu Ogan, Semidang Aji, Lubuk
Batang, Lengkiti, Sinar Peninjauan, Lubuk Raja, Muara Jaya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816112',
            'Sejarah Ogan Komering Ulu Timur',
            NULL,
            '959.816112 Sejarah Ogan Komering Ulu Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Martapura, Buay Madang, Belitang, Cempaka, Buay Pemuka Peliung, Madang Suku II, Madang Suku I,"},{"type":"note","text":"Semendawai Suku III, Belitang II, Belitang III, Bunga Mayang, Buay Madang Timur, Madang Suku III, Semendawai Barat, Semendawai"},{"type":"note","text":"Timur, Jayapura, Belitang Jaya, Belitang Madang Raya, Belitang Mulya, Buay Pemuka Bangsa Raja."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":29,"raw_title":"959.816112 Sejarah Ogan Komering Ulu Timur"}]'::jsonb,
            29,
            'Begitu juga sejarah Martapura, Buay Madang, Belitang, Cempaka, Buay Pemuka Peliung, Madang Suku II, Madang Suku I,
Semendawai Suku III, Belitang II, Belitang III, Bunga Mayang, Buay Madang Timur, Madang Suku III, Semendawai Barat, Semendawai
Timur, Jayapura, Belitang Jaya, Belitang Madang Raya, Belitang Mulya, Buay Pemuka Bangsa Raja.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816113',
            'Sejarah Ogan Komering Ulu Selatan',
            NULL,
            '959.816113 Sejarah Ogan Komering Ulu Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Muara Dua, Pulau Beringin, Banding Agung, Muara Dua Kisam, Simpang, Buay Sandang Aji, Buay Runjung,"},{"type":"note","text":"Mekakau Ilir, Buay Pemaca, Kisam Tinggi, Kisam Ilir, Buay Pematang Ribu Ranau Tengah, Warkuk Ranau Selatan, Runjung Agung,"},{"type":"note","text":"Sungai Are, Sindang Danau, Buana Pemaca, Tiga Dihaji, Buay Rawan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":29,"raw_title":"959.816113 Sejarah Ogan Komering Ulu Selatan"}]'::jsonb,
            29,
            'Begitu juga sejarah Muara Dua, Pulau Beringin, Banding Agung, Muara Dua Kisam, Simpang, Buay Sandang Aji, Buay Runjung,
Mekakau Ilir, Buay Pemaca, Kisam Tinggi, Kisam Ilir, Buay Pematang Ribu Ranau Tengah, Warkuk Ranau Selatan, Runjung Agung,
Sungai Are, Sindang Danau, Buana Pemaca, Tiga Dihaji, Buay Rawan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816121',
            'Sejarah Pagar Alam',
            NULL,
            '959.816121 Sejarah Pagar Alam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81612' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pagar Alam Utara, Pagar Alam Selatan, Dempo Utara, Dempo Selatan, Dempo Tengah."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":30,"raw_title":"959.816121 Sejarah Pagar Alam"}]'::jsonb,
            30,
            'Begitu juga sejarah Pagar Alam Utara, Pagar Alam Selatan, Dempo Utara, Dempo Selatan, Dempo Tengah.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816122',
            'Sejarah Lahat',
            NULL,
            '959.816122 Sejarah Lahat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81612' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tanjungsakti Pumu, Jarai, Kota Agung, Pulaupinang, Merapi Barat, Lahat, Pajar Bulan, Mulak Ulu, Kikim Selatan,"},{"type":"note","text":"Kikim Timur, Kikim Tengah, Kikim Barat, Pseksu, Gumay Talang, Pagar Gunung, Merapi Timur, Tanjung Sakti Pumi, Gumay Ulu, Merapi"},{"type":"note","text":"Selatan, Tanjungtebat, Muarapayang, Sukamerindu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":30,"raw_title":"959.816122 Sejarah Lahat"}]'::jsonb,
            30,
            'Begitu juga sejarah Tanjungsakti Pumu, Jarai, Kota Agung, Pulaupinang, Merapi Barat, Lahat, Pajar Bulan, Mulak Ulu, Kikim Selatan,
Kikim Timur, Kikim Tengah, Kikim Barat, Pseksu, Gumay Talang, Pagar Gunung, Merapi Timur, Tanjung Sakti Pumi, Gumay Ulu, Merapi
Selatan, Tanjungtebat, Muarapayang, Sukamerindu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816123',
            'Sejarah Empat Lawang',
            NULL,
            '959.816123 Sejarah Empat Lawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81612' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Muara Pinang, Pendopo, Ulu Musi, Tebing Tinggi, Lintang Kanan, Talang Padang, Pasemah Air Keruh, Sikap"},{"type":"note","text":"Dalam, Saling, Pendopo Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":30,"raw_title":"959.816123 Sejarah Empat Lawang"}]'::jsonb,
            30,
            'Begitu juga sejarah Muara Pinang, Pendopo, Ulu Musi, Tebing Tinggi, Lintang Kanan, Talang Padang, Pasemah Air Keruh, Sikap
Dalam, Saling, Pendopo Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816131',
            'Sejarah Lubuk Linggau',
            NULL,
            '959.816131 Sejarah Lubuk Linggau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lubuk Linggau Timur I, Lubuk Linggau Barat I, Lubuk Linggau Selatan I, Lubuk Linggau Utara I, Lubuk Linggau"},{"type":"note","text":"Timur II, Lubuk Linggau Barat II, Lubuk Linggau Selatan II, Lubuk Linggau Utara II."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":31,"raw_title":"959.816131 Sejarah Lubuk Linggau"}]'::jsonb,
            31,
            'Begitu juga sejarah Lubuk Linggau Timur I, Lubuk Linggau Barat I, Lubuk Linggau Selatan I, Lubuk Linggau Utara I, Lubuk Linggau
Timur II, Lubuk Linggau Barat II, Lubuk Linggau Selatan II, Lubuk Linggau Utara II.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816132',
            'Sejarah Musi Rawas',
            NULL,
            '959.816132 Sejarah Musi Rawas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tugumulyo, Muara Lakitan, Muara Kelingi, Jayaloka, Muara Beliti, BTL Ulu Terawas, Selangit, Megang Sakti,"},{"type":"note","text":"Purwodadi, BTS. Ulu, Tiang Pumpung Kepungut, Sumber Harta, Tuah Negeri, Suka Karya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":31,"raw_title":"959.816132 Sejarah Musi Rawas"}]'::jsonb,
            31,
            'Begitu juga sejarah Tugumulyo, Muara Lakitan, Muara Kelingi, Jayaloka, Muara Beliti, BTL Ulu Terawas, Selangit, Megang Sakti,
Purwodadi, BTS. Ulu, Tiang Pumpung Kepungut, Sumber Harta, Tuah Negeri, Suka Karya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816133',
            'Sejarah Musi Rawas Utara',
            NULL,
            '959.816133 Sejarah Musi Rawas Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Rupit, Karang Jaya, Ulu Rawas, Karang Dapo, Rawas Ulu, Nibung, Rawas Ilir."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":31,"raw_title":"959.816133 Sejarah Musi Rawas Utara"}]'::jsonb,
            31,
            'Begitu juga sejarah Rupit, Karang Jaya, Ulu Rawas, Karang Dapo, Rawas Ulu, Nibung, Rawas Ilir.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816141',
            'Sejarah Prabumulih',
            NULL,
            '959.816141 Sejarah Prabumulih',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Prabumulih Barat, Prabumulih Timur, Cambai, Rambang Kpk Tengah, Prabumulih Utara, Prabumulih Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":31,"raw_title":"959.816141 Sejarah Prabumulih"}]'::jsonb,
            31,
            'Begitu juga sejarah Prabumulih Barat, Prabumulih Timur, Cambai, Rambang Kpk Tengah, Prabumulih Utara, Prabumulih Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816142',
            'Sejarah Muara Enim',
            NULL,
            '959.816142 Sejarah Muara Enim',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tanjung Agung, Muara Enim, Rambang Dangku, Gunung Megang, Gelumbang, Lawang Kidul, Semende Darat"},{"type":"note","text":"Laut, Semende Darat Tengah, Semende Darat Ulu, Ujan Mas, Lubai, Rambang, Sungai Rotan, Lembak, Benakat, Kelekar, Muara"},{"type":"note","text":"Belida."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":31,"raw_title":"959.816142 Sejarah Muara Enim"}]'::jsonb,
            31,
            'Begitu juga sejarah Tanjung Agung, Muara Enim, Rambang Dangku, Gunung Megang, Gelumbang, Lawang Kidul, Semende Darat
Laut, Semende Darat Tengah, Semende Darat Ulu, Ujan Mas, Lubai, Rambang, Sungai Rotan, Lembak, Benakat, Kelekar, Muara
Belida.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816143',
            'Sejarah Penukal Abab Lematang Ilir',
            NULL,
            '959.816143 Sejarah Penukal Abab Lematang Ilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Talang Ubi, Penukal Utara, Penukal, Abab, Tanah Abang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":32,"raw_title":"959.816143 Sejarah Penukal Abab Lematang Ilir"}]'::jsonb,
            32,
            'Begitu juga sejarah Talang Ubi, Penukal Utara, Penukal, Abab, Tanah Abang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816161',
            'Sejarah Ogan Ilir',
            NULL,
            '959.816161 Sejarah Ogan Ilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81616' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Muara Kuang, Tanjung Batu, Tanjung Raja, Indralaya, Pemulutan, Rantau Alai, Indralaya Utara, Indralaya Selatan,"},{"type":"note","text":"Pemulutan Selatan, Pemulutan Barat, Rantau Panjang, Sungai Pinang, Kandis, Rambang Kuang, Lubuk Keliat, Payaraman."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":32,"raw_title":"959.816161 Sejarah Ogan Ilir"}]'::jsonb,
            32,
            'Begitu juga sejarah Muara Kuang, Tanjung Batu, Tanjung Raja, Indralaya, Pemulutan, Rantau Alai, Indralaya Utara, Indralaya Selatan,
Pemulutan Selatan, Pemulutan Barat, Rantau Panjang, Sungai Pinang, Kandis, Rambang Kuang, Lubuk Keliat, Payaraman.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816162',
            'Sejarah Palembang',
            NULL,
            '959.816162 Sejarah Palembang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81616' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Ilir Barat II, Seberang Ulu I, Seberang Ulu II, Ilir Barat I, Ilir Timur I, Ilir Timur II, Sukarami, Sako, Kemuning, Kalidoni,"},{"type":"note","text":"Bukit Kecil, Gandus, Kertapati, Plaju, Alang-alang Lebar, Sematang Borang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":32,"raw_title":"959.816162 Sejarah Palembang"}]'::jsonb,
            32,
            'Begitu juga sejarah Ilir Barat II, Seberang Ulu I, Seberang Ulu II, Ilir Barat I, Ilir Timur I, Ilir Timur II, Sukarami, Sako, Kemuning, Kalidoni,
Bukit Kecil, Gandus, Kertapati, Plaju, Alang-alang Lebar, Sematang Borang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816311',
            'Sejarah Pangkal Pinang',
            NULL,
            '959.816311 Sejarah Pangkal Pinang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bukitintan, Taman Sari, Pangkal Balam, Rangkui, Gerunggang, Gabek, Girimaya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":33,"raw_title":"959.816311 Sejarah Pangkal Pinang"}]'::jsonb,
            33,
            'Begitu juga sejarah Bukitintan, Taman Sari, Pangkal Balam, Rangkui, Gerunggang, Gabek, Girimaya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816312',
            'Sejarah Bangka',
            NULL,
            '959.816312 Sejarah Bangka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sungailiat, Belinyu, Merawang, Mendo Barat, Pemali, Bakam, Riau Silip, Puding Besar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":33,"raw_title":"959.816312 Sejarah Bangka"}]'::jsonb,
            33,
            'Begitu juga sejarah Sungailiat, Belinyu, Merawang, Mendo Barat, Pemali, Bakam, Riau Silip, Puding Besar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816313'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816313',
            'Sejarah Bangka Barat',
            NULL,
            '959.816313 Sejarah Bangka Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mentok, Simpang Teritip, Jebus, Kelapa, Tempilang, Parittiga."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":33,"raw_title":"959.816313 Sejarah Bangka Barat"}]'::jsonb,
            33,
            'Begitu juga sejarah Mentok, Simpang Teritip, Jebus, Kelapa, Tempilang, Parittiga.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816321',
            'Sejarah Bangka Selatan',
            NULL,
            '959.816321 Sejarah Bangka Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Toboali, Lepar Pongok, Air Gegas, Simpang Rimba, Payung, Tukak Sadai, Pulaubesar, Kepulauan Pongok."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":34,"raw_title":"959.816321 Sejarah Bangka Selatan"}]'::jsonb,
            34,
            'Begitu juga sejarah Toboali, Lepar Pongok, Air Gegas, Simpang Rimba, Payung, Tukak Sadai, Pulaubesar, Kepulauan Pongok.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816322',
            'Sejarah Bangka Tengah',
            NULL,
            '959.816322 Sejarah Bangka Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Koba, Pangkalan Baru, Sungai Selan, Simpang Katis, Namang, Lubuk Besar."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":34,"raw_title":"959.816322 Sejarah Bangka Tengah"}]'::jsonb,
            34,
            'Begitu juga sejarah Koba, Pangkalan Baru, Sungai Selan, Simpang Katis, Namang, Lubuk Besar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816331',
            'Sejarah Belitung',
            NULL,
            '959.816331 Sejarah Belitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tanjung Pandan, Membalong, Selat Nasik, Sijuk, Badau."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":34,"raw_title":"959.816331 Sejarah Belitung"}]'::jsonb,
            34,
            'Begitu juga sejarah Tanjung Pandan, Membalong, Selat Nasik, Sijuk, Badau.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816332',
            'Sejarah Belitung Timur',
            NULL,
            '959.816332 Sejarah Belitung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Manggar, Gantung, Dendang, Kelapa Kampit, Damar, Simpang Renggiang, Simpang Pesak."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Bengkulu"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":34,"raw_title":"959.816332 Sejarah Belitung Timur"}]'::jsonb,
            34,
            'Begitu juga sejarah Manggar, Gantung, Dendang, Kelapa Kampit, Damar, Simpang Renggiang, Simpang Pesak.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Bengkulu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.7043322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.7043322',
            'Periode Front Pembebasan Vietnam',
            NULL,
            '959.7043322 Periode Front Pembebasan Vietnam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.7043' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"Vietcong masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":27,"raw_title":"959.7043322 Periode Front Pembebasan Vietnam"}]'::jsonb,
            27,
            'Vietcong masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '961.102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '961.102',
            'Sejarah Tunisia Periode Dominasi Arab Tahun 647 - 1516',
            NULL,
            '961.102 Sejarah Tunisia Periode Dominasi Arab Tahun 647 - 1516',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '961.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Tunisia abad 7 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":3,"raw_title":"961.102 Sejarah Tunisia Periode Dominasi Arab Tahun 647 - 1516"}]'::jsonb,
            3,
            'sejarah Tunisia abad 7 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '961.103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '961.103',
            'Sejarah Tunisia Periode Pemerintahan Ottoman Tahun 1516 - 1881',
            NULL,
            '961.103 Sejarah Tunisia Periode Pemerintahan Ottoman Tahun 1516 - 1881',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '961.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":3,"raw_title":"961.103 Sejarah Tunisia Periode Pemerintahan Ottoman Tahun 1516 - 1881"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '961.104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '961.104',
            'Sejarah Tunisia Periode Tahun 1881 - 1956',
            NULL,
            '961.104 Sejarah Tunisia Periode Tahun 1881 - 1956',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '961.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":3,"raw_title":"961.104 Sejarah Tunisia Periode Tahun 1881 - 1956"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '961.201'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '961.201',
            'Sejarah Libya Tahun 644 - 1911',
            NULL,
            '961.201 Sejarah Libya Tahun 644 - 1911',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '961.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Libya periode dominasi Arab dan pemerintahan Ottoman masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Libya abad 7 sampai 16."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":3,"raw_title":"961.201 Sejarah Libya Tahun 644 - 1911"}]'::jsonb,
            3,
            'sejarah Libya periode dominasi Arab dan pemerintahan Ottoman masuk ke kelas ini.
Begitu juga sejarah Libya abad 7 sampai 16.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '961.203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '961.203',
            'Sejarah Libya Periode Penjajahan Italia Tahun 1911 - 1952',
            NULL,
            '961.203 Sejarah Libya Periode Penjajahan Italia Tahun 1911 - 1952',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '961.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":3,"raw_title":"961.203 Sejarah Libya Periode Penjajahan Italia Tahun 1911 - 1952"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '961.204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '961.204',
            'Sejarah Libya mulai Tahun 1952',
            NULL,
            '961.204 Sejarah Libya mulai Tahun 1952',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '961.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Libya abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Libya periode sekarang."},{"type":"note","text":"Mesir dan Sudan"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":3,"raw_title":"961.204 Sejarah Libya mulai Tahun 1952"}]'::jsonb,
            3,
            'sejarah Libya abad 20 masuk ke kelas ini.
Begitu juga sejarah Libya periode sekarang.
Mesir dan Sudan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '962.024'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '962.024',
            'Sejarah Mesir Periode Dinasti Mameluk Tahun 1250 - 1517',
            NULL,
            '962.024 Sejarah Mesir Periode Dinasti Mameluk Tahun 1250 - 1517',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '962.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"karya komprehensif tentang Dinasti Mameluk masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":4,"raw_title":"962.024 Sejarah Mesir Periode Dinasti Mameluk Tahun 1250 - 1517"}]'::jsonb,
            4,
            'karya komprehensif tentang Dinasti Mameluk masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '962.053'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '962.053',
            'Periode Republik Uni Arab Tahun 1958 - 1961',
            NULL,
            '962.053 Periode Republik Uni Arab Tahun 1958 - 1961',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '962.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":4,"raw_title":"962.053 Periode Republik Uni Arab Tahun 1958 - 1961"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '962.401'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '962.401',
            'Sejarah Awal Sudan sampai Tahun 500',
            NULL,
            '962.401 Sejarah Awal Sudan sampai Tahun 500',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '962.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":4,"raw_title":"962.401 Sejarah Awal Sudan sampai Tahun 500"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '962.402'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '962.402',
            'Sejarah Sudan Tahun 500 - 1820',
            NULL,
            '962.402 Sejarah Sudan Tahun 500 - 1820',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '962.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":5,"raw_title":"962.402 Sejarah Sudan Tahun 500 - 1820"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '962.403'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '962.403',
            'Sejarah Sudan Periode Penjajahan Inggris Tahun 1820 - 1956',
            NULL,
            '962.403 Sejarah Sudan Periode Penjajahan Inggris Tahun 1820 - 1956',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '962.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Sudan abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":5,"raw_title":"962.403 Sejarah Sudan Periode Penjajahan Inggris Tahun 1820 - 1956"}]'::jsonb,
            5,
            'sejarah Sudan abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '962.404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '962.404',
            'Sejarah Sudan mulai Tahun 1956',
            NULL,
            '962.404 Sejarah Sudan mulai Tahun 1956',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '962.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Sudan periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":5,"raw_title":"962.404 Sejarah Sudan mulai Tahun 1956"}]'::jsonb,
            5,
            'sejarah Sudan periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '963.043'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '963.043',
            'Perang Ethiopia Tahun 1895 - 1896',
            NULL,
            '963.043 Perang Ethiopia Tahun 1895 - 1896',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '963.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":6,"raw_title":"963.043 Perang Ethiopia Tahun 1895 - 1896"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '963.056'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '963.056',
            'Perang Italia-Ethiopia Tahun 1935 - 1936',
            NULL,
            '963.056 Perang Italia-Ethiopia Tahun 1935 - 1936',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '963.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":6,"raw_title":"963.056 Perang Italia-Ethiopia Tahun 1935 - 1936"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '963.501'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '963.501',
            'Sejarah Awal Eritrea sampai Tahun 640',
            NULL,
            '963.501 Sejarah Awal Eritrea sampai Tahun 640',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '963.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":7,"raw_title":"963.501 Sejarah Awal Eritrea sampai Tahun 640"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '963.502'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '963.502',
            'Sejarah Eritrea Tahun 640 - 1543',
            NULL,
            '963.502 Sejarah Eritrea Tahun 640 - 1543',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '963.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Eritrea abad 7 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":7,"raw_title":"963.502 Sejarah Eritrea Tahun 640 - 1543"}]'::jsonb,
            7,
            'sejarah Eritrea abad 7 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '963.503'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '963.503',
            'Sejarah Eritrea Tahun 1543 - 1855',
            NULL,
            '963.503 Sejarah Eritrea Tahun 1543 - 1855',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '963.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Eritrea abad 16 sampai 19 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":7,"raw_title":"963.503 Sejarah Eritrea Tahun 1543 - 1855"}]'::jsonb,
            7,
            'sejarah Eritrea abad 16 sampai 19 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '963.504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '963.504',
            'Sejarah Eritrea Tahun 1855 - 1913',
            NULL,
            '963.504 Sejarah Eritrea Tahun 1855 - 1913',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '963.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":7,"raw_title":"963.504 Sejarah Eritrea Tahun 1855 - 1913"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '963.505'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '963.505',
            'Sejarah Eritrea Tahun 1889 - 1941',
            NULL,
            '963.505 Sejarah Eritrea Tahun 1889 - 1941',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '963.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Eritrea abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Eritrea periode penjajahan Italia."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":7,"raw_title":"963.505 Sejarah Eritrea Tahun 1889 - 1941"}]'::jsonb,
            7,
            'sejarah Eritrea abad 20 masuk ke kelas ini.
Begitu juga sejarah Eritrea periode penjajahan Italia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '963.506'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '963.506',
            'Sejarah Eritrea Tahun 1941 - 1952',
            NULL,
            '963.506 Sejarah Eritrea Tahun 1941 - 1952',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '963.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Eritrea periode penjajahan Inggris masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":7,"raw_title":"963.506 Sejarah Eritrea Tahun 1941 - 1952"}]'::jsonb,
            7,
            'sejarah Eritrea periode penjajahan Inggris masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '963.5071'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '963.5071',
            'Periode Eritrea Bergabung dengan Ethiophia Tahun 1952 - 1993',
            NULL,
            '963.5071 Periode Eritrea Bergabung dengan Ethiophia Tahun 1952 - 1993',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '963.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":7,"raw_title":"963.5071 Periode Eritrea Bergabung dengan Ethiophia Tahun 1952 - 1993"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '963.5072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '963.5072',
            'Sejarah Eritrea mulai Tahun 1993',
            NULL,
            '963.5072 Sejarah Eritrea mulai Tahun 1993',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '963.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Eritrea periode sekarang masuk ke kelas ini."},{"type":"note","text":"Maroko, Ceuta, Melilla, Sahara Barat, Kepulauan Kanari"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":7,"raw_title":"963.5072 Sejarah Eritrea mulai Tahun 1993"}]'::jsonb,
            7,
            'sejarah Eritrea periode sekarang masuk ke kelas ini.
Maroko, Ceuta, Melilla, Sahara Barat, Kepulauan Kanari'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '964.906'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '964.906',
            'Sejarah Awal Kepulauan Kanari sampai Tahun 1402',
            NULL,
            '964.906 Sejarah Awal Kepulauan Kanari sampai Tahun 1402',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '964.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":8,"raw_title":"964.906 Sejarah Awal Kepulauan Kanari sampai Tahun 1402"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '964.907'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '964.907',
            'Sejarah Kepulauan Kanari Periode Penjajahan Prancis, Spanyol, dan Portugis Tahun 1402 - 1927',
            NULL,
            '964.907 Sejarah Kepulauan Kanari Periode Penjajahan Prancis, Spanyol, dan Portugis Tahun 1402 - 1927',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '964.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":8,"raw_title":"964.907 Sejarah Kepulauan Kanari Periode Penjajahan Prancis, Spanyol, dan Portugis Tahun 1402 - 1927"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '964.908'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '964.908',
            'Sejarah Kepulauan Kanari Periode Bagian dari Provinsi Spanyol mulai Tahun 1927',
            NULL,
            '964.908 Sejarah Kepulauan Kanari Periode Bagian dari Provinsi Spanyol mulai Tahun 1927',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '964.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kepulauan Kanari abad 20 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Kepulauan Kanari periode sekarang."},{"type":"note","text":"Aljazair"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":8,"raw_title":"964.908 Sejarah Kepulauan Kanari Periode Bagian dari Provinsi Spanyol mulai Tahun 1927"}]'::jsonb,
            8,
            'sejarah Kepulauan Kanari abad 20 masuk ke kelas ini.
Begitu juga sejarah Kepulauan Kanari periode sekarang.
Aljazair'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '965.046'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '965.046',
            'Periode Revolusi Aljazair Tahun 1954 - 1962',
            NULL,
            '965.046 Periode Revolusi Aljazair Tahun 1954 - 1962',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '965.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":9,"raw_title":"965.046 Periode Revolusi Aljazair Tahun 1954 - 1962"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.11',
            'Sejarah Fiji',
            NULL,
            '966.11 Sejarah Fiji',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":6,"raw_title":"966.11 Sejarah Fiji"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.12',
            'Sejarah Tonga',
            NULL,
            '966.12 Sejarah Tonga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":6,"raw_title":"966.12 Sejarah Tonga"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.13',
            'Sejarah American Samoa',
            NULL,
            '966.13 Sejarah American Samoa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":6,"raw_title":"966.13 Sejarah American Samoa"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.14',
            'Sejarah Samoa',
            NULL,
            '966.14 Sejarah Samoa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":6,"raw_title":"966.14 Sejarah Samoa"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.15',
            'Sejarah Tokelau Sejarah Tahiti masuk ke kelas ini.',
            NULL,
            '966.15 Sejarah Tokelau Sejarah Tahiti masuk ke kelas ini.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":6,"raw_title":"966.15 Sejarah Tokelau Sejarah Tahiti masuk ke kelas ini."}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.16',
            'Sejarah Kepulauan Wallis dan Fatuna',
            NULL,
            '966.16 Sejarah Kepulauan Wallis dan Fatuna',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":6,"raw_title":"966.16 Sejarah Kepulauan Wallis dan Fatuna"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.18',
            'Sejarah Pulau-pulau Terpencil Pasifik Tenggara',
            NULL,
            '966.18 Sejarah Pulau-pulau Terpencil Pasifik Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":6,"raw_title":"966.18 Sejarah Pulau-pulau Terpencil Pasifik Tenggara"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.23',
            'Mali, Sejarah Mali',
            NULL,
            '966.23 Mali, Sejarah Mali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":10,"raw_title":"966.23 Mali, Sejarah Mali"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.25',
            'Burkina Faso, Sejarah Burkina Faso',
            NULL,
            '966.25 Burkina Faso, Sejarah Burkina Faso',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":11,"raw_title":"966.25 Burkina Faso, Sejarah Burkina Faso"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.26',
            'Niger, Sejarah Niger',
            NULL,
            '966.26 Niger, Sejarah Niger',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":11,"raw_title":"966.26 Niger, Sejarah Niger"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.51',
            'Gambia, Sejarah Gambia',
            NULL,
            '966.51 Gambia, Sejarah Gambia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":13,"raw_title":"966.51 Gambia, Sejarah Gambia"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.52',
            'Guinea, Sejarah Guinea',
            NULL,
            '966.52 Guinea, Sejarah Guinea',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":13,"raw_title":"966.52 Guinea, Sejarah Guinea"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.57',
            'Guinea-Bissau, Sejarah Guinea-Bissau',
            NULL,
            '966.57 Guinea-Bissau, Sejarah Guinea-Bissau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":13,"raw_title":"966.57 Guinea-Bissau, Sejarah Guinea-Bissau"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.58',
            'Tanjung Verde, Sejarah Tanjung Verde',
            NULL,
            '966.58 Tanjung Verde, Sejarah Tanjung Verde',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":14,"raw_title":"966.58 Tanjung Verde, Sejarah Tanjung Verde"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.62',
            'Liberia, Sejarah Liberia',
            NULL,
            '966.62 Liberia, Sejarah Liberia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":14,"raw_title":"966.62 Liberia, Sejarah Liberia"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.68',
            'Pantai Gading, Sejarah Pantai Gading',
            NULL,
            '966.68 Pantai Gading, Sejarah Pantai Gading',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":14,"raw_title":"966.68 Pantai Gading, Sejarah Pantai Gading"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.81',
            'Togo, Sejarah Togo',
            NULL,
            '966.81 Togo, Sejarah Togo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":15,"raw_title":"966.81 Togo, Sejarah Togo"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.83',
            'Benin, Sejarah Benin',
            NULL,
            '966.83 Benin, Sejarah Benin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":16,"raw_title":"966.83 Benin, Sejarah Benin"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.101',
            'Sejarah Awal Mauritania sampai Tahun 1903',
            NULL,
            '966.101 Sejarah Awal Mauritania sampai Tahun 1903',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":9,"raw_title":"966.101 Sejarah Awal Mauritania sampai Tahun 1903"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.103',
            'Sejarah Mauritania Periode Penjajahan Prancis Tahun 1903 - 1960',
            NULL,
            '966.103 Sejarah Mauritania Periode Penjajahan Prancis Tahun 1903 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Mauritania abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":10,"raw_title":"966.103 Sejarah Mauritania Periode Penjajahan Prancis Tahun 1903 - 1960"}]'::jsonb,
            10,
            'sejarah Mauritania abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.105'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.105',
            'Sejarah Mauritania Tahun 1960 - 2005',
            NULL,
            '966.105 Sejarah Mauritania Tahun 1960 - 2005',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Mauritania periode sekarang masuk ke kelas ini."},{"type":"note","text":"Mali, Burkina Faso, Niger"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":10,"raw_title":"966.105 Sejarah Mauritania Tahun 1960 - 2005"},{"file":"Kelas 960-969.pdf","page":10,"raw_title":"966.105 Sejarah Mauritania mulai Tahun 2005"}]'::jsonb,
            10,
            'sejarah Mauritania periode sekarang masuk ke kelas ini.
Mali, Burkina Faso, Niger'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.301',
            'Sejarah Awal Senegal sampai Tahun 1895',
            NULL,
            '966.301 Sejarah Awal Senegal sampai Tahun 1895',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kerajaan Tekrur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":11,"raw_title":"966.301 Sejarah Awal Senegal sampai Tahun 1895"}]'::jsonb,
            11,
            'sejarah Kerajaan Tekrur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.303',
            'Sejarah Senegal Periode Penjajahan Prancis Tahun 1895 - 1960',
            NULL,
            '966.303 Sejarah Senegal Periode Penjajahan Prancis Tahun 1895 - 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Senegal abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":11,"raw_title":"966.303 Sejarah Senegal Periode Penjajahan Prancis Tahun 1895 - 1960"}]'::jsonb,
            11,
            'sejarah Senegal abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.305'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.305',
            'Sejarah Senegal mulai Tahun 1960',
            NULL,
            '966.305 Sejarah Senegal mulai Tahun 1960',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Senegal periode sekarang masuk ke kelas ini."},{"type":"note","text":"Sierra Leone"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":12,"raw_title":"966.305 Sejarah Senegal mulai Tahun 1960"}]'::jsonb,
            12,
            'sejarah Senegal periode sekarang masuk ke kelas ini.
Sierra Leone'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.401'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.401',
            'Sejarah Awal Sierra Leone sampai Tahun 1787',
            NULL,
            '966.401 Sejarah Awal Sierra Leone sampai Tahun 1787',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Kerajaan Tekrur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":12,"raw_title":"966.401 Sejarah Awal Sierra Leone sampai Tahun 1787"}]'::jsonb,
            12,
            'sejarah Kerajaan Tekrur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.402'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.402',
            'Sejarah Sierra Leone Periode Koloni Inggris Tahun 1787 - 1896',
            NULL,
            '966.402 Sejarah Sierra Leone Periode Koloni Inggris Tahun 1787 - 1896',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":12,"raw_title":"966.402 Sejarah Sierra Leone Periode Koloni Inggris Tahun 1787 - 1896"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.403'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.403',
            'Sejarah Sierra Leone Periode Koloni dan Protektorat Inggris Tahun 1896 - 1961',
            NULL,
            '966.403 Sejarah Sierra Leone Periode Koloni dan Protektorat Inggris Tahun 1896 - 1961',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Sierra Leone abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":12,"raw_title":"966.403 Sejarah Sierra Leone Periode Koloni dan Protektorat Inggris Tahun 1896 - 1961"}]'::jsonb,
            12,
            'sejarah Sierra Leone abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.404',
            'Sejarah Sierra Leone Tahun 1960 - 2007',
            NULL,
            '966.404 Sejarah Sierra Leone Tahun 1960 - 2007',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":12,"raw_title":"966.404 Sejarah Sierra Leone Tahun 1960 - 2007"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.405'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.405',
            'Sejarah Sierra Leone mulai Tahun 2007',
            NULL,
            '966.405 Sejarah Sierra Leone mulai Tahun 2007',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Sierra Leone periode sekarang masuk ke kelas ini."},{"type":"note","text":"Gambia, Guinea, Guinea-Bissau, Tanjung Verde"}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":12,"raw_title":"966.405 Sejarah Sierra Leone mulai Tahun 2007"}]'::jsonb,
            12,
            'sejarah Sierra Leone periode sekarang masuk ke kelas ini.
Gambia, Guinea, Guinea-Bissau, Tanjung Verde'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '966.701'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '966.701',
            'Sejarah Awal Ghana sampai Tahun 1847',
            NULL,
            '966.701 Sejarah Awal Ghana sampai Tahun 1847',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '966.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Afrika"},{"type":"note","text":"sejarah Akwamu, sejarah Kerajaan Bono, sejarah Ghana periode Kerajaan Asante masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 960-969.pdf","page":15,"raw_title":"966.701 Sejarah Awal Ghana sampai Tahun 1847"}]'::jsonb,
            15,
            'sejarah Akwamu, sejarah Kerajaan Bono, sejarah Ghana periode Kerajaan Asante masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [959.86513 … 966.701] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
