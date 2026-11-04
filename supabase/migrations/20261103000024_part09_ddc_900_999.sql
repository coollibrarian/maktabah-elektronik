-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [912.5982672 … 912.5984781] (Bagian 09 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982672'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982672',
            'Peta Grobogan, Atlas Grobogan',
            NULL,
            '912.5982672 Peta Grobogan, Atlas Grobogan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598267' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kedungjati, Karangrayung, Penawangan, Toroh, Geyer, Pulokulon, Kradenan, Gabus, Ngaringan, Wirosari,"},{"type":"note","text":"Tawangharjo, Grobogan, Purwodadi, Brati, Klambu, Godong, Gubug, Tegowanu, Tanggungharjo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":41,"raw_title":"912.5982672 Peta Grobogan, Atlas Grobogan"}]'::jsonb,
            41,
            'Begitu juga peta/atlas Kedungjati, Karangrayung, Penawangan, Toroh, Geyer, Pulokulon, Kradenan, Gabus, Ngaringan, Wirosari,
Tawangharjo, Grobogan, Purwodadi, Brati, Klambu, Godong, Gubug, Tegowanu, Tanggungharjo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982673'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982673',
            'Peta Rembang, Atlas Rembang',
            NULL,
            '912.5982673 Peta Rembang, Atlas Rembang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598267' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sumber, Bulu, Gunem, Sale, Sarang, Sedan, Pamotan, Sulang, Kaliori, Rembang, Pancur, Kragan, Sluke,"},{"type":"note","text":"Lasem."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":42,"raw_title":"912.5982673 Peta Rembang, Atlas Rembang"}]'::jsonb,
            42,
            'Begitu juga peta/atlas Sumber, Bulu, Gunem, Sale, Sarang, Sedan, Pamotan, Sulang, Kaliori, Rembang, Pancur, Kragan, Sluke,
Lasem.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982681'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982681',
            'Peta Sragen, Atlas Sragen',
            NULL,
            '912.5982681 Peta Sragen, Atlas Sragen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598268' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kalijambe, Plupuh, Masaran, Kedawung, Sambirejo, Gondang, Sambungmacan, Ngrampal, Karangmalang,"},{"type":"note","text":"Sragen, Sidoharjo, Tanon, Gemolong, Miri, Sumberlawang, Mondokan, Sukodono, Gesi, Tangen, Jenar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":42,"raw_title":"912.5982681 Peta Sragen, Atlas Sragen"}]'::jsonb,
            42,
            'Begitu juga peta/atlas Kalijambe, Plupuh, Masaran, Kedawung, Sambirejo, Gondang, Sambungmacan, Ngrampal, Karangmalang,
Sragen, Sidoharjo, Tanon, Gemolong, Miri, Sumberlawang, Mondokan, Sukodono, Gesi, Tangen, Jenar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982682'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982682',
            'Peta Karanganyar, Atlas Karanganyar',
            NULL,
            '912.5982682 Peta Karanganyar, Atlas Karanganyar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598268' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Jatipuro, Jatiyoso, Jumapolo, Jumantono, Matesih, Tawangmangu, Ngargoyoso, Karangpandan, Karanganyar,"},{"type":"note","text":"Tasikmadu, Jaten, Colomadu, Gondangrejo, Kebakkramat, Mojogedang, Kerjo, Jenawi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":42,"raw_title":"912.5982682 Peta Karanganyar, Atlas Karanganyar"}]'::jsonb,
            42,
            'Begitu juga peta/atlas Jatipuro, Jatiyoso, Jumapolo, Jumantono, Matesih, Tawangmangu, Ngargoyoso, Karangpandan, Karanganyar,
Tasikmadu, Jaten, Colomadu, Gondangrejo, Kebakkramat, Mojogedang, Kerjo, Jenawi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982683'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982683',
            'Peta Boyolali, Atlas Boyolali',
            NULL,
            '912.5982683 Peta Boyolali, Atlas Boyolali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598268' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Selo, Ampel, Cepogo, Musuk, Boyolali, Mojosongo, Teras, Sawit, Banyudono, Sambi, Ngemplak, Nogosari, Simo,"},{"type":"note","text":"Karanggede, Klego, Andong, Kemusu, Wonosegoro, Juwangi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":42,"raw_title":"912.5982683 Peta Boyolali, Atlas Boyolali"}]'::jsonb,
            42,
            'Begitu juga peta/atlas Selo, Ampel, Cepogo, Musuk, Boyolali, Mojosongo, Teras, Sawit, Banyudono, Sambi, Ngemplak, Nogosari, Simo,
Karanggede, Klego, Andong, Kemusu, Wonosegoro, Juwangi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982691'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982691',
            'Peta Surakarta, Peta Solo, Atlas Surakarta, Atlas Solo',
            NULL,
            '912.5982691 Peta Surakarta, Peta Solo, Atlas Surakarta, Atlas Solo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Laweyan, Serengan, Pasar Kliwon, Jebres, Banjarsari."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":42,"raw_title":"912.5982691 Peta Surakarta, Peta Solo, Atlas Surakarta, Atlas Solo"}]'::jsonb,
            42,
            'Begitu juga peta/atlas Laweyan, Serengan, Pasar Kliwon, Jebres, Banjarsari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982692'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982692',
            'Peta Klaten, Atlas Klaten',
            NULL,
            '912.5982692 Peta Klaten, Atlas Klaten',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Prambanan, Gantiwarno, Wedi, Bayat, Cawas, Trucuk, Kebonarum, Jogonalan, Manisrenggo, Karangnongko,"},{"type":"note","text":"Ceper, Pedan, Karangdowo, Juwiring, Wonosari, Delanggu, Polanharjo, Karanganom, Tulung, Jatinom, Kemalang, Ngawen, Kalikotes,"},{"type":"note","text":"Klaten Utara, Klaten Tengah, Klaten Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":42,"raw_title":"912.5982692 Peta Klaten, Atlas Klaten"}]'::jsonb,
            42,
            'Begitu juga peta/atlas Prambanan, Gantiwarno, Wedi, Bayat, Cawas, Trucuk, Kebonarum, Jogonalan, Manisrenggo, Karangnongko,
Ceper, Pedan, Karangdowo, Juwiring, Wonosari, Delanggu, Polanharjo, Karanganom, Tulung, Jatinom, Kemalang, Ngawen, Kalikotes,
Klaten Utara, Klaten Tengah, Klaten Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982693'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982693',
            'Peta Wonogiri, Atlas Wonogiri',
            NULL,
            '912.5982693 Peta Wonogiri, Atlas Wonogiri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pracimantoro, Giritontro, Giriwoyo, Batuwarno, Tirtomoyo, Nguntoronadi, Baturetno, Eromoko, Wuryantoro,"},{"type":"note","text":"Manyaran, Selogiri, Wonogiri, Ngadirojo, Sidoarjo, Jatiroto, Kismantoro, Purwantoro, Bulukerto, Slogohimo, Jatisrono, Jatipurno,"},{"type":"note","text":"Girimarto, Karangtengah, Paranggupito, Puhpelem, Pracimantoro."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":43,"raw_title":"912.5982693 Peta Wonogiri, Atlas Wonogiri"}]'::jsonb,
            43,
            'Begitu juga peta/atlas Pracimantoro, Giritontro, Giriwoyo, Batuwarno, Tirtomoyo, Nguntoronadi, Baturetno, Eromoko, Wuryantoro,
Manyaran, Selogiri, Wonogiri, Ngadirojo, Sidoarjo, Jatiroto, Kismantoro, Purwantoro, Bulukerto, Slogohimo, Jatisrono, Jatipurno,
Girimarto, Karangtengah, Paranggupito, Puhpelem, Pracimantoro.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982694'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982694',
            'Peta Sukoharjo, Atlas Sukoharjo',
            NULL,
            '912.5982694 Peta Sukoharjo, Atlas Sukoharjo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Weru, Bulu, Tawangsari, Sukoharjo, Nguter, Bendosari, Polokarto, Mojolaban, Grogol, Baki, Gatak, Kartasura."},{"type":"note","text":"Peta Yogyakarta"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":43,"raw_title":"912.5982694 Peta Sukoharjo, Atlas Sukoharjo"}]'::jsonb,
            43,
            'Begitu juga peta/atlas Weru, Bulu, Tawangsari, Sukoharjo, Nguter, Bendosari, Polokarto, Mojolaban, Grogol, Baki, Gatak, Kartasura.
Peta Yogyakarta'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982811',
            'Peta Ponorogo, Atlas Ponorogo',
            NULL,
            '912.5982811 Peta Ponorogo, Atlas Ponorogo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Slahung, Ngrayun, Bungkal, Sambit, Sawoo, Sooko, Pulung, Mlarak, Jetis, Siman, Balong, Kauman, Badegan,"},{"type":"note","text":"Sampung, Sukorejo, Babadan, Ponorogo, Jenangan, Ngebel, Jambon, Pudak."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":44,"raw_title":"912.5982811 Peta Ponorogo, Atlas Ponorogo"}]'::jsonb,
            44,
            'Begitu juga peta/atlas Slahung, Ngrayun, Bungkal, Sambit, Sawoo, Sooko, Pulung, Mlarak, Jetis, Siman, Balong, Kauman, Badegan,
Sampung, Sukorejo, Babadan, Ponorogo, Jenangan, Ngebel, Jambon, Pudak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982812',
            'Peta Pacitan, Atlas Pacitan',
            NULL,
            '912.5982812 Peta Pacitan, Atlas Pacitan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Donorojo, Pringkuku, Punung, Pacitan, Kebonagung, Arjosari, Nawangan, Bandar, Tegalombo, Tulakan,"},{"type":"note","text":"Ngadirojo, Sudimoro."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":44,"raw_title":"912.5982812 Peta Pacitan, Atlas Pacitan"}]'::jsonb,
            44,
            'Begitu juga peta/atlas Donorojo, Pringkuku, Punung, Pacitan, Kebonagung, Arjosari, Nawangan, Bandar, Tegalombo, Tulakan,
Ngadirojo, Sudimoro.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982813',
            'Peta Trenggalek, Atlas Trenggalek',
            NULL,
            '912.5982813 Peta Trenggalek, Atlas Trenggalek',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Panggul, Munjungan, Pule, Dongko, Tugu, Karangan, Kampak, Watulimo, Bendungan, Gandusari, Trenggalek,"},{"type":"note","text":"Pogalan, Durenan, Suruh."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":44,"raw_title":"912.5982813 Peta Trenggalek, Atlas Trenggalek"}]'::jsonb,
            44,
            'Begitu juga peta/atlas Panggul, Munjungan, Pule, Dongko, Tugu, Karangan, Kampak, Watulimo, Bendungan, Gandusari, Trenggalek,
Pogalan, Durenan, Suruh.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982814'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982814',
            'Peta Tulungagung, Atlas Tulungagung',
            NULL,
            '912.5982814 Peta Tulungagung, Atlas Tulungagung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tulungagung, Boyolangu, Kedungwaru, Ngantru, Kauman, Pagerwojo, Sendang, Karangrejo, Gondang,"},{"type":"note","text":"Sumbergempol, Ngunut, Pucanglaban, Rejotangan, Kalidawir, Besuki, Campurdarat, Bandung, Pakel, Tanggunggunung."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":44,"raw_title":"912.5982814 Peta Tulungagung, Atlas Tulungagung"}]'::jsonb,
            44,
            'Begitu juga peta/atlas Tulungagung, Boyolangu, Kedungwaru, Ngantru, Kauman, Pagerwojo, Sendang, Karangrejo, Gondang,
Sumbergempol, Ngunut, Pucanglaban, Rejotangan, Kalidawir, Besuki, Campurdarat, Bandung, Pakel, Tanggunggunung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982821',
            'Peta Kabupaten Malang, Atlas Kabupaten Malang',
            NULL,
            '912.5982821 Peta Kabupaten Malang, Atlas Kabupaten Malang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Donomulyo, Pagak, Bantur, Sumbermanjing Wetan, Dampit, Ampelgading, Poncokusumo, Wajak, Turen,"},{"type":"note","text":"Gondanglegi, Kalipare, Sumberpucung, Kepanjen, Bululawang, Tajinan, Tumpang, Jabung, Pakis, Pakisaji, Ngajung, Wagir, Dau,"},{"type":"note","text":"Karang Ploso, Singosari, Lawang, Pujon, Ngantang, Kasembon, Gedangan, Tirtoyudo, Kromengan, Wonosari, Pagelaran."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":45,"raw_title":"912.5982821 Peta Kabupaten Malang, Atlas Kabupaten Malang"}]'::jsonb,
            45,
            'Begitu juga peta/atlas Donomulyo, Pagak, Bantur, Sumbermanjing Wetan, Dampit, Ampelgading, Poncokusumo, Wajak, Turen,
Gondanglegi, Kalipare, Sumberpucung, Kepanjen, Bululawang, Tajinan, Tumpang, Jabung, Pakis, Pakisaji, Ngajung, Wagir, Dau,
Karang Ploso, Singosari, Lawang, Pujon, Ngantang, Kasembon, Gedangan, Tirtoyudo, Kromengan, Wonosari, Pagelaran.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982822',
            'Peta Kota Malang, Atlas Kota Malang',
            NULL,
            '912.5982822 Peta Kota Malang, Atlas Kota Malang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Blimbing, Klojen, Kedungkandang, Sukun, Lowokwaru."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":45,"raw_title":"912.5982822 Peta Kota Malang, Atlas Kota Malang"}]'::jsonb,
            45,
            'Begitu juga peta/atlas Blimbing, Klojen, Kedungkandang, Sukun, Lowokwaru.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982823',
            'Peta Kabupaten Blitar, Atlas Kabupaten Blitar',
            NULL,
            '912.5982823 Peta Kabupaten Blitar, Atlas Kabupaten Blitar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Wonodadi, Udanawu, Srengat, Kademangan, Bakung, Ponggok, Sanankulon, Wonotirto, Nglegok, Kanigoro,"},{"type":"note","text":"Garum, Sutojayan, Panggungrejo, Talun, Gandusari, Binangun, Wlingi, Doko, Kesamben, Wates, Selorejo, Selopuro."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":45,"raw_title":"912.5982823 Peta Kabupaten Blitar, Atlas Kabupaten Blitar"}]'::jsonb,
            45,
            'Begitu juga peta/atlas Wonodadi, Udanawu, Srengat, Kademangan, Bakung, Ponggok, Sanankulon, Wonotirto, Nglegok, Kanigoro,
Garum, Sutojayan, Panggungrejo, Talun, Gandusari, Binangun, Wlingi, Doko, Kesamben, Wates, Selorejo, Selopuro.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982824'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982824',
            'Peta Kota Blitar, Atlas Kota Blitar',
            NULL,
            '912.5982824 Peta Kota Blitar, Atlas Kota Blitar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kepanjenkidul, Sukorejo, Sananwetan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":45,"raw_title":"912.5982824 Peta Kota Blitar, Atlas Kota Blitar"}]'::jsonb,
            45,
            'Begitu juga peta/atlas Kepanjenkidul, Sukorejo, Sananwetan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982825'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982825',
            'Peta Kabupaten Kediri, Atlas Kabupaten Kediri',
            NULL,
            '912.5982825 Peta Kabupaten Kediri, Atlas Kabupaten Kediri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Semen, Mojo, Kras, Ngadiluwih, Kandat, Wates, Ngancar, Puncu, Plosoklaten, Gurah, Pagu, Gampengrejo,"},{"type":"note","text":"Grogol, Papar, Purwoasri, Plemahan, Pare, Kepung, Kandangan, Tarokan, Kunjang, Banyakan, Ringinrejo, Kayen Kidul, Ngasem,"},{"type":"note","text":"Badas."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":45,"raw_title":"912.5982825 Peta Kabupaten Kediri, Atlas Kabupaten Kediri"}]'::jsonb,
            45,
            'Begitu juga peta/atlas Semen, Mojo, Kras, Ngadiluwih, Kandat, Wates, Ngancar, Puncu, Plosoklaten, Gurah, Pagu, Gampengrejo,
Grogol, Papar, Purwoasri, Plemahan, Pare, Kepung, Kandangan, Tarokan, Kunjang, Banyakan, Ringinrejo, Kayen Kidul, Ngasem,
Badas.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982826'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982826',
            'Peta Kota Kediri, Atlas Kota Kediri',
            NULL,
            '912.5982826 Peta Kota Kediri, Atlas Kota Kediri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mojoroto, Kota, Pesantren."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":45,"raw_title":"912.5982826 Peta Kota Kediri, Atlas Kota Kediri"}]'::jsonb,
            45,
            'Begitu juga peta/atlas Mojoroto, Kota, Pesantren.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982827'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982827',
            'Peta Kota Batu, Atlas Kota Batu',
            NULL,
            '912.5982827 Peta Kota Batu, Atlas Kota Batu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Batu, Bumiaji, Junrejo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":46,"raw_title":"912.5982827 Peta Kota Batu, Atlas Kota Batu"}]'::jsonb,
            46,
            'Begitu juga peta/atlas Batu, Bumiaji, Junrejo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982828'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982828',
            'Peta Kabupaten Lumajang, Atlas Kabupaten Lumajang',
            NULL,
            '912.5982828 Peta Kabupaten Lumajang, Atlas Kabupaten Lumajang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tempursari, Pronojiwo, Candipuro, Pasirian, Tempeh, Kunir, Yosowilangun, Rowokangkung, Tekung, Lumajang,"},{"type":"note","text":"Pasrujambe, Senduro, Gucialit, Padang, Sukodono, Kedungjajang, Jatiroto, Randuagung, Klakah, Ranuyoso, Sumbersuko."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":46,"raw_title":"912.5982828 Peta Kabupaten Lumajang, Atlas Kabupaten Lumajang"}]'::jsonb,
            46,
            'Begitu juga peta/atlas Tempursari, Pronojiwo, Candipuro, Pasirian, Tempeh, Kunir, Yosowilangun, Rowokangkung, Tekung, Lumajang,
Pasrujambe, Senduro, Gucialit, Padang, Sukodono, Kedungjajang, Jatiroto, Randuagung, Klakah, Ranuyoso, Sumbersuko.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982831',
            'Peta Kabupaten Madiun, Atlas Kabupaten Madiun',
            NULL,
            '912.5982831 Peta Kabupaten Madiun, Atlas Kabupaten Madiun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kebon Sari, Dolopo, Geger, Dagangan, Kare, Gemarang, Wungu, Madiun, Jiwan, Balerejo, Mejayan, Saradan,"},{"type":"note","text":"Pilangkenceng, Sawahan, Wonoasri."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":46,"raw_title":"912.5982831 Peta Kabupaten Madiun, Atlas Kabupaten Madiun"}]'::jsonb,
            46,
            'Begitu juga peta/atlas Kebon Sari, Dolopo, Geger, Dagangan, Kare, Gemarang, Wungu, Madiun, Jiwan, Balerejo, Mejayan, Saradan,
Pilangkenceng, Sawahan, Wonoasri.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982832',
            'Peta Kota Madiun, Atlas Kota Madiun',
            NULL,
            '912.5982832 Peta Kota Madiun, Atlas Kota Madiun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kartoharjo, Manguharjo, Taman."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":46,"raw_title":"912.5982832 Peta Kota Madiun, Atlas Kota Madiun"}]'::jsonb,
            46,
            'Begitu juga peta/atlas Kartoharjo, Manguharjo, Taman.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982833',
            'Peta Ngawi, Atlas Ngawi',
            NULL,
            '912.5982833 Peta Ngawi, Atlas Ngawi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sine, Ngrambe, Jogorogo, Kendal, Geneng, Kwadungan, Karangjati, Padas, Ngawi, Paron, Kedunggalar,"},{"type":"note","text":"Widodaren, Mantingan, Pangkur, Bringin, Pitu, Karanganyar, Gerih, Kasreman."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":46,"raw_title":"912.5982833 Peta Ngawi, Atlas Ngawi"}]'::jsonb,
            46,
            'Begitu juga peta/atlas Sine, Ngrambe, Jogorogo, Kendal, Geneng, Kwadungan, Karangjati, Padas, Ngawi, Paron, Kedunggalar,
Widodaren, Mantingan, Pangkur, Bringin, Pitu, Karanganyar, Gerih, Kasreman.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982834',
            'Peta Nganjuk, Atlas Nganjuk',
            NULL,
            '912.5982834 Peta Nganjuk, Atlas Nganjuk',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sawahan, Ngetos, Berbek, Loceret, Pace, Prambon, Ngronggot, Kertosono, Patianrowo, Baron, Tanjunganom,"},{"type":"note","text":"Sukomoro, Nganjuk, Bagor, Wilangan, Rejoso, Gondang, Ngluyu, Lengkong, Jatikalen."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":46,"raw_title":"912.5982834 Peta Nganjuk, Atlas Nganjuk"}]'::jsonb,
            46,
            'Begitu juga peta/atlas Sawahan, Ngetos, Berbek, Loceret, Pace, Prambon, Ngronggot, Kertosono, Patianrowo, Baron, Tanjunganom,
Sukomoro, Nganjuk, Bagor, Wilangan, Rejoso, Gondang, Ngluyu, Lengkong, Jatikalen.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982835'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982835',
            'Peta Magetan, Atlas Magetan',
            NULL,
            '912.5982835 Peta Magetan, Atlas Magetan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Poncol, Parang, Lembeyan, Takeran, Kawedanan, Magetan, Plaosan, Panekan, Sukomoro, Bendo, Maospati,"},{"type":"note","text":"Barat, Karangrejo, Karas, Kartoharjo, Ngariboyo, Nguntoronadi, Sidorejo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":46,"raw_title":"912.5982835 Peta Magetan, Atlas Magetan"}]'::jsonb,
            46,
            'Begitu juga peta/atlas Poncol, Parang, Lembeyan, Takeran, Kawedanan, Magetan, Plaosan, Panekan, Sukomoro, Bendo, Maospati,
Barat, Karangrejo, Karas, Kartoharjo, Ngariboyo, Nguntoronadi, Sidorejo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982841',
            'Peta Bojonegoro, Atlas Bojonegoro',
            NULL,
            '912.5982841 Peta Bojonegoro, Atlas Bojonegoro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Ngraho, Tambakrejo, Ngambon, Ngasem, Bubulan, Dander, Sugihwaras, Kedungadem, Kepoh Baru, Baureno,"},{"type":"note","text":"Kanor, Sumberejo, Balen, Kapas, Bojonegoro, Kalitidu, Malo, Purwosari, Padangan, Kasiman, Temayang, Margomulyo, Trucuk,"},{"type":"note","text":"Sukosewu, Kedewan, Gondang, Sekar, Gayam."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":47,"raw_title":"912.5982841 Peta Bojonegoro, Atlas Bojonegoro"}]'::jsonb,
            47,
            'Begitu juga peta/atlas Ngraho, Tambakrejo, Ngambon, Ngasem, Bubulan, Dander, Sugihwaras, Kedungadem, Kepoh Baru, Baureno,
Kanor, Sumberejo, Balen, Kapas, Bojonegoro, Kalitidu, Malo, Purwosari, Padangan, Kasiman, Temayang, Margomulyo, Trucuk,
Sukosewu, Kedewan, Gondang, Sekar, Gayam.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982842',
            'Peta Tuban, Atlas Tuban',
            NULL,
            '912.5982842 Peta Tuban, Atlas Tuban',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kenduruan, Jatirogo, Bangilan, Bancar, Senori, Tambakboyo, Singgahan, Kerek, Parengan, Montong, Soko,"},{"type":"note","text":"Jenu, Merakurak, Rengel, Semanding, Tuban, Plumpang, Palang, Widang, Grabagan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":47,"raw_title":"912.5982842 Peta Tuban, Atlas Tuban"}]'::jsonb,
            47,
            'Begitu juga peta/atlas Kenduruan, Jatirogo, Bangilan, Bancar, Senori, Tambakboyo, Singgahan, Kerek, Parengan, Montong, Soko,
Jenu, Merakurak, Rengel, Semanding, Tuban, Plumpang, Palang, Widang, Grabagan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982843'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982843',
            'Peta Lamongan, Atlas Lamongan',
            NULL,
            '912.5982843 Peta Lamongan, Atlas Lamongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sukorame, Bluluk, Modo, Ngimbang, Babat, Kedungpring, Brondong, Laren, Sekaran, Maduran, Sambeng,"},{"type":"note","text":"Sugio, Pucuk, Paciran, Solokuro, Mantup, Sukodadi, Karanggeneng, Kembangbahu, Kalitengah, Turi, Lamongan, Tikung,"},{"type":"note","text":"Karangbinangun, Deket, Glagah, Sarirejo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":47,"raw_title":"912.5982843 Peta Lamongan, Atlas Lamongan"}]'::jsonb,
            47,
            'Begitu juga peta/atlas Sukorame, Bluluk, Modo, Ngimbang, Babat, Kedungpring, Brondong, Laren, Sekaran, Maduran, Sambeng,
Sugio, Pucuk, Paciran, Solokuro, Mantup, Sukodadi, Karanggeneng, Kembangbahu, Kalitengah, Turi, Lamongan, Tikung,
Karangbinangun, Deket, Glagah, Sarirejo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982851'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982851',
            'Peta Kabupaten Mojokerto, Atlas Kabupaten Mojokerto',
            NULL,
            '912.5982851 Peta Kabupaten Mojokerto, Atlas Kabupaten Mojokerto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Jatirejo, Gondang, Pacet, Trawas, Ngoro, Pungging, Kutorejo, Mojosari, Dlanggu, Bangsal, Puri, Trowulan,"},{"type":"note","text":"Sooko, Gedeg, Kemlagi, Jetis, Dawarblandong, Mojoanyar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":47,"raw_title":"912.5982851 Peta Kabupaten Mojokerto, Atlas Kabupaten Mojokerto"}]'::jsonb,
            47,
            'Begitu juga peta/atlas Jatirejo, Gondang, Pacet, Trawas, Ngoro, Pungging, Kutorejo, Mojosari, Dlanggu, Bangsal, Puri, Trowulan,
Sooko, Gedeg, Kemlagi, Jetis, Dawarblandong, Mojoanyar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982852',
            'Peta Kota Mojokerto, Atlas Kota Mojokerto',
            NULL,
            '912.5982852 Peta Kota Mojokerto, Atlas Kota Mojokerto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Prajurit Kulon, Magersari."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":47,"raw_title":"912.5982852 Peta Kota Mojokerto, Atlas Kota Mojokerto"}]'::jsonb,
            47,
            'Begitu juga peta/atlas Prajurit Kulon, Magersari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982853'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982853',
            'Peta Jombang, Atlas Jombang',
            NULL,
            '912.5982853 Peta Jombang, Atlas Jombang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Perak, Gudo, Ngoro, Bareng, Wonosalam, Mojoagung, Mojowarno, Diwek, Jombang, Peterongan, Sumobito,"},{"type":"note","text":"Kesamben, Tembelang, Ploso, Plandaan, Kabuh, Kudu, Bandarkedungmulyo, Jogoroto, Megaluh, Ngusikan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":48,"raw_title":"912.5982853 Peta Jombang, Atlas Jombang"}]'::jsonb,
            48,
            'Begitu juga peta/atlas Perak, Gudo, Ngoro, Bareng, Wonosalam, Mojoagung, Mojowarno, Diwek, Jombang, Peterongan, Sumobito,
Kesamben, Tembelang, Ploso, Plandaan, Kabuh, Kudu, Bandarkedungmulyo, Jogoroto, Megaluh, Ngusikan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982854'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982854',
            'Peta Gresik, Atlas Gresik',
            NULL,
            '912.5982854 Peta Gresik, Atlas Gresik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Dukun, Balongpanggang, Panceng, Benjeng, Duduksampeyan, Wringinanom, Ujungpangkah, Kedamean,"},{"type":"note","text":"Sidayu, Manyar, Cerme, Bungah, Menganti, Kebomas, Driyorejo, Gresik, Sangkapura, Tambak."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":48,"raw_title":"912.5982854 Peta Gresik, Atlas Gresik"}]'::jsonb,
            48,
            'Begitu juga peta/atlas Dukun, Balongpanggang, Panceng, Benjeng, Duduksampeyan, Wringinanom, Ujungpangkah, Kedamean,
Sidayu, Manyar, Cerme, Bungah, Menganti, Kebomas, Driyorejo, Gresik, Sangkapura, Tambak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982861'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982861',
            'Peta Surabaya, Atlas Surabaya',
            NULL,
            '912.5982861 Peta Surabaya, Atlas Surabaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Karangpilang, Wonocolo, Rungkut, Wonokromo, Tegalsari, Sawahan, Genteng, Gubeng, Sukolilo, Tambaksari,"},{"type":"note","text":"Simokerto, Pabean Cantikan, Bubutan, Tandes, Krembangan, Semampir, Kenjeran, Lakarsantri, Benowo, Wiyung, Dukuh Pakis,"},{"type":"note","text":"Gayungan, Jambangan, Tenggilis Mejoyo, Gunung Anyar, Mulyorejo, Sukomanunggal, Asem Rowo, Bulak, Pakal, Sambikerep."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":48,"raw_title":"912.5982861 Peta Surabaya, Atlas Surabaya"}]'::jsonb,
            48,
            'Begitu juga peta/atlas Karangpilang, Wonocolo, Rungkut, Wonokromo, Tegalsari, Sawahan, Genteng, Gubeng, Sukolilo, Tambaksari,
Simokerto, Pabean Cantikan, Bubutan, Tandes, Krembangan, Semampir, Kenjeran, Lakarsantri, Benowo, Wiyung, Dukuh Pakis,
Gayungan, Jambangan, Tenggilis Mejoyo, Gunung Anyar, Mulyorejo, Sukomanunggal, Asem Rowo, Bulak, Pakal, Sambikerep.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982862'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982862',
            'Peta Sidoarjo, Atlas Sidoarjo',
            NULL,
            '912.5982862 Peta Sidoarjo, Atlas Sidoarjo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tarik, Prambon, Krembung, Porong, Jabon, Tanggulangin, Candi, Sidoarjo, Tulangan, Wonoayu, Krian,"},{"type":"note","text":"Balongbendo, Taman, Sukodono, Buduran, Gedangan, Sedati, Waru."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":48,"raw_title":"912.5982862 Peta Sidoarjo, Atlas Sidoarjo"}]'::jsonb,
            48,
            'Begitu juga peta/atlas Tarik, Prambon, Krembung, Porong, Jabon, Tanggulangin, Candi, Sidoarjo, Tulangan, Wonoayu, Krian,
Balongbendo, Taman, Sukodono, Buduran, Gedangan, Sedati, Waru.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982863'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982863',
            'Peta Kabupaten Pasuruan, Atlas Kabupaten Pasuruan',
            NULL,
            '912.5982863 Peta Kabupaten Pasuruan, Atlas Kabupaten Pasuruan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Purwodadi, Tutur, Puspo, Lumbang, Pasrepan, Kejayan, Wonorejo, Purwosari, Sukorejo, Prigen, Pandaan,"},{"type":"note","text":"Gempol, Beji, Bangil, Rembang, Kraton, Pohjentrek, Gondangwetan, Winongan, Grati, Nguling, Lekok, Rejoso, Tosari."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":49,"raw_title":"912.5982863 Peta Kabupaten Pasuruan, Atlas Kabupaten Pasuruan"}]'::jsonb,
            49,
            'Begitu juga peta/atlas Purwodadi, Tutur, Puspo, Lumbang, Pasrepan, Kejayan, Wonorejo, Purwosari, Sukorejo, Prigen, Pandaan,
Gempol, Beji, Bangil, Rembang, Kraton, Pohjentrek, Gondangwetan, Winongan, Grati, Nguling, Lekok, Rejoso, Tosari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982864'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982864',
            'Peta Kota Pasuruan, Atlas Kota Pasuruan',
            NULL,
            '912.5982864 Peta Kota Pasuruan, Atlas Kota Pasuruan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Gadingrejo, Purworejo, Bugul Kidul, Panggungrejo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":49,"raw_title":"912.5982864 Peta Kota Pasuruan, Atlas Kota Pasuruan"}]'::jsonb,
            49,
            'Begitu juga peta/atlas Gadingrejo, Purworejo, Bugul Kidul, Panggungrejo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982871'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982871',
            'Peta Bondowoso, Atlas Bondowoso',
            NULL,
            '912.5982871 Peta Bondowoso, Atlas Bondowoso',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Maesan, Tamanan, Tlogosari, Sukosari, Pujer, Grujugan, Curahdami, Tenggarang, Wonosari, Tapen, Bondowoso,"},{"type":"note","text":"Wringin, Tegalampel, Klabang, Cermee, Prajekan, Pakem, Sumberwringin, Sempol, Binakal, Taman Krocok, Botolinggo, Jambesari"},{"type":"note","text":"Darus Sholah."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":49,"raw_title":"912.5982871 Peta Bondowoso, Atlas Bondowoso"}]'::jsonb,
            49,
            'Begitu juga peta/atlas Maesan, Tamanan, Tlogosari, Sukosari, Pujer, Grujugan, Curahdami, Tenggarang, Wonosari, Tapen, Bondowoso,
Wringin, Tegalampel, Klabang, Cermee, Prajekan, Pakem, Sumberwringin, Sempol, Binakal, Taman Krocok, Botolinggo, Jambesari
Darus Sholah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982872'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982872',
            'Peta Situbondo, Atlas Situbondo',
            NULL,
            '912.5982872 Peta Situbondo, Atlas Situbondo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Jatibanteng, Besuki, Suboh, Mlandingan, Kendit, Panarukan, Situbondo, Panji, Mangaran, Kapongan, Arjasa,"},{"type":"note","text":"Jangkar, Asembagus, Banyuputih, Sumbermalang, Banyuglugur, Bungatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":49,"raw_title":"912.5982872 Peta Situbondo, Atlas Situbondo"}]'::jsonb,
            49,
            'Begitu juga peta/atlas Jatibanteng, Besuki, Suboh, Mlandingan, Kendit, Panarukan, Situbondo, Panji, Mangaran, Kapongan, Arjasa,
Jangkar, Asembagus, Banyuputih, Sumbermalang, Banyuglugur, Bungatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982873'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982873',
            'Peta Kabupaten Probolinggo, Atlas Kabupaten Probolinggo',
            NULL,
            '912.5982873 Peta Kabupaten Probolinggo, Atlas Kabupaten Probolinggo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sukapura, Sumber, Kuripan, Bantaran, Leces, Banyuanyar, Tiris, Krucil, Gading, Pakuniran, Kotaanyar, Paiton,"},{"type":"note","text":"Besuk, Kraksaan, Krejengan, Pejarakan, Maron, Gending, Dringu, Tegalsiwalan, Sumberasih, Wonomerto, Tongas, Lumbang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":49,"raw_title":"912.5982873 Peta Kabupaten Probolinggo, Atlas Kabupaten Probolinggo"}]'::jsonb,
            49,
            'Begitu juga peta/atlas Sukapura, Sumber, Kuripan, Bantaran, Leces, Banyuanyar, Tiris, Krucil, Gading, Pakuniran, Kotaanyar, Paiton,
Besuk, Kraksaan, Krejengan, Pejarakan, Maron, Gending, Dringu, Tegalsiwalan, Sumberasih, Wonomerto, Tongas, Lumbang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982874'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982874',
            'Peta Kota Probolinggo, Atlas Kota Probolinggo',
            NULL,
            '912.5982874 Peta Kota Probolinggo, Atlas Kota Probolinggo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kademangan, Wonoasih, Mayangan, Kanigaran, Kedopak."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":49,"raw_title":"912.5982874 Peta Kota Probolinggo, Atlas Kota Probolinggo"}]'::jsonb,
            49,
            'Begitu juga peta/atlas Kademangan, Wonoasih, Mayangan, Kanigaran, Kedopak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982881'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982881',
            'Peta Jember, Atlas Jember',
            NULL,
            '912.5982881 Peta Jember, Atlas Jember',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598288' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Jombang, Kencong, Sumberbaru, Gumukmas, Umbulsari, Tanggul, Semboro, Puger, Bangsalsari, Balung,"},{"type":"note","text":"Wuluhan, Ambulu, Rambipuji, Panti, Sukorambi, Jenggawah, Ajung, Tempurejo, Kaliwates, Patrang, Sumbersari, Arjasa, Mumbulsari,"},{"type":"note","text":"Pakusari, Jelbuk, Mayang, Kalisat, Ledokombo, Sukowono, Silo, Sumberjambe."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":50,"raw_title":"912.5982881 Peta Jember, Atlas Jember"}]'::jsonb,
            50,
            'Begitu juga peta/atlas Jombang, Kencong, Sumberbaru, Gumukmas, Umbulsari, Tanggul, Semboro, Puger, Bangsalsari, Balung,
Wuluhan, Ambulu, Rambipuji, Panti, Sukorambi, Jenggawah, Ajung, Tempurejo, Kaliwates, Patrang, Sumbersari, Arjasa, Mumbulsari,
Pakusari, Jelbuk, Mayang, Kalisat, Ledokombo, Sukowono, Silo, Sumberjambe.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982882'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982882',
            'Peta Banyuwangi, Atlas Banyuwangi',
            NULL,
            '912.5982882 Peta Banyuwangi, Atlas Banyuwangi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598288' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pesanggaran, Bangorejo, Purwoharjom Tegaldlimo, Muncar, Cluring, Gambiran, Srono, Genteng, Glenmore,"},{"type":"note","text":"Kalibaru, Singojuruh, Rogojampi, Kabat, Glagah, Banyuwangi, Giri, Wongsorejo, Songgon, Sempu, Kalipuro, Siliragung, Tegalsari, Licin."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":50,"raw_title":"912.5982882 Peta Banyuwangi, Atlas Banyuwangi"}]'::jsonb,
            50,
            'Begitu juga peta/atlas Pesanggaran, Bangorejo, Purwoharjom Tegaldlimo, Muncar, Cluring, Gambiran, Srono, Genteng, Glenmore,
Kalibaru, Singojuruh, Rogojampi, Kabat, Glagah, Banyuwangi, Giri, Wongsorejo, Songgon, Sempu, Kalipuro, Siliragung, Tegalsari, Licin.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982891'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982891',
            'Peta Bangkalan, Atlas Bangkalan',
            NULL,
            '912.5982891 Peta Bangkalan, Atlas Bangkalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bangkalan, Socah, Burneh, Kamal, Arosbaya, Geger, Klampis, Sepulu, Tanjung Bumi, Kokop, Kwanyar, Labang,"},{"type":"note","text":"Tanah Merah, Tragah, Blega, Modung, Konang, Galis."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":50,"raw_title":"912.5982891 Peta Bangkalan, Atlas Bangkalan"}]'::jsonb,
            50,
            'Begitu juga peta/atlas Bangkalan, Socah, Burneh, Kamal, Arosbaya, Geger, Klampis, Sepulu, Tanjung Bumi, Kokop, Kwanyar, Labang,
Tanah Merah, Tragah, Blega, Modung, Konang, Galis.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982892'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982892',
            'Peta Sampang, Atlas Sampang',
            NULL,
            '912.5982892 Peta Sampang, Atlas Sampang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sreseh, Torjun, Sampang, Camplong, Omben, Kedungdung, Jrengik, Tambelangan, Banyuates, Robatal,"},{"type":"note","text":"Sokobanah, Ketapang, Pangarengan, Karangpenang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":50,"raw_title":"912.5982892 Peta Sampang, Atlas Sampang"}]'::jsonb,
            50,
            'Begitu juga peta/atlas Sreseh, Torjun, Sampang, Camplong, Omben, Kedungdung, Jrengik, Tambelangan, Banyuates, Robatal,
Sokobanah, Ketapang, Pangarengan, Karangpenang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982893'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982893',
            'Peta Pamekasan, Atlas Pamekasan',
            NULL,
            '912.5982893 Peta Pamekasan, Atlas Pamekasan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tlanakan, Pademawu, Galis, Pamekasan, Proppo, Palenga\"an, Pegantenan, Larangan, Pakong, Waru,"},{"type":"note","text":"Batumarmar, Kadur, Pasean."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":50,"raw_title":"912.5982893 Peta Pamekasan, Atlas Pamekasan"}]'::jsonb,
            50,
            'Begitu juga peta/atlas Tlanakan, Pademawu, Galis, Pamekasan, Proppo, Palenga"an, Pegantenan, Larangan, Pakong, Waru,
Batumarmar, Kadur, Pasean.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982894'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982894',
            'Peta Sumenep, Atlas Sumenep',
            NULL,
            '912.5982894 Peta Sumenep, Atlas Sumenep',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Sumenep, Kalianget, Manding, Talango, Bluto, Saronggi, Lenteng, Gili Ginting, Guluk- Guluk, Ganding,"},{"type":"note","text":"Pragaan, Ambunten, Pasongsongan, Dasuk, Rubaru, Batang Batang, Batu Putih, Dungkek, Gapura, Gayam, Nonggunong, Ra\"as,"},{"type":"note","text":"Masalembu, Arjasa, Sapeken, Batuan, Kangayan."},{"type":"note","text":"Peta Kalimantan"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":50,"raw_title":"912.5982894 Peta Sumenep, Atlas Sumenep"}]'::jsonb,
            50,
            'Begitu juga peta/atlas Kota Sumenep, Kalianget, Manding, Talango, Bluto, Saronggi, Lenteng, Gili Ginting, Guluk- Guluk, Ganding,
Pragaan, Ambunten, Pasongsongan, Dasuk, Rubaru, Batang Batang, Batu Putih, Dungkek, Gapura, Gayam, Nonggunong, Ra"as,
Masalembu, Arjasa, Sapeken, Batuan, Kangayan.
Peta Kalimantan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983211',
            'Peta Sambas, Atlas Sambas',
            NULL,
            '912.5983211 Peta Sambas, Atlas Sambas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sambas, Teluk Keramat, Jawai, Tebas, Pemangkat, Sejangkung, Selakau, Paloh, Sajingan Besar, Subah, Galing,"},{"type":"note","text":"Tekarang, Semparuk, Jawai Selatan, Sebawi, Sajad, Tangaran, Selakau Timur, Salatiga."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":51,"raw_title":"912.5983211 Peta Sambas, Atlas Sambas"}]'::jsonb,
            51,
            'Begitu juga peta/atlas Sambas, Teluk Keramat, Jawai, Tebas, Pemangkat, Sejangkung, Selakau, Paloh, Sajingan Besar, Subah, Galing,
Tekarang, Semparuk, Jawai Selatan, Sebawi, Sajad, Tangaran, Selakau Timur, Salatiga.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983212',
            'Peta Singkawang, Atlas Singkawang',
            NULL,
            '912.5983212 Peta Singkawang, Atlas Singkawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Singkawang Tengah, Singkawang Barat, Singkawang Timur, Singkawang Utara, Singkawang Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":51,"raw_title":"912.5983212 Peta Singkawang, Atlas Singkawang"}]'::jsonb,
            51,
            'Begitu juga peta/atlas Singkawang Tengah, Singkawang Barat, Singkawang Timur, Singkawang Utara, Singkawang Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983221',
            'Peta Bengkayang, Atlas Bengkayang',
            NULL,
            '912.5983221 Peta Bengkayang, Atlas Bengkayang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sungai Raya, Samalantan, Ledo, Bengkayang, Seluas, Sanggau Ledo, Jagoi Babang, Monterado, Teriak, Suti"},{"type":"note","text":"Semarang, Capkala, Siding, Lumar, Sungai Betung, Sungai Raya Kepulauan, Lembah Bawang, Tujuh Belas."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":51,"raw_title":"912.5983221 Peta Bengkayang, Atlas Bengkayang"}]'::jsonb,
            51,
            'Begitu juga peta/atlas Sungai Raya, Samalantan, Ledo, Bengkayang, Seluas, Sanggau Ledo, Jagoi Babang, Monterado, Teriak, Suti
Semarang, Capkala, Siding, Lumar, Sungai Betung, Sungai Raya Kepulauan, Lembah Bawang, Tujuh Belas.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983222',
            'Peta Landak, Atlas Landak',
            NULL,
            '912.5983222 Peta Landak, Atlas Landak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Ngabang, Mempawah Hulu, Menjalin, Mandor, Air Besar, Menyuke, Sengah Temila, Meranti, Kuala Behe,"},{"type":"note","text":"Sebangki, Jelimpo, Banyuke Hulu, Sompak."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":51,"raw_title":"912.5983222 Peta Landak, Atlas Landak"}]'::jsonb,
            51,
            'Begitu juga peta/atlas Ngabang, Mempawah Hulu, Menjalin, Mandor, Air Besar, Menyuke, Sengah Temila, Meranti, Kuala Behe,
Sebangki, Jelimpo, Banyuke Hulu, Sompak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983231',
            'Peta Kabupaten Pontianak, Atlas Kabupaten Pontianak',
            NULL,
            '912.5983231 Peta Kabupaten Pontianak, Atlas Kabupaten Pontianak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mempawah Hilir, Toho, Sungai Pinyuh, Siantan, Sungai Kunyit, Mempawah Timur, Anjongan, Sadaniang,"},{"type":"note","text":"Segedong."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":52,"raw_title":"912.5983231 Peta Kabupaten Pontianak, Atlas Kabupaten Pontianak"}]'::jsonb,
            52,
            'Begitu juga peta/atlas Mempawah Hilir, Toho, Sungai Pinyuh, Siantan, Sungai Kunyit, Mempawah Timur, Anjongan, Sadaniang,
Segedong.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983232',
            'Peta Kota Pontianak, Atlas Kota Pontianak',
            NULL,
            '912.5983232 Peta Kota Pontianak, Atlas Kota Pontianak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pontianak Selatan, Pontianak Timur, Pontianak Barat, Pontianak Utara, Pontianak Kota, Pontianak Tenggara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":52,"raw_title":"912.5983232 Peta Kota Pontianak, Atlas Kota Pontianak"}]'::jsonb,
            52,
            'Begitu juga peta/atlas Pontianak Selatan, Pontianak Timur, Pontianak Barat, Pontianak Utara, Pontianak Kota, Pontianak Tenggara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983233'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983233',
            'Peta Kubu Raya, Peta Kubu Raya',
            NULL,
            '912.5983233 Peta Kubu Raya, Peta Kubu Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sungai Raya, Kuala Mandor-B, Sungai Ambawang, Terentang, Batu Ampar, Kubu, Rasau Jaya, Teluk Pakedai,"},{"type":"note","text":"Sungai Kakap."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":52,"raw_title":"912.5983233 Peta Kubu Raya, Peta Kubu Raya"}]'::jsonb,
            52,
            'Begitu juga peta/atlas Sungai Raya, Kuala Mandor-B, Sungai Ambawang, Terentang, Batu Ampar, Kubu, Rasau Jaya, Teluk Pakedai,
Sungai Kakap.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983241',
            'Peta Ketapang, Atlas Ketapang',
            NULL,
            '912.5983241 Peta Ketapang, Atlas Ketapang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Matan Hilir Hulu, Marau, Manis Mata, Kendawangan, Sandai, Sungai Laur, Simpang Hulu, Nanga Tayap, Matan"},{"type":"note","text":"Hilir Selatan, Tumbang Titi, Jelai Hulu, Delta Pawan, Muara Pawan, Benua Kayong, Hulu Sungai, Simpang Dua, Air Upas, Singkup,"},{"type":"note","text":"Pemahan, Sungai Melayu Rayak."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":52,"raw_title":"912.5983241 Peta Ketapang, Atlas Ketapang"}]'::jsonb,
            52,
            'Begitu juga peta/atlas Matan Hilir Hulu, Marau, Manis Mata, Kendawangan, Sandai, Sungai Laur, Simpang Hulu, Nanga Tayap, Matan
Hilir Selatan, Tumbang Titi, Jelai Hulu, Delta Pawan, Muara Pawan, Benua Kayong, Hulu Sungai, Simpang Dua, Air Upas, Singkup,
Pemahan, Sungai Melayu Rayak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983242',
            'Peta Kayong Utara, Atlas Kayong Utara',
            NULL,
            '912.5983242 Peta Kayong Utara, Atlas Kayong Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sukadana, Simpang Hilir, Teluk Batang, Seponti, Pulau Maya, Kepulauan Karimata."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":52,"raw_title":"912.5983242 Peta Kayong Utara, Atlas Kayong Utara"}]'::jsonb,
            52,
            'Begitu juga peta/atlas Sukadana, Simpang Hilir, Teluk Batang, Seponti, Pulau Maya, Kepulauan Karimata.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983243',
            'Peta Melawi, Atlas Melawi',
            NULL,
            '912.5983243 Peta Melawi, Atlas Melawi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Belimbing, Nanga Pinoh, Ella Hilir, Menukung, Sayan, Tanah Pinoh, Sokan, Pinoh Utara, Pinoh Selatan,"},{"type":"note","text":"Belimbing Hulu, Tanah Pinoh Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":52,"raw_title":"912.5983243 Peta Melawi, Atlas Melawi"}]'::jsonb,
            52,
            'Begitu juga peta/atlas Belimbing, Nanga Pinoh, Ella Hilir, Menukung, Sayan, Tanah Pinoh, Sokan, Pinoh Utara, Pinoh Selatan,
Belimbing Hulu, Tanah Pinoh Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983251'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983251',
            'Peta Sanggau, Atlas Sanggau',
            NULL,
            '912.5983251 Peta Sanggau, Atlas Sanggau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kapuas, Mukok, Noyan, Jangkang, Bonti, Beduai, Sekayam, Kembayan, Parindu, Tayan Hulu, Tayan Hilir, Balai,"},{"type":"note","text":"Toba, Meliau, Entikong."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":53,"raw_title":"912.5983251 Peta Sanggau, Atlas Sanggau"}]'::jsonb,
            53,
            'Begitu juga peta/atlas Kapuas, Mukok, Noyan, Jangkang, Bonti, Beduai, Sekayam, Kembayan, Parindu, Tayan Hulu, Tayan Hilir, Balai,
Toba, Meliau, Entikong.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983252',
            'Peta Sekadau, Atlas Sekadau',
            NULL,
            '912.5983252 Peta Sekadau, Atlas Sekadau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sekadau Hilir, Sekadau Hulu, Nanga Taman, Nanga Mahap, Belitang Hilir, Belitang, Belitang Hulu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":53,"raw_title":"912.5983252 Peta Sekadau, Atlas Sekadau"}]'::jsonb,
            53,
            'Begitu juga peta/atlas Sekadau Hilir, Sekadau Hulu, Nanga Taman, Nanga Mahap, Belitang Hilir, Belitang, Belitang Hulu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983261'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983261',
            'Peta Sintang, Atlas Sintang',
            NULL,
            '912.5983261 Peta Sintang, Atlas Sintang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598326' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sintang, Tempunak, Sepauk, Ketaungu Hilir, Ketaungu Tengah, Ketaungu Hulu, Dedai, Kayan Hilir, Kayan Hulu,"},{"type":"note","text":"Serawai, Ambalau, Kelam Permai, Sungai Tebelian, Binjai Hulu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":53,"raw_title":"912.5983261 Peta Sintang, Atlas Sintang"}]'::jsonb,
            53,
            'Begitu juga peta/atlas Sintang, Tempunak, Sepauk, Ketaungu Hilir, Ketaungu Tengah, Ketaungu Hulu, Dedai, Kayan Hilir, Kayan Hulu,
Serawai, Ambalau, Kelam Permai, Sungai Tebelian, Binjai Hulu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983262',
            'Peta Kapuas Hulu, Atlas Kapuas Hulu',
            NULL,
            '912.5983262 Peta Kapuas Hulu, Atlas Kapuas Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598326' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Putussibau Utara, Bika, Embaloh Hilir, Embaloh Hulu, Bunut Hilir, Bunut Hulu, Jongkong, Hulu Gunung, Selimbau,"},{"type":"note","text":"Semiatu, Seberuang, Batang Lupar, Empanang, Badau, Silat Hilir, Silat Hulu, Putussibau Selatan, Kalis, Boyan Tanjung, Mentebah,"},{"type":"note","text":"Pengkadan, Suhaid, Puring Kencana."},{"type":"note","text":"Peta Kalimantan Tengah"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":53,"raw_title":"912.5983262 Peta Kapuas Hulu, Atlas Kapuas Hulu"}]'::jsonb,
            53,
            'Begitu juga peta/atlas Putussibau Utara, Bika, Embaloh Hilir, Embaloh Hulu, Bunut Hilir, Bunut Hulu, Jongkong, Hulu Gunung, Selimbau,
Semiatu, Seberuang, Batang Lupar, Empanang, Badau, Silat Hilir, Silat Hulu, Putussibau Selatan, Kalis, Boyan Tanjung, Mentebah,
Pengkadan, Suhaid, Puring Kencana.
Peta Kalimantan Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983411',
            'Peta Sukamara, Atlas Sukamara',
            NULL,
            '912.5983411 Peta Sukamara, Atlas Sukamara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sukamara, Jelai, Balai Riam, Pantai Lunci, Permata Kecubung."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":53,"raw_title":"912.5983411 Peta Sukamara, Atlas Sukamara"}]'::jsonb,
            53,
            'Begitu juga peta/atlas Sukamara, Jelai, Balai Riam, Pantai Lunci, Permata Kecubung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983412',
            'Peta Kotawaringin Barat, Atlas Kotawaringin Barat',
            NULL,
            '912.5983412 Peta Kotawaringin Barat, Atlas Kotawaringin Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kumai, Arut Selatan, Kotawaringin Lama, Arut Utara, Pangkalan Lada, Pangkalan Banteng."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":54,"raw_title":"912.5983412 Peta Kotawaringin Barat, Atlas Kotawaringin Barat"}]'::jsonb,
            54,
            'Begitu juga peta/atlas Kumai, Arut Selatan, Kotawaringin Lama, Arut Utara, Pangkalan Lada, Pangkalan Banteng.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983413'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983413',
            'Peta Lamandau, Atlas Lamandau',
            NULL,
            '912.5983413 Peta Lamandau, Atlas Lamandau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lamandau, Delang, Bulik, Bulik Timur, Menthobi Raya, Sematu Jaya, Belantikan Raya, Batang Kawa."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":54,"raw_title":"912.5983413 Peta Lamandau, Atlas Lamandau"}]'::jsonb,
            54,
            'Begitu juga peta/atlas Lamandau, Delang, Bulik, Bulik Timur, Menthobi Raya, Sematu Jaya, Belantikan Raya, Batang Kawa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983421',
            'Peta Seruyan, Atlas Seruyan',
            NULL,
            '912.5983421 Peta Seruyan, Atlas Seruyan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Seruyan Hilir, Seruyan Tengah, Danau Sembuluh, Hanau, Seruyan Hulu, Seruyan Hilir Timur, Seruyan Raya,"},{"type":"note","text":"Danau Seluluk, Batu Ampar, Suling Tambun, Sembuluh Raya, Natai Kelampai, Sepan Biha, Seruyan Hulu Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":54,"raw_title":"912.5983421 Peta Seruyan, Atlas Seruyan"}]'::jsonb,
            54,
            'Begitu juga peta/atlas Seruyan Hilir, Seruyan Tengah, Danau Sembuluh, Hanau, Seruyan Hulu, Seruyan Hilir Timur, Seruyan Raya,
Danau Seluluk, Batu Ampar, Suling Tambun, Sembuluh Raya, Natai Kelampai, Sepan Biha, Seruyan Hulu Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983422',
            'Peta Kotawaringin Timur, Atlas Kotawaringin Timur',
            NULL,
            '912.5983422 Peta Kotawaringin Timur, Atlas Kotawaringin Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Besi, Cempaga, Mentaya Hulu, Parenggean, Baamang, Mentawa Baru ketapang, Mentaya Hilir Utara,"},{"type":"note","text":"Mentaya Hilir Selatan, Pulau Hanaut, Antang Kalang, Teluk Sampit, Seranau, Cempaga Hulu, Telawang, Bukit Santuai, Tualan Hulu,"},{"type":"note","text":"Telaga Antang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":54,"raw_title":"912.5983422 Peta Kotawaringin Timur, Atlas Kotawaringin Timur"}]'::jsonb,
            54,
            'Begitu juga peta/atlas Kota Besi, Cempaga, Mentaya Hulu, Parenggean, Baamang, Mentawa Baru ketapang, Mentaya Hilir Utara,
Mentaya Hilir Selatan, Pulau Hanaut, Antang Kalang, Teluk Sampit, Seranau, Cempaga Hulu, Telawang, Bukit Santuai, Tualan Hulu,
Telaga Antang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983431',
            'Peta Katingan, Atlas Katingan',
            NULL,
            '912.5983431 Peta Katingan, Atlas Katingan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598343' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kampiang, Katingan Hilir, Tewang Sangalang Garing, Pulau Malan, Katingan Tengah, Sanaman Mantikei, Marikit,"},{"type":"note","text":"Katingan Hulu, Mendawai, Katingan Kuala, Tasik Payawan, Petak Malai, Bukit Raya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":54,"raw_title":"912.5983431 Peta Katingan, Atlas Katingan"}]'::jsonb,
            54,
            'Begitu juga peta/atlas Kampiang, Katingan Hilir, Tewang Sangalang Garing, Pulau Malan, Katingan Tengah, Sanaman Mantikei, Marikit,
Katingan Hulu, Mendawai, Katingan Kuala, Tasik Payawan, Petak Malai, Bukit Raya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983432',
            'Peta Gunung Mas, Atlas Gunung Mas',
            NULL,
            '912.5983432 Peta Gunung Mas, Atlas Gunung Mas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598343' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sepang Simin, Kurun, Tewah, Kahayan Hulu Utara, Rungan, Manuhing, Mihing Raya, Damang Batu, Miri"},{"type":"note","text":"Manasa, Rungan Hulu, Mahuning Raya, Rungan Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":54,"raw_title":"912.5983432 Peta Gunung Mas, Atlas Gunung Mas"}]'::jsonb,
            54,
            'Begitu juga peta/atlas Sepang Simin, Kurun, Tewah, Kahayan Hulu Utara, Rungan, Manuhing, Mihing Raya, Damang Batu, Miri
Manasa, Rungan Hulu, Mahuning Raya, Rungan Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983441',
            'Peta Palangka Raya, Atlas Palangka Raya',
            NULL,
            '912.5983441 Peta Palangka Raya, Atlas Palangka Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598344' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pahandut, Bukit Batu, Jekan Raya, Sabangau, Rakumpit."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":55,"raw_title":"912.5983441 Peta Palangka Raya, Atlas Palangka Raya"}]'::jsonb,
            55,
            'Begitu juga peta/atlas Pahandut, Bukit Batu, Jekan Raya, Sabangau, Rakumpit.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983442',
            'Peta Pulang Pisau, Atlas Pulang Pisau',
            NULL,
            '912.5983442 Peta Pulang Pisau, Atlas Pulang Pisau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598344' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pandih Batu, Kahayan Kuala, Kahayan Tengah, Banama Tingang, Kahayan Hilir, Maliku, Jabiren, Sebangau"},{"type":"note","text":"Kuala."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":55,"raw_title":"912.5983442 Peta Pulang Pisau, Atlas Pulang Pisau"}]'::jsonb,
            55,
            'Begitu juga peta/atlas Pandih Batu, Kahayan Kuala, Kahayan Tengah, Banama Tingang, Kahayan Hilir, Maliku, Jabiren, Sebangau
Kuala.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983443',
            'Peta Kapuas, Atlas Kapuas',
            NULL,
            '912.5983443 Peta Kapuas, Atlas Kapuas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598344' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Selat, Kapuas Hilir, Kapuas Timur, Kapuas Kuala, Kapuas Barat, Pulau Petak, Kapuas Murung, Basarang,"},{"type":"note","text":"Mantangai, Timpah, Kapuas Tengah, Kapuas Hulu, Tamban Catur, Pasak Talawang, Mandau Talawang, Dadahup, Bataguh."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":55,"raw_title":"912.5983443 Peta Kapuas, Atlas Kapuas"}]'::jsonb,
            55,
            'Begitu juga peta/atlas Selat, Kapuas Hilir, Kapuas Timur, Kapuas Kuala, Kapuas Barat, Pulau Petak, Kapuas Murung, Basarang,
Mantangai, Timpah, Kapuas Tengah, Kapuas Hulu, Tamban Catur, Pasak Talawang, Mandau Talawang, Dadahup, Bataguh.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983451'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983451',
            'Peta Barito Selatan, Atlas Barito Selatan',
            NULL,
            '912.5983451 Peta Barito Selatan, Atlas Barito Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Jenamas, Dusun Hilir, Karau Kuala, Dusun Utara, Gunung Bintang Awai, Dusun Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":55,"raw_title":"912.5983451 Peta Barito Selatan, Atlas Barito Selatan"}]'::jsonb,
            55,
            'Begitu juga peta/atlas Jenamas, Dusun Hilir, Karau Kuala, Dusun Utara, Gunung Bintang Awai, Dusun Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983452',
            'Peta Barito Timur, Atlas Barito Timur',
            NULL,
            '912.5983452 Peta Barito Timur, Atlas Barito Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Dusun Timur, Banua Lima, Patangkep Tutui, Awang, Dusun Tengah, Pematang Karau, Paju Epat, Raren Batuah,"},{"type":"note","text":"Paku, Karusen Janang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":55,"raw_title":"912.5983452 Peta Barito Timur, Atlas Barito Timur"}]'::jsonb,
            55,
            'Begitu juga peta/atlas Dusun Timur, Banua Lima, Patangkep Tutui, Awang, Dusun Tengah, Pematang Karau, Paju Epat, Raren Batuah,
Paku, Karusen Janang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983453'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983453',
            'Peta Barito Utara, Atlas Barito Utara',
            NULL,
            '912.5983453 Peta Barito Utara, Atlas Barito Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Montalat, Gunung Timang, Gunung Purei, Teweh Timur, Teweh Tengah, Lahei, Teweh Baru, Teweh Selatan, Lahei"},{"type":"note","text":"Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":55,"raw_title":"912.5983453 Peta Barito Utara, Atlas Barito Utara"}]'::jsonb,
            55,
            'Begitu juga peta/atlas Montalat, Gunung Timang, Gunung Purei, Teweh Timur, Teweh Tengah, Lahei, Teweh Baru, Teweh Selatan, Lahei
Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983454'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983454',
            'Peta Murung Raya, Atlas Murung Raya',
            NULL,
            '912.5983454 Peta Murung Raya, Atlas Murung Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Murung, Tanah Siang, Laung Tuhup, Permata Intan, Sumber Barito, Barito Tuhup Raya, Tanah Siang Selatan,"},{"type":"note","text":"Sungai Babuat, Seribu Riam, Uut Murung."},{"type":"note","text":"Peta Kalimantan Selatan"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":56,"raw_title":"912.5983454 Peta Murung Raya, Atlas Murung Raya"}]'::jsonb,
            56,
            'Begitu juga peta/atlas Murung, Tanah Siang, Laung Tuhup, Permata Intan, Sumber Barito, Barito Tuhup Raya, Tanah Siang Selatan,
Sungai Babuat, Seribu Riam, Uut Murung.
Peta Kalimantan Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983611'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983611',
            'Peta Banjarmasin, Atlas Banjarmasin',
            NULL,
            '912.5983611 Peta Banjarmasin, Atlas Banjarmasin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Banjarmasin Selatan, Banjarmasin Timur, Banjarmasin Barat, Banjarmasin Utara, Banjarmasin Tengah."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":56,"raw_title":"912.5983611 Peta Banjarmasin, Atlas Banjarmasin"}]'::jsonb,
            56,
            'Begitu juga peta/atlas Banjarmasin Selatan, Banjarmasin Timur, Banjarmasin Barat, Banjarmasin Utara, Banjarmasin Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983612'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983612',
            'Peta Tanah Laut, Atlas Tanah Laut',
            NULL,
            '912.5983612 Peta Tanah Laut, Atlas Tanah Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Takisung, Jorong, Pelaihari, Kurau, Bati Bati, Panyipatan, Kintap, Tambang Ulang, Batu Ampar, Bajuin, Bumi"},{"type":"note","text":"Makmur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":56,"raw_title":"912.5983612 Peta Tanah Laut, Atlas Tanah Laut"}]'::jsonb,
            56,
            'Begitu juga peta/atlas Takisung, Jorong, Pelaihari, Kurau, Bati Bati, Panyipatan, Kintap, Tambang Ulang, Batu Ampar, Bajuin, Bumi
Makmur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983613'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983613',
            'Peta Banjar Baru, Atlas Banjar Baru',
            NULL,
            '912.5983613 Peta Banjar Baru, Atlas Banjar Baru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Landasan Ulin, Cempaka, Banjarbaru Utara, Banjarbaru Selatan, Liang Anggang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":56,"raw_title":"912.5983613 Peta Banjar Baru, Atlas Banjar Baru"}]'::jsonb,
            56,
            'Begitu juga peta/atlas Landasan Ulin, Cempaka, Banjarbaru Utara, Banjarbaru Selatan, Liang Anggang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983614'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983614',
            'Peta Banjar, Atlas Banjar',
            NULL,
            '912.5983614 Peta Banjar, Atlas Banjar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Aluh Aluh, Kertak Hanyar, Gambut, Sungai Tabuk, Martapura, Karang Intan, Astambul, Simpang Empat,"},{"type":"note","text":"Pengarom, Sungai Pinang, Aranio, Mataraman, Beruntung Baru, Martapura Barat, Martapura Timur, Sambung Makmur, Paramasan,"},{"type":"note","text":"Telaga Bauntung, Tatah Makmur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":56,"raw_title":"912.5983614 Peta Banjar, Atlas Banjar"}]'::jsonb,
            56,
            'Begitu juga peta/atlas Aluh Aluh, Kertak Hanyar, Gambut, Sungai Tabuk, Martapura, Karang Intan, Astambul, Simpang Empat,
Pengarom, Sungai Pinang, Aranio, Mataraman, Beruntung Baru, Martapura Barat, Martapura Timur, Sambung Makmur, Paramasan,
Telaga Bauntung, Tatah Makmur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983621',
            'Peta Barito Kuala, Atlas Barito Kuala',
            NULL,
            '912.5983621 Peta Barito Kuala, Atlas Barito Kuala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tabunganen, Tamban, Anjir Pasar, Anjir Muara, Alalak, Mandastana, Rantau Badauh, Belawang, Cerbon,"},{"type":"note","text":"Bakumpai, Kuripan, Tabukan, Mekarsari, Barambai, Marabahan, Wanaraya, Jejangkit."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":56,"raw_title":"912.5983621 Peta Barito Kuala, Atlas Barito Kuala"}]'::jsonb,
            56,
            'Begitu juga peta/atlas Tabunganen, Tamban, Anjir Pasar, Anjir Muara, Alalak, Mandastana, Rantau Badauh, Belawang, Cerbon,
Bakumpai, Kuripan, Tabukan, Mekarsari, Barambai, Marabahan, Wanaraya, Jejangkit.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983622',
            'Peta Tapin, Atlas Tapin',
            NULL,
            '912.5983622 Peta Tapin, Atlas Tapin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Binuang, Tapin Selatan, Tapin Tengah, Tapin Utara, Candi Laras Selatan, Candi Laras Utara, Bakarangan, Piani,"},{"type":"note","text":"Bungur, Lokpaikat, Salam Babaris, Hatungun."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":57,"raw_title":"912.5983622 Peta Tapin, Atlas Tapin"}]'::jsonb,
            57,
            'Begitu juga peta/atlas Binuang, Tapin Selatan, Tapin Tengah, Tapin Utara, Candi Laras Selatan, Candi Laras Utara, Bakarangan, Piani,
Bungur, Lokpaikat, Salam Babaris, Hatungun.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983631'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983631',
            'Peta Hulu Sungai Selatan, Atlas Hulu Sungai Selatan',
            NULL,
            '912.5983631 Peta Hulu Sungai Selatan, Atlas Hulu Sungai Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sungai Raya, Padang Batung, Telaga Langsat, Angkinang, Kandangan, Simpur, Daha Selatan, Daha Utara,"},{"type":"note","text":"Kalumpang, Loksado, Daha Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":57,"raw_title":"912.5983631 Peta Hulu Sungai Selatan, Atlas Hulu Sungai Selatan"}]'::jsonb,
            57,
            'Begitu juga peta/atlas Sungai Raya, Padang Batung, Telaga Langsat, Angkinang, Kandangan, Simpur, Daha Selatan, Daha Utara,
Kalumpang, Loksado, Daha Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983632',
            'Peta Hulu Sungai Tengah, Atlas Hulu Sungai Tengah',
            NULL,
            '912.5983632 Peta Hulu Sungai Tengah, Atlas Hulu Sungai Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Haruyan, Batu Benawa, Labuan Amas Selatan, Labuan Amas Utara, Pandawan, Barabai, Batang Alai Selatan,"},{"type":"note","text":"Batang Alai Utara, Hantakan, Batang Alai Timur, Limpasu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":57,"raw_title":"912.5983632 Peta Hulu Sungai Tengah, Atlas Hulu Sungai Tengah"}]'::jsonb,
            57,
            'Begitu juga peta/atlas Haruyan, Batu Benawa, Labuan Amas Selatan, Labuan Amas Utara, Pandawan, Barabai, Batang Alai Selatan,
Batang Alai Utara, Hantakan, Batang Alai Timur, Limpasu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983633'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983633',
            'Peta Hulu Sungai Utara, Atlas Hulu Sungai Utara',
            NULL,
            '912.5983633 Peta Hulu Sungai Utara, Atlas Hulu Sungai Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Danau Panggung, Babirik, Sungai Pandan, Amuntai Selatan, Amuntai Tengah, Amuntai Utara, Banjang, Haur"},{"type":"note","text":"Gading, Paminggir, Sungai Tabukan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":57,"raw_title":"912.5983633 Peta Hulu Sungai Utara, Atlas Hulu Sungai Utara"}]'::jsonb,
            57,
            'Begitu juga peta/atlas Danau Panggung, Babirik, Sungai Pandan, Amuntai Selatan, Amuntai Tengah, Amuntai Utara, Banjang, Haur
Gading, Paminggir, Sungai Tabukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983641'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983641',
            'Peta Tabalong, Atlas Tabalong',
            NULL,
            '912.5983641 Peta Tabalong, Atlas Tabalong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Banua Lawas, Kelua, Tanta, Tanjung, Haruai, Murung Pudak, Muara Uya, Muara Harus, Pugaan, Upau, Jaro,"},{"type":"note","text":"Bintang Ara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":57,"raw_title":"912.5983641 Peta Tabalong, Atlas Tabalong"}]'::jsonb,
            57,
            'Begitu juga peta/atlas Banua Lawas, Kelua, Tanta, Tanjung, Haruai, Murung Pudak, Muara Uya, Muara Harus, Pugaan, Upau, Jaro,
Bintang Ara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983642'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983642',
            'Peta Balangan, Atlas Balangan',
            NULL,
            '912.5983642 Peta Balangan, Atlas Balangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Juai, Halong, Awayan, Batu Mandi, Lampihong, Paringin, Paringin Selatan, Tebing Tinggi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":58,"raw_title":"912.5983642 Peta Balangan, Atlas Balangan"}]'::jsonb,
            58,
            'Begitu juga peta/atlas Juai, Halong, Awayan, Batu Mandi, Lampihong, Paringin, Paringin Selatan, Tebing Tinggi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983651'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983651',
            'Peta Kotabaru, Atlas Kotabaru',
            NULL,
            '912.5983651 Peta Kotabaru, Atlas Kotabaru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598365' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pulausembilan, Pulaulaut Barat, Pulaulaut Selatan, Pulaulaut Timur, Pulausebuku, Pulaulaut Utara, Kelumpang"},{"type":"note","text":"Selatan, Kelumpang Hulu, Kelumpang Tengah, Kelumpang Utara, Pamukan Selatan, Sampanahan, Pamukan Utara, Hampang,"},{"type":"note","text":"Sungaidurian, Pulaulaut Tengah, Kelumpang Hilir, Kelumpang Barat, Pamukan Barat, Pulaulaut Kepulauan, Pulaulaut Tanjung Selayar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":58,"raw_title":"912.5983651 Peta Kotabaru, Atlas Kotabaru"}]'::jsonb,
            58,
            'Begitu juga peta/atlas Pulausembilan, Pulaulaut Barat, Pulaulaut Selatan, Pulaulaut Timur, Pulausebuku, Pulaulaut Utara, Kelumpang
Selatan, Kelumpang Hulu, Kelumpang Tengah, Kelumpang Utara, Pamukan Selatan, Sampanahan, Pamukan Utara, Hampang,
Sungaidurian, Pulaulaut Tengah, Kelumpang Hilir, Kelumpang Barat, Pamukan Barat, Pulaulaut Kepulauan, Pulaulaut Tanjung Selayar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983652'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983652',
            'Peta Tanah Bumbu, Atlas Tanah Bumbu',
            NULL,
            '912.5983652 Peta Tanah Bumbu, Atlas Tanah Bumbu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598365' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Batu Licin, Kusan Hilir, Sungai Loban, Satui, Kusan Hulu, Simpang Empat, Karang Bintang, Mantewe, Angsana,"},{"type":"note","text":"Kuranji."},{"type":"note","text":"Peta Kalimantan Timur"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":58,"raw_title":"912.5983652 Peta Tanah Bumbu, Atlas Tanah Bumbu"}]'::jsonb,
            58,
            'Begitu juga peta/atlas Batu Licin, Kusan Hilir, Sungai Loban, Satui, Kusan Hulu, Simpang Empat, Karang Bintang, Mantewe, Angsana,
Kuranji.
Peta Kalimantan Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983811',
            'Peta Balikpapan, Atlas Balikpapan',
            NULL,
            '912.5983811 Peta Balikpapan, Atlas Balikpapan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Balikpapan Timur, Balikpapan Barat, Balikpapan Utara, Balikpapan Tengah, Balikpapan Selatan, Balikpapan Kota."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":58,"raw_title":"912.5983811 Peta Balikpapan, Atlas Balikpapan"}]'::jsonb,
            58,
            'Begitu juga peta/atlas Balikpapan Timur, Balikpapan Barat, Balikpapan Utara, Balikpapan Tengah, Balikpapan Selatan, Balikpapan Kota.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983812',
            'Peta Paser, Atlas Paser',
            NULL,
            '912.5983812 Peta Paser, Atlas Paser',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Batu Sopang, Tanjung Harapan, Pasir Balengkong, Tanah Grogot, Kuaro, Long Ikis, Muara Komam, Long Kali,"},{"type":"note","text":"Batu Engau, Muara Samu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":58,"raw_title":"912.5983812 Peta Paser, Atlas Paser"}]'::jsonb,
            58,
            'Begitu juga peta/atlas Batu Sopang, Tanjung Harapan, Pasir Balengkong, Tanah Grogot, Kuaro, Long Ikis, Muara Komam, Long Kali,
Batu Engau, Muara Samu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983813',
            'Peta Penajam Paser Utara, Atlas Penajam Paser Utara',
            NULL,
            '912.5983813 Peta Penajam Paser Utara, Atlas Penajam Paser Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Penajam, Waru, Babulu, Sepaku."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":58,"raw_title":"912.5983813 Peta Penajam Paser Utara, Atlas Penajam Paser Utara"}]'::jsonb,
            58,
            'Begitu juga peta/atlas Penajam, Waru, Babulu, Sepaku.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983821',
            'Peta Kutai Barat, Atlas Kutai Barat',
            NULL,
            '912.5983821 Peta Kutai Barat, Atlas Kutai Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Long Iram, Melak, Barong Tongkok, Damai, Muara Lawa, Muara Pahu, Jempang, Bongan, Penyinggahan,"},{"type":"note","text":"Bentian Besar, Linggang Bigung, Nyuatan, Siluq Ngurai, Mook Manaar Bulam, Tering, Sekolaq Darat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":59,"raw_title":"912.5983821 Peta Kutai Barat, Atlas Kutai Barat"}]'::jsonb,
            59,
            'Begitu juga peta/atlas Long Iram, Melak, Barong Tongkok, Damai, Muara Lawa, Muara Pahu, Jempang, Bongan, Penyinggahan,
Bentian Besar, Linggang Bigung, Nyuatan, Siluq Ngurai, Mook Manaar Bulam, Tering, Sekolaq Darat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983822',
            'Peta Mahakam Ulu, Atlas Mahakam Ulu',
            NULL,
            '912.5983822 Peta Mahakam Ulu, Atlas Mahakam Ulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Long Bagun, Long Hubung, Laham, Long Apari, Long Pahangai."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":59,"raw_title":"912.5983822 Peta Mahakam Ulu, Atlas Mahakam Ulu"}]'::jsonb,
            59,
            'Begitu juga peta/atlas Long Bagun, Long Hubung, Laham, Long Apari, Long Pahangai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983831',
            'Peta Samarinda, Atlas Samarinda',
            NULL,
            '912.5983831 Peta Samarinda, Atlas Samarinda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Palaran, Samarinda Seberang, Samarinda Ulu, Samarinda Ilir, Samarinda Utara, Sungai Kunjang, Sambutan,"},{"type":"note","text":"Sungai Pinang, Samarinda Kota, Loa Janan Ilir."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":59,"raw_title":"912.5983831 Peta Samarinda, Atlas Samarinda"}]'::jsonb,
            59,
            'Begitu juga peta/atlas Palaran, Samarinda Seberang, Samarinda Ulu, Samarinda Ilir, Samarinda Utara, Sungai Kunjang, Sambutan,
Sungai Pinang, Samarinda Kota, Loa Janan Ilir.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983832',
            'Peta Kutai Kartanegara, Atlas Kutai Kartanegara',
            NULL,
            '912.5983832 Peta Kutai Kartanegara, Atlas Kutai Kartanegara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Muara Muntai, Loa Kulu, Loa Janan, Anggana, Muara Badak, Tenggarong, Sebulu, Kota Bangun, Kenohan,"},{"type":"note","text":"Kembang Janggut, Muara Kaman, Tabang, Samboja, Muara Jawa, Sanga Sanga, Tenggarong Seberang, Marang Kayu, Muara Wis."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":59,"raw_title":"912.5983832 Peta Kutai Kartanegara, Atlas Kutai Kartanegara"}]'::jsonb,
            59,
            'Begitu juga peta/atlas Muara Muntai, Loa Kulu, Loa Janan, Anggana, Muara Badak, Tenggarong, Sebulu, Kota Bangun, Kenohan,
Kembang Janggut, Muara Kaman, Tabang, Samboja, Muara Jawa, Sanga Sanga, Tenggarong Seberang, Marang Kayu, Muara Wis.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983833',
            'Peta Bontang, Atlas Bontang',
            NULL,
            '912.5983833 Peta Bontang, Atlas Bontang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bontang Utara, Bontang Selatan, Bontang Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":59,"raw_title":"912.5983833 Peta Bontang, Atlas Bontang"}]'::jsonb,
            59,
            'Begitu juga peta/atlas Bontang Utara, Bontang Selatan, Bontang Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983841',
            'Peta Kutai Timur, Atlas Kutai Timur',
            NULL,
            '912.5983841 Peta Kutai Timur, Atlas Kutai Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598384' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Muara Ancalong, Muara Wahau, Muara Bengkal, Sangatta Utara, Sangkulirang, Busang, Telen, Kombeng,"},{"type":"note","text":"Bengalon, Kaliorang, Sandaran, Sangatta Selatan, Teluk Pandan, Rantau Pulung, Kaubun, Karangan, Batu Ampar, Long Mesangat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":59,"raw_title":"912.5983841 Peta Kutai Timur, Atlas Kutai Timur"}]'::jsonb,
            59,
            'Begitu juga peta/atlas Muara Ancalong, Muara Wahau, Muara Bengkal, Sangatta Utara, Sangkulirang, Busang, Telen, Kombeng,
Bengalon, Kaliorang, Sandaran, Sangatta Selatan, Teluk Pandan, Rantau Pulung, Kaubun, Karangan, Batu Ampar, Long Mesangat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983842',
            'Peta Berau, Atlas Berau',
            NULL,
            '912.5983842 Peta Berau, Atlas Berau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598384' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kelay, Talisayan, Sambaliung, Segah, Tanjung Redeb, Gunung Tabur, Pulau Derawan, Biduk-Biduk, Teluk Bayur,"},{"type":"note","text":"Tabalar, Maratua, Batu Putih, Biatam."},{"type":"note","text":"Peta Kalimantan Utara"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":60,"raw_title":"912.5983842 Peta Berau, Atlas Berau"}]'::jsonb,
            60,
            'Begitu juga peta/atlas Kelay, Talisayan, Sambaliung, Segah, Tanjung Redeb, Gunung Tabur, Pulau Derawan, Biduk-Biduk, Teluk Bayur,
Tabalar, Maratua, Batu Putih, Biatam.
Peta Kalimantan Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983911'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983911',
            'Peta Tarakan, Atlas Tarakan',
            NULL,
            '912.5983911 Peta Tarakan, Atlas Tarakan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tarakan Barat, Tarakan Timur, Tarakan Utara, Tarakan Tengah."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":60,"raw_title":"912.5983911 Peta Tarakan, Atlas Tarakan"}]'::jsonb,
            60,
            'Begitu juga peta/atlas Tarakan Barat, Tarakan Timur, Tarakan Utara, Tarakan Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983912'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983912',
            'Peta Bulungan, Atlas Bulungan',
            NULL,
            '912.5983912 Peta Bulungan, Atlas Bulungan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Peso, Peso Hilir, Pulau Bunyu, Sekatak, Tanjung Palas, Tanjung Palas Barat, Tanjung Palas Tengah, Tanjung"},{"type":"note","text":"Palas Timur, Tanjung Palas Utara, Tanjung Selor."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":60,"raw_title":"912.5983912 Peta Bulungan, Atlas Bulungan"}]'::jsonb,
            60,
            'Begitu juga peta/atlas Peso, Peso Hilir, Pulau Bunyu, Sekatak, Tanjung Palas, Tanjung Palas Barat, Tanjung Palas Tengah, Tanjung
Palas Timur, Tanjung Palas Utara, Tanjung Selor.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983913'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983913',
            'Peta Tana Tidung, Atlas Tana Tidung',
            NULL,
            '912.5983913 Peta Tana Tidung, Atlas Tana Tidung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tana Lia (Tanah Lia), Sesayap Hilir, Sesayap."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":60,"raw_title":"912.5983913 Peta Tana Tidung, Atlas Tana Tidung"}]'::jsonb,
            60,
            'Begitu juga peta/atlas Tana Lia (Tanah Lia), Sesayap Hilir, Sesayap.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983921'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983921',
            'Peta Nunukan, Atlas Nunukan',
            NULL,
            '912.5983921 Peta Nunukan, Atlas Nunukan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598392' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sembakung, Sebuku, Sebatik Barat, Sebatik, Nunukan, Lumbis, Krayan Selatan, Krayan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":60,"raw_title":"912.5983921 Peta Nunukan, Atlas Nunukan"}]'::jsonb,
            60,
            'Begitu juga peta/atlas Sembakung, Sebuku, Sebatik Barat, Sebatik, Nunukan, Lumbis, Krayan Selatan, Krayan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5983932'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5983932',
            'Peta Malinau, Atlas Malinau',
            NULL,
            '912.5983932 Peta Malinau, Atlas Malinau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.59839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sungai Boh, Pujungan, Mentarang Hulu, Mentarang, Malinau Utara, Malinau Selatan, Malinau Kota, Malinau"},{"type":"note","text":"Barat, Kayan Selatan, Kayan Hulu, Kayan Hilir, Bahau Hulu."},{"type":"note","text":"Peta Sulawesi"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":61,"raw_title":"912.5983932 Peta Malinau, Atlas Malinau"}]'::jsonb,
            61,
            'Begitu juga peta/atlas Sungai Boh, Pujungan, Mentarang Hulu, Mentarang, Malinau Utara, Malinau Selatan, Malinau Kota, Malinau
Barat, Kayan Selatan, Kayan Hulu, Kayan Hilir, Bahau Hulu.
Peta Sulawesi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984211',
            'Peta Kepulauan Sangihe, Atlas Kepulauan Sangihe',
            NULL,
            '912.5984211 Peta Kepulauan Sangihe, Atlas Kepulauan Sangihe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598421' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tabukan Utara, Nusa Tabukan, Manganitu Selatan, Tatoareng, Tamako, Manganitu, Tabukan Tengah, Tabukan"},{"type":"note","text":"Selatan, Kendahe, Tahuna, Tabukan Selatan Tengah, Tabukan Selatan Tenggara, Tahuna Barat, Tahuna Timur."},{"type":"note","text":"Kepulauan Marore."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":61,"raw_title":"912.5984211 Peta Kepulauan Sangihe, Atlas Kepulauan Sangihe"}]'::jsonb,
            61,
            'Begitu juga peta/atlas Tabukan Utara, Nusa Tabukan, Manganitu Selatan, Tatoareng, Tamako, Manganitu, Tabukan Tengah, Tabukan
Selatan, Kendahe, Tahuna, Tabukan Selatan Tengah, Tabukan Selatan Tenggara, Tahuna Barat, Tahuna Timur.
Kepulauan Marore.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984212',
            'Peta Kepulauan Talaud, Atlas Kepulauan Talaud',
            NULL,
            '912.5984212 Peta Kepulauan Talaud, Atlas Kepulauan Talaud',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598421' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lirung, Beo, Rainis, Essang, Nanusa, Kabaruan, Melonguane, Gemeh, Damau, Tampan Amma, Salibabu,"},{"type":"note","text":"Kalongan, Miangas, Beo Utara, Pulutan, Melonguane Timur, Moronge, Beo Selatan, Essang Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":61,"raw_title":"912.5984212 Peta Kepulauan Talaud, Atlas Kepulauan Talaud"}]'::jsonb,
            61,
            'Begitu juga peta/atlas Lirung, Beo, Rainis, Essang, Nanusa, Kabaruan, Melonguane, Gemeh, Damau, Tampan Amma, Salibabu,
Kalongan, Miangas, Beo Utara, Pulutan, Melonguane Timur, Moronge, Beo Selatan, Essang Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984231',
            'Peta Minahasa Utara, Atlas Minahasa Utara',
            NULL,
            '912.5984231 Peta Minahasa Utara, Atlas Minahasa Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598423' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kema, Kauditan, Airmadidi, Wori, Dimembe, Likupang Barat, Likupang Timur, Kalawat, Talawaan, Likupang"},{"type":"note","text":"Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":62,"raw_title":"912.5984231 Peta Minahasa Utara, Atlas Minahasa Utara"}]'::jsonb,
            62,
            'Begitu juga peta/atlas Kema, Kauditan, Airmadidi, Wori, Dimembe, Likupang Barat, Likupang Timur, Kalawat, Talawaan, Likupang
Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984232',
            'Peta Bitung, Atlas Bitung',
            NULL,
            '912.5984232 Peta Bitung, Atlas Bitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598423' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lembeh Selatan, Madidir, Ranowulu, Aertembaga, Matuari, Girian, Maesa, Lembeh Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":62,"raw_title":"912.5984232 Peta Bitung, Atlas Bitung"}]'::jsonb,
            62,
            'Begitu juga peta/atlas Lembeh Selatan, Madidir, Ranowulu, Aertembaga, Matuari, Girian, Maesa, Lembeh Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984241',
            'Peta Manado, Atlas Manado',
            NULL,
            '912.5984241 Peta Manado, Atlas Manado',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598424' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bunaken, Tuminiting, Singkil, Wenang, Tikala, Sario, Wanea, Mapanget, Malalayang, Bunaken Kepulauan, Paal"},{"type":"note","text":"Dua."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":62,"raw_title":"912.5984241 Peta Manado, Atlas Manado"}]'::jsonb,
            62,
            'Begitu juga peta/atlas Bunaken, Tuminiting, Singkil, Wenang, Tikala, Sario, Wanea, Mapanget, Malalayang, Bunaken Kepulauan, Paal
Dua.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984242',
            'Peta Tomohon, Atlas Tomohon',
            NULL,
            '912.5984242 Peta Tomohon, Atlas Tomohon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598424' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tomohon Selatan, Tomohon Tengah, Tomohon Utara, Tomohon Barat, Tomohon Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":62,"raw_title":"912.5984242 Peta Tomohon, Atlas Tomohon"}]'::jsonb,
            62,
            'Begitu juga peta/atlas Tomohon Selatan, Tomohon Tengah, Tomohon Utara, Tomohon Barat, Tomohon Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984251'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984251',
            'Peta Minahasa, Atlas Minahasa',
            NULL,
            '912.5984251 Peta Minahasa, Atlas Minahasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tondano Barat, Tondano Timur, Eris, Kombi, Lembean Timur, Kakas, Tompaso, Remboken, Langowan Timur,"},{"type":"note","text":"Langowan Barat, Sonder, Kawangkoan, Pineleng, Tombulu, Tombariri, Tondano Utara, Langowan Selatan, Tondano Selatan, Langowan"},{"type":"note","text":"Utara, Kakas Barat, Kawangkoan Utara, Kawangkoan Barat, Mandolang, Tombariri Timur, Tompaso Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":62,"raw_title":"912.5984251 Peta Minahasa, Atlas Minahasa"}]'::jsonb,
            62,
            'Begitu juga peta/atlas Tondano Barat, Tondano Timur, Eris, Kombi, Lembean Timur, Kakas, Tompaso, Remboken, Langowan Timur,
Langowan Barat, Sonder, Kawangkoan, Pineleng, Tombulu, Tombariri, Tondano Utara, Langowan Selatan, Tondano Selatan, Langowan
Utara, Kakas Barat, Kawangkoan Utara, Kawangkoan Barat, Mandolang, Tombariri Timur, Tompaso Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984252',
            'Peta Minahasa Selatan, Atlas Minahasa Selatan',
            NULL,
            '912.5984252 Peta Minahasa Selatan, Atlas Minahasa Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Modoinding, Tompaso Baru, Ranoyapo, Motoling, Sinonsayang, Tenga, Amurang, Tumpaan, Kumelembuai,"},{"type":"note","text":"Maesaan, Amurang Barat, Amurang Timur, Tatapaan, Motoling Barat, Motoling Timur, Suluun Tareran."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":62,"raw_title":"912.5984252 Peta Minahasa Selatan, Atlas Minahasa Selatan"}]'::jsonb,
            62,
            'Begitu juga peta/atlas Modoinding, Tompaso Baru, Ranoyapo, Motoling, Sinonsayang, Tenga, Amurang, Tumpaan, Kumelembuai,
Maesaan, Amurang Barat, Amurang Timur, Tatapaan, Motoling Barat, Motoling Timur, Suluun Tareran.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984253'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984253',
            'Peta Minahasa Tenggara, Atlas Minahasa Tenggara',
            NULL,
            '912.5984253 Peta Minahasa Tenggara, Atlas Minahasa Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Ratahan, Pusomaen, Belang, Ratatotok, Tombatu, Touluaan, Touluaan Selatan, Silian Raya, Tombatu Timur,"},{"type":"note","text":"Tombatu Utara, Pasan, Ratahan Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":63,"raw_title":"912.5984253 Peta Minahasa Tenggara, Atlas Minahasa Tenggara"}]'::jsonb,
            63,
            'Begitu juga peta/atlas Ratahan, Pusomaen, Belang, Ratatotok, Tombatu, Touluaan, Touluaan Selatan, Silian Raya, Tombatu Timur,
Tombatu Utara, Pasan, Ratahan Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984261'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984261',
            'Peta Bolaang Mongondow, Atlas Bolaang Mongondow',
            NULL,
            '912.5984261 Peta Bolaang Mongondow, Atlas Bolaang Mongondow',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598426' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sang Tombolang, Dumoga Barat, Dumoga Timur, Dumoga Utara, Lolak, Bolaang, Lolayan, Passi Barat, Poigar,"},{"type":"note","text":"Passi Timur, Bolaang Timur, Bilalang, Dumoga, Dumoga Tenggara, Dumoga Tengah."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":63,"raw_title":"912.5984261 Peta Bolaang Mongondow, Atlas Bolaang Mongondow"}]'::jsonb,
            63,
            'Begitu juga peta/atlas Sang Tombolang, Dumoga Barat, Dumoga Timur, Dumoga Utara, Lolak, Bolaang, Lolayan, Passi Barat, Poigar,
Passi Timur, Bolaang Timur, Bilalang, Dumoga, Dumoga Tenggara, Dumoga Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984262',
            'Peta Bolaang Mongondow Utara, Atlas Bolaang Mongondow Utara',
            NULL,
            '912.5984262 Peta Bolaang Mongondow Utara, Atlas Bolaang Mongondow Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598426' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sangkub, Bintauna, Bolangitang Timur, Bolangitang Barat, Kaidipang, Pinogaluman."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":63,"raw_title":"912.5984262 Peta Bolaang Mongondow Utara, Atlas Bolaang Mongondow Utara"}]'::jsonb,
            63,
            'Begitu juga peta/atlas Sangkub, Bintauna, Bolangitang Timur, Bolangitang Barat, Kaidipang, Pinogaluman.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984263'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984263',
            'Peta Bolaang Mongondow Timur, Atlas Bolaang Mongondow Timur',
            NULL,
            '912.5984263 Peta Bolaang Mongondow Timur, Atlas Bolaang Mongondow Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598426' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tutuyan, Kotabunan, Nuangan, Modayag, Modayag Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":63,"raw_title":"912.5984263 Peta Bolaang Mongondow Timur, Atlas Bolaang Mongondow Timur"}]'::jsonb,
            63,
            'Begitu juga peta/atlas Tutuyan, Kotabunan, Nuangan, Modayag, Modayag Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984264'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984264',
            'Peta Bolaang Mongondow Selatan, Atlas Bolaang Mongondow Selatan',
            NULL,
            '912.5984264 Peta Bolaang Mongondow Selatan, Atlas Bolaang Mongondow Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598426' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bolaang Uki, Posigadan, Pinolosian, Pinolosian Tengah, Pinolosian Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":63,"raw_title":"912.5984264 Peta Bolaang Mongondow Selatan, Atlas Bolaang Mongondow Selatan"}]'::jsonb,
            63,
            'Begitu juga peta/atlas Bolaang Uki, Posigadan, Pinolosian, Pinolosian Tengah, Pinolosian Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984311',
            'Peta Bone Bolango, Atlas Bone Bolango',
            NULL,
            '912.5984311 Peta Bone Bolango, Atlas Bone Bolango',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598431' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tapa, Kabila, Suwawa, Bonepantai, Bulango Utara, Tilongkabila, Botupingge, Kabila Bone, Bone, Bone Raya,"},{"type":"note","text":"Suwawa Timur, Suwawa Selatan, Suwawa Tengah, Bulango Ulu, Bulango Selatan, Bulango Timur, Bulawa, Pinogu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":64,"raw_title":"912.5984311 Peta Bone Bolango, Atlas Bone Bolango"}]'::jsonb,
            64,
            'Begitu juga peta/atlas Tapa, Kabila, Suwawa, Bonepantai, Bulango Utara, Tilongkabila, Botupingge, Kabila Bone, Bone, Bone Raya,
Suwawa Timur, Suwawa Selatan, Suwawa Tengah, Bulango Ulu, Bulango Selatan, Bulango Timur, Bulawa, Pinogu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984312',
            'Peta Kota Gorontalo, Atlas Kota Gorontalo',
            NULL,
            '912.5984312 Peta Kota Gorontalo, Atlas Kota Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598431' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Barat, Kota Selatan, Kota Utara, Dungingi, Kota Timur, Kota Tengah, Sipatana, Dumbo Raya, Hulonthalangi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":64,"raw_title":"912.5984312 Peta Kota Gorontalo, Atlas Kota Gorontalo"}]'::jsonb,
            64,
            'Begitu juga peta/atlas Kota Barat, Kota Selatan, Kota Utara, Dungingi, Kota Timur, Kota Tengah, Sipatana, Dumbo Raya, Hulonthalangi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984321',
            'Peta Kabupaten Gorontalo, Atlas Kabupaten Gorontalo',
            NULL,
            '912.5984321 Peta Kabupaten Gorontalo, Atlas Kabupaten Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598432' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Limboto, Telaga, Batudaa, Tibawa, Batudaa Pantai, Boliyohuto, Telaga Biru, Bongomeme, Tolangohula,"},{"type":"note","text":"Mootilango, Pulubala, Limboto Barat, Tilango, Tabongo, Biluhu, Asparaga, Talaga Jaya, Bilato, Dungaliyo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":64,"raw_title":"912.5984321 Peta Kabupaten Gorontalo, Atlas Kabupaten Gorontalo"}]'::jsonb,
            64,
            'Begitu juga peta/atlas Limboto, Telaga, Batudaa, Tibawa, Batudaa Pantai, Boliyohuto, Telaga Biru, Bongomeme, Tolangohula,
Mootilango, Pulubala, Limboto Barat, Tilango, Tabongo, Biluhu, Asparaga, Talaga Jaya, Bilato, Dungaliyo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984322',
            'Peta Gorontalo Utara, Atlas Gorontalo Utara',
            NULL,
            '912.5984322 Peta Gorontalo Utara, Atlas Gorontalo Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598432' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Atinggola, Kwandang, Anggrek, Sumalata, Tolinggula, Gentuma Raya, Tomolito, Ponelo Kepulauan, Monano,"},{"type":"note","text":"Biau, Sumalata Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":64,"raw_title":"912.5984322 Peta Gorontalo Utara, Atlas Gorontalo Utara"}]'::jsonb,
            64,
            'Begitu juga peta/atlas Atinggola, Kwandang, Anggrek, Sumalata, Tolinggula, Gentuma Raya, Tomolito, Ponelo Kepulauan, Monano,
Biau, Sumalata Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984331',
            'Peta Boalemo, Atlas Boalemo',
            NULL,
            '912.5984331 Peta Boalemo, Atlas Boalemo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Paguyaman, Wonosari, Dulupi, Tilamuta, Mananggu, Botumoita, Paguyaman Pantai."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":64,"raw_title":"912.5984331 Peta Boalemo, Atlas Boalemo"}]'::jsonb,
            64,
            'Begitu juga peta/atlas Paguyaman, Wonosari, Dulupi, Tilamuta, Mananggu, Botumoita, Paguyaman Pantai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984332',
            'Peta Pohuwato, Atlas Pohuwato',
            NULL,
            '912.5984332 Peta Pohuwato, Atlas Pohuwato',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Popayato, Lemito, Randangan, Marisa, Paguat, Patilanggio, Taluditi, Dengilo, Buntulia, Duhiadaa, Wanggarasi,"},{"type":"note","text":"Popayato Timur, Popayato Barat."},{"type":"note","text":"Peta Sulawesi Tengah"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":64,"raw_title":"912.5984332 Peta Pohuwato, Atlas Pohuwato"}]'::jsonb,
            64,
            'Begitu juga peta/atlas Popayato, Lemito, Randangan, Marisa, Paguat, Patilanggio, Taluditi, Dengilo, Buntulia, Duhiadaa, Wanggarasi,
Popayato Timur, Popayato Barat.
Peta Sulawesi Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984411',
            'Peta Buol, Atlas Buol',
            NULL,
            '912.5984411 Peta Buol, Atlas Buol',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598441' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Momunu, Lakea, Bokat, Bunobogu, Paleleh, Biau, Tiloan, Bukal, Gadung, Karamat, Paleleh Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":65,"raw_title":"912.5984411 Peta Buol, Atlas Buol"}]'::jsonb,
            65,
            'Begitu juga peta/atlas Momunu, Lakea, Bokat, Bunobogu, Paleleh, Biau, Tiloan, Bukal, Gadung, Karamat, Paleleh Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984412',
            'Peta Toli Toli, Atlas Toli Toli',
            NULL,
            '912.5984412 Peta Toli Toli, Atlas Toli Toli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598441' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Dampal Selatan, Dampal Utara, Dondo, Basidondo, Ogodeide, Lampasio, Baolan, Galang, Toli Toli Utara, Dako"},{"type":"note","text":"Pemean."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":65,"raw_title":"912.5984412 Peta Toli Toli, Atlas Toli Toli"}]'::jsonb,
            65,
            'Begitu juga peta/atlas Dampal Selatan, Dampal Utara, Dondo, Basidondo, Ogodeide, Lampasio, Baolan, Galang, Toli Toli Utara, Dako
Pemean.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984421',
            'Peta Parigi Moutong, Atlas Parigi Moutong',
            NULL,
            '912.5984421 Peta Parigi Moutong, Atlas Parigi Moutong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598442' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Parigi, Ampibabo, Tinombo, Moutong, Tomini, Sausu, Bolano Lambunu, Kasimbar, Torue, Tinombo Selatan, Parigi"},{"type":"note","text":"Selatan, Mepanga, Toribulu, Taopa, Balinggi, Parigi Barat, Siniu, Palasa, Parigi Utara, Parigi Tengah, Bolano, Ongka Malino."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":65,"raw_title":"912.5984421 Peta Parigi Moutong, Atlas Parigi Moutong"}]'::jsonb,
            65,
            'Begitu juga peta/atlas Parigi, Ampibabo, Tinombo, Moutong, Tomini, Sausu, Bolano Lambunu, Kasimbar, Torue, Tinombo Selatan, Parigi
Selatan, Mepanga, Toribulu, Taopa, Balinggi, Parigi Barat, Siniu, Palasa, Parigi Utara, Parigi Tengah, Bolano, Ongka Malino.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984422',
            'Peta Donggala, Atlas Donggala',
            NULL,
            '912.5984422 Peta Donggala, Atlas Donggala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598442' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Rio Pakava, Dompelas Sojol, Banawa, Labuan, Sindue, Sirenja, Balaesang, Sojol, Banawa Selatan, Tanantovea,"},{"type":"note","text":"Panembani, Sindue Tombusabora, Sindue Tobata, Banawa Tengah, Balaesang Tanjung, Sojol Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":65,"raw_title":"912.5984422 Peta Donggala, Atlas Donggala"}]'::jsonb,
            65,
            'Begitu juga peta/atlas Rio Pakava, Dompelas Sojol, Banawa, Labuan, Sindue, Sirenja, Balaesang, Sojol, Banawa Selatan, Tanantovea,
Panembani, Sindue Tombusabora, Sindue Tobata, Banawa Tengah, Balaesang Tanjung, Sojol Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984431',
            'Peta Palu, Atlas Palu',
            NULL,
            '912.5984431 Peta Palu, Atlas Palu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598443' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Palu Timur, Palu Barat, Palu Selatan, Palu Utara, Ulujadi, Tatanga, Tawaeli, Mantikulore."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":65,"raw_title":"912.5984431 Peta Palu, Atlas Palu"}]'::jsonb,
            65,
            'Begitu juga peta/atlas Palu Timur, Palu Barat, Palu Selatan, Palu Utara, Ulujadi, Tatanga, Tawaeli, Mantikulore.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984432',
            'Peta Sigi, Atlas Sigi',
            NULL,
            '912.5984432 Peta Sigi, Atlas Sigi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598443' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sigi Biromaru, Palolo, Nokilalaki, Lindu, Kulawi, Kulawi Selatan, Pipikoro, Gumbasa, Dolo Selatan, Tanambulava,"},{"type":"note","text":"Dolo Barat, Dolo, Kinovaro, Marawola, Marawola Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":65,"raw_title":"912.5984432 Peta Sigi, Atlas Sigi"}]'::jsonb,
            65,
            'Begitu juga peta/atlas Sigi Biromaru, Palolo, Nokilalaki, Lindu, Kulawi, Kulawi Selatan, Pipikoro, Gumbasa, Dolo Selatan, Tanambulava,
Dolo Barat, Dolo, Kinovaro, Marawola, Marawola Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984441',
            'Peta Poso, Atlas Poso',
            NULL,
            '912.5984441 Peta Poso, Atlas Poso',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598444' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Poso Kota, Poso Pesisir, Lage, Pamona Puselemba, Pamona Timur, Pamona Selatan, Lore Utara, Lore Tengah,"},{"type":"note","text":"Lore Selatan, Poso Pesisir Utara, Poso Pesisir Selatan, Pamona Barat, Poso Kota Selatan, Poso Kota Utara, Lore Barat, Lore Timur,"},{"type":"note","text":"Lore Piore, Pamona Tenggara, Pamona Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":66,"raw_title":"912.5984441 Peta Poso, Atlas Poso"}]'::jsonb,
            66,
            'Begitu juga peta/atlas Poso Kota, Poso Pesisir, Lage, Pamona Puselemba, Pamona Timur, Pamona Selatan, Lore Utara, Lore Tengah,
Lore Selatan, Poso Pesisir Utara, Poso Pesisir Selatan, Pamona Barat, Poso Kota Selatan, Poso Kota Utara, Lore Barat, Lore Timur,
Lore Piore, Pamona Tenggara, Pamona Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984442',
            'Peta Morowali, Atlas Morowali',
            NULL,
            '912.5984442 Peta Morowali, Atlas Morowali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598444' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bungku Tengah, Bungku Selatan, Menui Kepulauan, Bungku Barat, Bumi Raya, Bahodopi, Wita Ponda, Bungku"},{"type":"note","text":"Pesisir, Bungku Timur, Petasia Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":66,"raw_title":"912.5984442 Peta Morowali, Atlas Morowali"}]'::jsonb,
            66,
            'Begitu juga peta/atlas Bungku Tengah, Bungku Selatan, Menui Kepulauan, Bungku Barat, Bumi Raya, Bahodopi, Wita Ponda, Bungku
Pesisir, Bungku Timur, Petasia Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984443',
            'Peta Morowali Utara, Atlas Morowali Utara',
            NULL,
            '912.5984443 Peta Morowali Utara, Atlas Morowali Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598444' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Petasia, Petasia Timur, Lembo Raya, Lembo, Mori Atas, Mori Utara, Soyo Jaya, Bungku Utara, Mamosalato."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":66,"raw_title":"912.5984443 Peta Morowali Utara, Atlas Morowali Utara"}]'::jsonb,
            66,
            'Begitu juga peta/atlas Petasia, Petasia Timur, Lembo Raya, Lembo, Mori Atas, Mori Utara, Soyo Jaya, Bungku Utara, Mamosalato.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984451'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984451',
            'Peta Banggai, Atlas Banggai',
            NULL,
            '912.5984451 Peta Banggai, Atlas Banggai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Batui, Bunta, Kintom, Luwuk, Lamala, Balantak, Pagimana, Bualemo, Toili, Masama, Luwuk Timur, Toili Barat,"},{"type":"note","text":"Nuhon, Moilong, Batui Selatan, Lobu, Simpang Raya, Balantak Selatan, Balantak Utara, Luwuk Selatan, Luwuk Utara, Mantoh, Nambo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":66,"raw_title":"912.5984451 Peta Banggai, Atlas Banggai"}]'::jsonb,
            66,
            'Begitu juga peta/atlas Batui, Bunta, Kintom, Luwuk, Lamala, Balantak, Pagimana, Bualemo, Toili, Masama, Luwuk Timur, Toili Barat,
Nuhon, Moilong, Batui Selatan, Lobu, Simpang Raya, Balantak Selatan, Balantak Utara, Luwuk Selatan, Luwuk Utara, Mantoh, Nambo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984452',
            'Peta Banggai Kepulauan, Atlas Banggai Kepulauan',
            NULL,
            '912.5984452 Peta Banggai Kepulauan, Atlas Banggai Kepulauan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Totikum, Tinangkung, Liang, Bulagi, Buko, Bulagi Selatan, Tinangkung Selatan, Totikum Selatan, Peling Tengah,"},{"type":"note","text":"Bulagi Utara, Buko Selatan, Tinangkung Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":66,"raw_title":"912.5984452 Peta Banggai Kepulauan, Atlas Banggai Kepulauan"}]'::jsonb,
            66,
            'Begitu juga peta/atlas Totikum, Tinangkung, Liang, Bulagi, Buko, Bulagi Selatan, Tinangkung Selatan, Totikum Selatan, Peling Tengah,
Bulagi Utara, Buko Selatan, Tinangkung Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984453'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984453',
            'Peta Banggai Laut, Atlas Banggai Laut',
            NULL,
            '912.5984453 Peta Banggai Laut, Atlas Banggai Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Banggai, Banggai Utara, Bokan Kepulauan, Bangkurung, labobo, Banggai Selatan, Banggai Tengah."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":66,"raw_title":"912.5984453 Peta Banggai Laut, Atlas Banggai Laut"}]'::jsonb,
            66,
            'Begitu juga peta/atlas Banggai, Banggai Utara, Bokan Kepulauan, Bangkurung, labobo, Banggai Selatan, Banggai Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984454'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984454',
            'Peta Tojo Una-Una, Atlas Tojo Una-Una',
            NULL,
            '912.5984454 Peta Tojo Una-Una, Atlas Tojo Una-Una',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Una Una, Togean, Walea Kepulauan, Ampana Tete, Ampana Kota, Ulubongka, Tojo Barat, Tojo, Walea Besar."},{"type":"note","text":"Peta Sulawesi Barat"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":67,"raw_title":"912.5984454 Peta Tojo Una-Una, Atlas Tojo Una-Una"}]'::jsonb,
            67,
            'Begitu juga peta/atlas Una Una, Togean, Walea Kepulauan, Ampana Tete, Ampana Kota, Ulubongka, Tojo Barat, Tojo, Walea Besar.
Peta Sulawesi Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984611'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984611',
            'Peta Mamuju Utara, Atlas Mamuju Utara',
            NULL,
            '912.5984611 Peta Mamuju Utara, Atlas Mamuju Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598461' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bambalamotu, Pasangkayu, Baras, Sarudu, Dapurang, Duripoku, Bulu Taba, Tikke Raya, Pedongga, Bambaira,"},{"type":"note","text":"Sarjo, Lariang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":67,"raw_title":"912.5984611 Peta Mamuju Utara, Atlas Mamuju Utara"}]'::jsonb,
            67,
            'Begitu juga peta/atlas Bambalamotu, Pasangkayu, Baras, Sarudu, Dapurang, Duripoku, Bulu Taba, Tikke Raya, Pedongga, Bambaira,
Sarjo, Lariang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984612'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984612',
            'Peta Mamuju, Atlas Mamuju',
            NULL,
            '912.5984612 Peta Mamuju, Atlas Mamuju',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598461' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mamuju, Tapalang, Kalukku, Kalumpang, Papalang, Sampaga, Tommo, Simboro dan Kepulauan, Tapalang Barat,"},{"type":"note","text":"Bonehau, Kep. Bala Balakang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":67,"raw_title":"912.5984612 Peta Mamuju, Atlas Mamuju"}]'::jsonb,
            67,
            'Begitu juga peta/atlas Mamuju, Tapalang, Kalukku, Kalumpang, Papalang, Sampaga, Tommo, Simboro dan Kepulauan, Tapalang Barat,
Bonehau, Kep. Bala Balakang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984621',
            'Peta Mamasa, Atlas Mamasa',
            NULL,
            '912.5984621 Peta Mamasa, Atlas Mamasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598462' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mambi, Aralle, Mamasa, Pana, Tabulahan, Sumarorong, Messawa, Sesenapadang, Tanduk Kalua, Tabang,"},{"type":"note","text":"Bambang, Balla, Nosu, Tawalian, Rantebulahan Timur, Buntumalangka, Mehalaan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":67,"raw_title":"912.5984621 Peta Mamasa, Atlas Mamasa"}]'::jsonb,
            67,
            'Begitu juga peta/atlas Mambi, Aralle, Mamasa, Pana, Tabulahan, Sumarorong, Messawa, Sesenapadang, Tanduk Kalua, Tabang,
Bambang, Balla, Nosu, Tawalian, Rantebulahan Timur, Buntumalangka, Mehalaan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984622',
            'Peta Mamuju Tengah, Atlas Mamuju Tengah',
            NULL,
            '912.5984622 Peta Mamuju Tengah, Atlas Mamuju Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598462' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tobadak, Pangale, Budong Budong, Topoyo, Karossa."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":67,"raw_title":"912.5984622 Peta Mamuju Tengah, Atlas Mamuju Tengah"}]'::jsonb,
            67,
            'Begitu juga peta/atlas Tobadak, Pangale, Budong Budong, Topoyo, Karossa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984631'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984631',
            'Peta Majene, Atlas Majene',
            NULL,
            '912.5984631 Peta Majene, Atlas Majene',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598463' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Banggae, Pamboang, Sendana, Malunda, Ulumunda, Tammerodo Sendana, Tubo Sendana, Banggae Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":68,"raw_title":"912.5984631 Peta Majene, Atlas Majene"}]'::jsonb,
            68,
            'Begitu juga peta/atlas Banggae, Pamboang, Sendana, Malunda, Ulumunda, Tammerodo Sendana, Tubo Sendana, Banggae Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984632',
            'Peta Polewali Mandar, Atlas Polewali Mandar',
            NULL,
            '912.5984632 Peta Polewali Mandar, Atlas Polewali Mandar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598463' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tinambung, Campalagian, Wonomulyo, Polewali, Tutar, Binuang, Tapango, Mapilli, Matangnga, Luyo, Limboro,"},{"type":"note","text":"Balanipa, Anreapi, Matakali, Allu, Bulo."},{"type":"note","text":"Peta Sulawesi Selatan"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":68,"raw_title":"912.5984632 Peta Polewali Mandar, Atlas Polewali Mandar"}]'::jsonb,
            68,
            'Begitu juga peta/atlas Tinambung, Campalagian, Wonomulyo, Polewali, Tutar, Binuang, Tapango, Mapilli, Matangnga, Luyo, Limboro,
Balanipa, Anreapi, Matakali, Allu, Bulo.
Peta Sulawesi Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984711'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984711',
            'Peta Luwu Utara, Atlas Luwu Utara',
            NULL,
            '912.5984711 Peta Luwu Utara, Atlas Luwu Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598471' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Malangke, Bone Bone, Masamba, Sabbang, Limbong, Sukamaju, Seko, Malangke Barat, Rampi, Mappedeceng,"},{"type":"note","text":"Baebunta, Tana Lili."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":68,"raw_title":"912.5984711 Peta Luwu Utara, Atlas Luwu Utara"}]'::jsonb,
            68,
            'Begitu juga peta/atlas Malangke, Bone Bone, Masamba, Sabbang, Limbong, Sukamaju, Seko, Malangke Barat, Rampi, Mappedeceng,
Baebunta, Tana Lili.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984712'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984712',
            'Peta Luwu Timur, Atlas Luwu Timur',
            NULL,
            '912.5984712 Peta Luwu Timur, Atlas Luwu Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598471' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mangkutana, Nuha, Towuti, Malili, Angkona, Wotu, Burau, Tomoni, Tomoni Timur, Kalaena, Wasuponda."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":68,"raw_title":"912.5984712 Peta Luwu Timur, Atlas Luwu Timur"}]'::jsonb,
            68,
            'Begitu juga peta/atlas Mangkutana, Nuha, Towuti, Malili, Angkona, Wotu, Burau, Tomoni, Tomoni Timur, Kalaena, Wasuponda.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984721'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984721',
            'Peta Luwu, Atlas Luwu',
            NULL,
            '912.5984721 Peta Luwu, Atlas Luwu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598472' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Basse Sangtempe, Larompong, Suli, Bajo, Bua Ponrang, Walenrang, Belopa, Bua, Lamasi, Larompong Selatan,"},{"type":"note","text":"Ponrang, Latimojong, Kamanre, Belopa Utara, Walenrang Barat, Walenrang Utara, Walenrang Timur, Lamasi Timur, Suli Barat, Bajo"},{"type":"note","text":"Barat, Ponrang Selatan, Basse Sangtempe Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":68,"raw_title":"912.5984721 Peta Luwu, Atlas Luwu"}]'::jsonb,
            68,
            'Begitu juga peta/atlas Basse Sangtempe, Larompong, Suli, Bajo, Bua Ponrang, Walenrang, Belopa, Bua, Lamasi, Larompong Selatan,
Ponrang, Latimojong, Kamanre, Belopa Utara, Walenrang Barat, Walenrang Utara, Walenrang Timur, Lamasi Timur, Suli Barat, Bajo
Barat, Ponrang Selatan, Basse Sangtempe Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984722'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984722',
            'Peta Palopo, Atlas Palopo',
            NULL,
            '912.5984722 Peta Palopo, Atlas Palopo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598472' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Wara, Wara Utara, Wara Selatan, Telluwanua, Wara Timur, Wara Barat, Sendana, Mungkajang, Bara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":68,"raw_title":"912.5984722 Peta Palopo, Atlas Palopo"}]'::jsonb,
            68,
            'Begitu juga peta/atlas Wara, Wara Utara, Wara Selatan, Telluwanua, Wara Timur, Wara Barat, Sendana, Mungkajang, Bara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984731'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984731',
            'Peta Tana Toraja, Atlas Tana Toraja',
            NULL,
            '912.5984731 Peta Tana Toraja, Atlas Tana Toraja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598473' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Saluputi, Bittuang, Bonggakaradeng, Makale, Simbuang, Rantetayo, Mengkendek, Sangalla, Gandangbatu"},{"type":"note","text":"Sillanan, Rembon, Makale Utara, Mappak, Makale Selatan, Masanda, Sanalla Selatan, Sangalla Utara, Malimbong Balepe, Rano,"},{"type":"note","text":"Kurra."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":69,"raw_title":"912.5984731 Peta Tana Toraja, Atlas Tana Toraja"}]'::jsonb,
            69,
            'Begitu juga peta/atlas Saluputi, Bittuang, Bonggakaradeng, Makale, Simbuang, Rantetayo, Mengkendek, Sangalla, Gandangbatu
Sillanan, Rembon, Makale Utara, Mappak, Makale Selatan, Masanda, Sanalla Selatan, Sangalla Utara, Malimbong Balepe, Rano,
Kurra.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984732'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984732',
            'Peta Toraja Utara, Atlas Toraja Utara',
            NULL,
            '912.5984732 Peta Toraja Utara, Atlas Toraja Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598473' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Rantepao, Sasean, Nanggala, Rindingallo, Buntao, Sa''dan, Sanggalangi, Sopai, Tikala, Balusu, Tallunglipu,"},{"type":"note","text":"Dende'' Piongan Napo, Buntu Pepasan, Baruppu, Kesu, Tondon, Bangkelekila, Rantebua, Sasean Suloara, Kapala Pitu, Awan Rante"},{"type":"note","text":"Karua."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":69,"raw_title":"912.5984732 Peta Toraja Utara, Atlas Toraja Utara"}]'::jsonb,
            69,
            'Begitu juga peta/atlas Rantepao, Sasean, Nanggala, Rindingallo, Buntao, Sa''dan, Sanggalangi, Sopai, Tikala, Balusu, Tallunglipu,
Dende'' Piongan Napo, Buntu Pepasan, Baruppu, Kesu, Tondon, Bangkelekila, Rantebua, Sasean Suloara, Kapala Pitu, Awan Rante
Karua.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984741'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984741',
            'Peta Enrekang, Atlas Enrekang',
            NULL,
            '912.5984741 Peta Enrekang, Atlas Enrekang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598474' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Maiwa, Enrekang, Baraka, Anggeraja, Alla, Bungin, Cendana, Curio, Malua, Buntu Batu, Masalle, Baroko."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":69,"raw_title":"912.5984741 Peta Enrekang, Atlas Enrekang"}]'::jsonb,
            69,
            'Begitu juga peta/atlas Maiwa, Enrekang, Baraka, Anggeraja, Alla, Bungin, Cendana, Curio, Malua, Buntu Batu, Masalle, Baroko.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984742'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984742',
            'Peta Pinrang, Atlas Pinrang',
            NULL,
            '912.5984742 Peta Pinrang, Atlas Pinrang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598474' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Matirro Sompe, Suppa, Mattiro Bulu, Watang Sawito, Patampanua, Duampanua, Lembang, Cempa, Tiroang,"},{"type":"note","text":"Lansirang, Paleteang, Batu Lappa."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":69,"raw_title":"912.5984742 Peta Pinrang, Atlas Pinrang"}]'::jsonb,
            69,
            'Begitu juga peta/atlas Matirro Sompe, Suppa, Mattiro Bulu, Watang Sawito, Patampanua, Duampanua, Lembang, Cempa, Tiroang,
Lansirang, Paleteang, Batu Lappa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984743'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984743',
            'Peta Sidenreng Rappang, Atlas Sidenreng Rappang',
            NULL,
            '912.5984743 Peta Sidenreng Rappang, Atlas Sidenreng Rappang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598474' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Panca Lautan, Tellu Limpoe, Watang Pulu, Baranti, Panca Rijang, Kulo, Maritengngae, WT. Sidenreng, Dua Pitue,"},{"type":"note","text":"Pitu Riawa, Pitu Raise."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":69,"raw_title":"912.5984743 Peta Sidenreng Rappang, Atlas Sidenreng Rappang"}]'::jsonb,
            69,
            'Begitu juga peta/atlas Panca Lautan, Tellu Limpoe, Watang Pulu, Baranti, Panca Rijang, Kulo, Maritengngae, WT. Sidenreng, Dua Pitue,
Pitu Riawa, Pitu Raise.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984751'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984751',
            'Peta Barru, Atlas Barru',
            NULL,
            '912.5984751 Peta Barru, Atlas Barru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tanete Riaja, Tanete Rilau, Barru, Soppeng Riaja, Mallusetasi, Pujananting, Balusu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":70,"raw_title":"912.5984751 Peta Barru, Atlas Barru"}]'::jsonb,
            70,
            'Begitu juga peta/atlas Tanete Riaja, Tanete Rilau, Barru, Soppeng Riaja, Mallusetasi, Pujananting, Balusu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984752'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984752',
            'Peta Pare Pare, Atlas Pare Pare',
            NULL,
            '912.5984752 Peta Pare Pare, Atlas Pare Pare',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bacukiki, Ujung, Soreang, Bacukiki Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":70,"raw_title":"912.5984752 Peta Pare Pare, Atlas Pare Pare"}]'::jsonb,
            70,
            'Begitu juga peta/atlas Bacukiki, Ujung, Soreang, Bacukiki Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984753'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984753',
            'Peta Soppeng, Atlas Soppeng',
            NULL,
            '912.5984753 Peta Soppeng, Atlas Soppeng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Marioriwawo, Liliraja, Lilirilau, Lalabata, Marioriawa, Donri Donri, Ganra, Citta."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":70,"raw_title":"912.5984753 Peta Soppeng, Atlas Soppeng"}]'::jsonb,
            70,
            'Begitu juga peta/atlas Marioriwawo, Liliraja, Lilirilau, Lalabata, Marioriawa, Donri Donri, Ganra, Citta.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984754'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984754',
            'Peta Pangkajene Kepulauan, Atlas Pangkajene Kepulauan',
            NULL,
            '912.5984754 Peta Pangkajene Kepulauan, Atlas Pangkajene Kepulauan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Liukang Tangaya, Liukang Kalmas, Liukang Tupabbiring, Pangkajene, Balocci, Bungoro, Labakkang, Marang,"},{"type":"note","text":"Segeri, Minasa Tene, Mandalle, Tondong Tallasa, Liukang Tupabbiring Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":70,"raw_title":"912.5984754 Peta Pangkajene Kepulauan, Atlas Pangkajene Kepulauan"}]'::jsonb,
            70,
            'Begitu juga peta/atlas Liukang Tangaya, Liukang Kalmas, Liukang Tupabbiring, Pangkajene, Balocci, Bungoro, Labakkang, Marang,
Segeri, Minasa Tene, Mandalle, Tondong Tallasa, Liukang Tupabbiring Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984761'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984761',
            'Peta Wajo, Atlas Wajo',
            NULL,
            '912.5984761 Peta Wajo, Atlas Wajo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598476' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sabangparu, Pammana, Takkalalla, Sajoanging, Majauleng, Tempe, Belawa, Tanasitolo, Maniangpajo,"},{"type":"note","text":"Pitumpanua, Bola, Penrang, Gilireng, Keera."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":70,"raw_title":"912.5984761 Peta Wajo, Atlas Wajo"}]'::jsonb,
            70,
            'Begitu juga peta/atlas Sabangparu, Pammana, Takkalalla, Sajoanging, Majauleng, Tempe, Belawa, Tanasitolo, Maniangpajo,
Pitumpanua, Bola, Penrang, Gilireng, Keera.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984762'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984762',
            'Peta Bone, Atlas Bone',
            NULL,
            '912.5984762 Peta Bone, Atlas Bone',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598476' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bontocani, Kahu, Kajuara, Salomekko, Tonra, Libureng, Mare, Sibulue, Barebbo, Cina, Ponre, Lappariaja,"},{"type":"note","text":"Lamuru, Ulaweng, Palakka, Awangpone, Tellu Siattinge, Ajangale, Dua Boccoe, Cenrana, Tanete Riattang, Tanete Riattang Barat,"},{"type":"note","text":"Tanete Riattang Timur, Amali, Tellulimpoe, Bengo, Patimpeng."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":70,"raw_title":"912.5984762 Peta Bone, Atlas Bone"}]'::jsonb,
            70,
            'Begitu juga peta/atlas Bontocani, Kahu, Kajuara, Salomekko, Tonra, Libureng, Mare, Sibulue, Barebbo, Cina, Ponre, Lappariaja,
Lamuru, Ulaweng, Palakka, Awangpone, Tellu Siattinge, Ajangale, Dua Boccoe, Cenrana, Tanete Riattang, Tanete Riattang Barat,
Tanete Riattang Timur, Amali, Tellulimpoe, Bengo, Patimpeng.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984771'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984771',
            'Peta Makassar, Atlas Makassar',
            NULL,
            '912.5984771 Peta Makassar, Atlas Makassar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598477' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mariso, Mamajang, Makasar, Ujung Pandang, Wajo, Bontoala, Tallo, Ujun Tanah, Panakukkang, Tamalate,"},{"type":"note","text":"Biringkanaya, Manggala, Rappocini, Tamalanrea."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":71,"raw_title":"912.5984771 Peta Makassar, Atlas Makassar"}]'::jsonb,
            71,
            'Begitu juga peta/atlas Mariso, Mamajang, Makasar, Ujung Pandang, Wajo, Bontoala, Tallo, Ujun Tanah, Panakukkang, Tamalate,
Biringkanaya, Manggala, Rappocini, Tamalanrea.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984772'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984772',
            'Peta Maros, Atlas Maros',
            NULL,
            '912.5984772 Peta Maros, Atlas Maros',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598477' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mandai, Camba, Bantimurung, Maros Baru, Bontoa, Mallawa, Tanralili, Marusu, Simbang, Cenrana, Tompobulu,"},{"type":"note","text":"Lau, Moncong Loe, Turikale."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":71,"raw_title":"912.5984772 Peta Maros, Atlas Maros"}]'::jsonb,
            71,
            'Begitu juga peta/atlas Mandai, Camba, Bantimurung, Maros Baru, Bontoa, Mallawa, Tanralili, Marusu, Simbang, Cenrana, Tompobulu,
Lau, Moncong Loe, Turikale.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984773'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984773',
            'Peta Gowa, Atlas Gowa',
            NULL,
            '912.5984773 Peta Gowa, Atlas Gowa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598477' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bontonompo, Bajeng, Tompobullu, Tinggimoncong, Parangloe, Bontomarannu, Palangga, Somba Upu, Bungaya,"},{"type":"note","text":"Tombolopao, Biringbulu, Barombong, Pattalasang, Manuju, Bontolempangang, Bontonompo Selatan, Parigi, Bajeng Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":71,"raw_title":"912.5984773 Peta Gowa, Atlas Gowa"}]'::jsonb,
            71,
            'Begitu juga peta/atlas Bontonompo, Bajeng, Tompobullu, Tinggimoncong, Parangloe, Bontomarannu, Palangga, Somba Upu, Bungaya,
Tombolopao, Biringbulu, Barombong, Pattalasang, Manuju, Bontolempangang, Bontonompo Selatan, Parigi, Bajeng Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984781'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984781',
            'Peta Takalar, Atlas Takalar',
            NULL,
            '912.5984781 Peta Takalar, Atlas Takalar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598478' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mappakasunggu, Mangarabombang, Polombangkeng Selatan, Polombangkeng Utara, Galesong Selatan,"},{"type":"note","text":"Galesong Utara, Pattallassang, Sanrobone, Galesong."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":71,"raw_title":"912.5984781 Peta Takalar, Atlas Takalar"}]'::jsonb,
            71,
            'Begitu juga peta/atlas Mappakasunggu, Mangarabombang, Polombangkeng Selatan, Polombangkeng Utara, Galesong Selatan,
Galesong Utara, Pattallassang, Sanrobone, Galesong.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [912.5982672 … 912.5984781] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
