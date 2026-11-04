-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [915.98282304 … 915.98485304] (Bagian 18 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98282304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98282304',
            'Perjalanan Wisata di Kabupaten Blitar',
            NULL,
            '915.98282304 Perjalanan Wisata di Kabupaten Blitar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982823' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wonodadi, Udanawu, Srengat, Kademangan, Bakung, Ponggok, Sanankulon, Wonotirto, Nglegok,"},{"type":"note","text":"Kanigoro, Garum, Sutojayan, Panggungrejo, Talun, Gandusari, Binangun, Wlingi, Doko, Kesamben, Wates, Selorejo, Selopuro"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":96,"raw_title":"915.98282304 Perjalanan Wisata di Kabupaten Blitar"}]'::jsonb,
            96,
            'Begitu juga tempat wisata/pariwisata Wonodadi, Udanawu, Srengat, Kademangan, Bakung, Ponggok, Sanankulon, Wonotirto, Nglegok,
Kanigoro, Garum, Sutojayan, Panggungrejo, Talun, Gandusari, Binangun, Wlingi, Doko, Kesamben, Wates, Selorejo, Selopuro'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98282404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98282404',
            'Perjalanan Wisata di Kota Blitar',
            NULL,
            '915.98282404 Perjalanan Wisata di Kota Blitar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kepanjenkidul, Sukorejo, Sananwetan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":96,"raw_title":"915.98282404 Perjalanan Wisata di Kota Blitar"}]'::jsonb,
            96,
            'Begitu juga tempat wisata/pariwisata Kepanjenkidul, Sukorejo, Sananwetan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98282504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98282504',
            'Perjalanan Wisata di Kabupaten Kediri',
            NULL,
            '915.98282504 Perjalanan Wisata di Kabupaten Kediri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982825' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Semen, Mojo, Kras, Ngadiluwih, Kandat, Wates, Ngancar, Puncu, Plosoklaten, Gurah, Pagu,"},{"type":"note","text":"Gampengrejo, Grogol, Papar, Purwoasri, Plemahan, Pare, Kepung, Kandangan, Tarokan, Kunjang, Banyakan, Ringinrejo, Kayen Kidul,"},{"type":"note","text":"Ngasem, Badas"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":97,"raw_title":"915.98282504 Perjalanan Wisata di Kabupaten Kediri"}]'::jsonb,
            97,
            'Begitu juga tempat wisata/pariwisata Semen, Mojo, Kras, Ngadiluwih, Kandat, Wates, Ngancar, Puncu, Plosoklaten, Gurah, Pagu,
Gampengrejo, Grogol, Papar, Purwoasri, Plemahan, Pare, Kepung, Kandangan, Tarokan, Kunjang, Banyakan, Ringinrejo, Kayen Kidul,
Ngasem, Badas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98282604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98282604',
            'Perjalanan Wisata di Kota Kediri',
            NULL,
            '915.98282604 Perjalanan Wisata di Kota Kediri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mojoroto, Kota, Pesantren"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":97,"raw_title":"915.98282604 Perjalanan Wisata di Kota Kediri"}]'::jsonb,
            97,
            'Begitu juga tempat wisata/pariwisata Mojoroto, Kota, Pesantren'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98282704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98282704',
            'Perjalanan Wisata di Kota Batu',
            NULL,
            '915.98282704 Perjalanan Wisata di Kota Batu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Batu, Bumiaji, Junrejo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":97,"raw_title":"915.98282704 Perjalanan Wisata di Kota Batu"}]'::jsonb,
            97,
            'Begitu juga tempat wisata/pariwisata Batu, Bumiaji, Junrejo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98282804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98282804',
            'Perjalanan Wisata di Kabupaten Lumajang',
            NULL,
            '915.98282804 Perjalanan Wisata di Kabupaten Lumajang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tempursari, Pronojiwo, Candipuro, Pasirian, Tempeh, Kunir, Yosowilangun, Rowokangkung,"},{"type":"note","text":"Tekung, Lumajang, Pasrujambe, Senduro, Gucialit, Padang, Sukodono, Kedungjajang, Jatiroto, Randuagung, Klakah, Ranuyoso,"},{"type":"note","text":"Sumbersuko"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":97,"raw_title":"915.98282804 Perjalanan Wisata di Kabupaten Lumajang"}]'::jsonb,
            97,
            'Begitu juga tempat wisata/pariwisata Tempursari, Pronojiwo, Candipuro, Pasirian, Tempeh, Kunir, Yosowilangun, Rowokangkung,
Tekung, Lumajang, Pasrujambe, Senduro, Gucialit, Padang, Sukodono, Kedungjajang, Jatiroto, Randuagung, Klakah, Ranuyoso,
Sumbersuko'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98283104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98283104',
            'Perjalanan Wisata di Kabupaten Madiun',
            NULL,
            '915.98283104 Perjalanan Wisata di Kabupaten Madiun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kebon Sari, Dolopo, Geger, Dagangan, Kare, Gemarang, Wungu, Madiun, Jiwan, Balerejo,"},{"type":"note","text":"Mejayan, Saradan, Pilangkenceng, Sawahan, Wonoasri"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":97,"raw_title":"915.98283104 Perjalanan Wisata di Kabupaten Madiun"}]'::jsonb,
            97,
            'Begitu juga tempat wisata/pariwisata Kebon Sari, Dolopo, Geger, Dagangan, Kare, Gemarang, Wungu, Madiun, Jiwan, Balerejo,
Mejayan, Saradan, Pilangkenceng, Sawahan, Wonoasri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98283204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98283204',
            'Perjalanan Wisata di Kota Madiun',
            NULL,
            '915.98283204 Perjalanan Wisata di Kota Madiun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kartoharjo, Manguharjo, Taman"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":97,"raw_title":"915.98283204 Perjalanan Wisata di Kota Madiun"}]'::jsonb,
            97,
            'Begitu juga tempat wisata/pariwisata Kartoharjo, Manguharjo, Taman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98283304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98283304',
            'Perjalanan Wisata di Ngawi',
            NULL,
            '915.98283304 Perjalanan Wisata di Ngawi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982833' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sine, Ngrambe, Jogorogo, Kendal, Geneng, Kwadungan, Karangjati, Padas, Ngawi, Paron,"},{"type":"note","text":"Kedunggalar, Widodaren, Mantingan, Pangkur, Bringin, Pitu, Karanganyar, Gerih, Kasreman"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":97,"raw_title":"915.98283304 Perjalanan Wisata di Ngawi"}]'::jsonb,
            97,
            'Begitu juga tempat wisata/pariwisata Sine, Ngrambe, Jogorogo, Kendal, Geneng, Kwadungan, Karangjati, Padas, Ngawi, Paron,
Kedunggalar, Widodaren, Mantingan, Pangkur, Bringin, Pitu, Karanganyar, Gerih, Kasreman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98283404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98283404',
            'Perjalanan Wisata di Nganjuk',
            NULL,
            '915.98283404 Perjalanan Wisata di Nganjuk',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sawahan, Ngetos, Berbek, Loceret, Pace, Prambon, Ngronggot, Kertosono, Patianrowo, Baron,"},{"type":"note","text":"Tanjunganom, Sukomoro, Nganjuk, Bagor, Wilangan, Rejoso, Gondang, Ngluyu, Lengkong, Jatikalen"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":98,"raw_title":"915.98283404 Perjalanan Wisata di Nganjuk"}]'::jsonb,
            98,
            'Begitu juga tempat wisata/pariwisata Sawahan, Ngetos, Berbek, Loceret, Pace, Prambon, Ngronggot, Kertosono, Patianrowo, Baron,
Tanjunganom, Sukomoro, Nganjuk, Bagor, Wilangan, Rejoso, Gondang, Ngluyu, Lengkong, Jatikalen'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98283504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98283504',
            'Perjalanan Wisata di Magetan',
            NULL,
            '915.98283504 Perjalanan Wisata di Magetan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982835' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Poncol, Parang, Lembeyan, Takeran, Kawedanan, Magetan, Plaosan, Panekan, Sukomoro,"},{"type":"note","text":"Bendo, Maospati, Barat, Karangrejo, Karas, Kartoharjo, Ngariboyo, Nguntoronadi, Sidorejo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":98,"raw_title":"915.98283504 Perjalanan Wisata di Magetan"}]'::jsonb,
            98,
            'Begitu juga tempat wisata/pariwisata Poncol, Parang, Lembeyan, Takeran, Kawedanan, Magetan, Plaosan, Panekan, Sukomoro,
Bendo, Maospati, Barat, Karangrejo, Karas, Kartoharjo, Ngariboyo, Nguntoronadi, Sidorejo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98284104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98284104',
            'Perjalanan Wisata di Bojonegoro',
            NULL,
            '915.98284104 Perjalanan Wisata di Bojonegoro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982841' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Ngraho, Tambakrejo, Ngambon, Ngasem, Bubulan, Dander, Sugihwaras, Kedungadem, Kepoh"},{"type":"note","text":"Baru, Baureno, Kanor, Sumberejo, Balen, Kapas, Bojonegoro, Kalitidu, Malo, Purwosari, Padangan, Kasiman, Temayang, Margomulyo,"},{"type":"note","text":"Trucuk, Sukosewu, Kedewan, Gondang, Sekar, Gayam"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":98,"raw_title":"915.98284104 Perjalanan Wisata di Bojonegoro"}]'::jsonb,
            98,
            'Begitu juga tempat wisata/pariwisata Ngraho, Tambakrejo, Ngambon, Ngasem, Bubulan, Dander, Sugihwaras, Kedungadem, Kepoh
Baru, Baureno, Kanor, Sumberejo, Balen, Kapas, Bojonegoro, Kalitidu, Malo, Purwosari, Padangan, Kasiman, Temayang, Margomulyo,
Trucuk, Sukosewu, Kedewan, Gondang, Sekar, Gayam'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98284204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98284204',
            'Perjalanan Wisata di Tuban',
            NULL,
            '915.98284204 Perjalanan Wisata di Tuban',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kenduruan, Jatirogo, Bangilan, Bancar, Senori, Tambakboyo, Singgahan, Kerek, Parengan,"},{"type":"note","text":"Montong, Soko, Jenu, Merakurak, Rengel, Semanding, Tuban, Plumpang, Palang, Widang, Grabagan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":98,"raw_title":"915.98284204 Perjalanan Wisata di Tuban"}]'::jsonb,
            98,
            'Begitu juga tempat wisata/pariwisata Kenduruan, Jatirogo, Bangilan, Bancar, Senori, Tambakboyo, Singgahan, Kerek, Parengan,
Montong, Soko, Jenu, Merakurak, Rengel, Semanding, Tuban, Plumpang, Palang, Widang, Grabagan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98284304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98284304',
            'Perjalanan Wisata di Lamongan',
            NULL,
            '915.98284304 Perjalanan Wisata di Lamongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982843' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sukorame, Bluluk, Modo, Ngimbang, Babat, Kedungpring, Brondong, Laren, Sekaran, Maduran,"},{"type":"note","text":"Sambeng, Sugio, Pucuk, Paciran, Solokuro, Mantup, Sukodadi, Karanggeneng, Kembangbahu, Kalitengah, Turi, Lamongan, Tikung,"},{"type":"note","text":"Karangbinangun, Deket, Glagah, Sarirejo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":98,"raw_title":"915.98284304 Perjalanan Wisata di Lamongan"}]'::jsonb,
            98,
            'Begitu juga tempat wisata/pariwisata Sukorame, Bluluk, Modo, Ngimbang, Babat, Kedungpring, Brondong, Laren, Sekaran, Maduran,
Sambeng, Sugio, Pucuk, Paciran, Solokuro, Mantup, Sukodadi, Karanggeneng, Kembangbahu, Kalitengah, Turi, Lamongan, Tikung,
Karangbinangun, Deket, Glagah, Sarirejo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98285104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98285104',
            'Perjalanan Wisata di Kabupaten Mojokerto',
            NULL,
            '915.98285104 Perjalanan Wisata di Kabupaten Mojokerto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982851' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Jatirejo, Gondang, Pacet, Trawas, Ngoro, Pungging, Kutorejo, Mojosari, Dlanggu, Bangsal, Puri,"},{"type":"note","text":"Trowulan, Sooko, Gedeg, Kemlagi, Jetis, Dawarblandong, Mojoanyar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":99,"raw_title":"915.98285104 Perjalanan Wisata di Kabupaten Mojokerto"}]'::jsonb,
            99,
            'Begitu juga tempat wisata/pariwisata Jatirejo, Gondang, Pacet, Trawas, Ngoro, Pungging, Kutorejo, Mojosari, Dlanggu, Bangsal, Puri,
Trowulan, Sooko, Gedeg, Kemlagi, Jetis, Dawarblandong, Mojoanyar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98285204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98285204',
            'Perjalanan Wisata di Kota Mojokerto',
            NULL,
            '915.98285204 Perjalanan Wisata di Kota Mojokerto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Prajurit Kulon, Magersari"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":99,"raw_title":"915.98285204 Perjalanan Wisata di Kota Mojokerto"}]'::jsonb,
            99,
            'Begitu juga geografi Prajurit Kulon, Magersari'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98285304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98285304',
            'Perjalanan Wisata di Jombang',
            NULL,
            '915.98285304 Perjalanan Wisata di Jombang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982853' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Perak, Gudo, Ngoro, Bareng, Wonosalam, Mojoagung, Mojowarno, Diwek, Jombang, Peterongan, Sumobito,"},{"type":"note","text":"Kesamben, Tembelang, Ploso, Plandaan, Kabuh, Kudu, Bandarkedungmulyo, Jogoroto, Megaluh, Ngusikan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":99,"raw_title":"915.98285304 Perjalanan Wisata di Jombang"}]'::jsonb,
            99,
            'Begitu juga geografi Perak, Gudo, Ngoro, Bareng, Wonosalam, Mojoagung, Mojowarno, Diwek, Jombang, Peterongan, Sumobito,
Kesamben, Tembelang, Ploso, Plandaan, Kabuh, Kudu, Bandarkedungmulyo, Jogoroto, Megaluh, Ngusikan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98285404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98285404',
            'Perjalanan Wisata di Gresik',
            NULL,
            '915.98285404 Perjalanan Wisata di Gresik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982854' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Dukun, Balongpanggang, Panceng, Benjeng, Duduksampeyan, Wringinanom, Ujungpangkah,"},{"type":"note","text":"Kedamean, Sidayu, Manyar, Cerme, Bungah, Menganti, Kebomas, Driyorejo, Gresik, Sangkapura, Tambak"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":99,"raw_title":"915.98285404 Perjalanan Wisata di Gresik"}]'::jsonb,
            99,
            'Begitu juga tempat wisata/pariwisata Dukun, Balongpanggang, Panceng, Benjeng, Duduksampeyan, Wringinanom, Ujungpangkah,
Kedamean, Sidayu, Manyar, Cerme, Bungah, Menganti, Kebomas, Driyorejo, Gresik, Sangkapura, Tambak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98286104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98286104',
            'Perjalanan Wisata di Surabaya',
            NULL,
            '915.98286104 Perjalanan Wisata di Surabaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982861' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Karangpilang, Wonocolo, Rungkut, Wonokromo, Tegalsari, Sawahan, Genteng, Gubeng, Sukolilo,"},{"type":"note","text":"Tambaksari, Simokerto, Pabean Cantikan, Bubutan, Tandes, Krembangan, Semampir, Kenjeran, Lakarsantri, Benowo, Wiyung, Dukuh"},{"type":"note","text":"Pakis, Gayungan, Jambangan, Tenggilis Mejoyo, Gunung Anyar, Mulyorejo, Sukomanunggal, Asem Rowo, Bulak, Pakal, Sambikerep"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":100,"raw_title":"915.98286104 Perjalanan Wisata di Surabaya"}]'::jsonb,
            100,
            'Begitu juga tempat wisata/pariwisata Karangpilang, Wonocolo, Rungkut, Wonokromo, Tegalsari, Sawahan, Genteng, Gubeng, Sukolilo,
Tambaksari, Simokerto, Pabean Cantikan, Bubutan, Tandes, Krembangan, Semampir, Kenjeran, Lakarsantri, Benowo, Wiyung, Dukuh
Pakis, Gayungan, Jambangan, Tenggilis Mejoyo, Gunung Anyar, Mulyorejo, Sukomanunggal, Asem Rowo, Bulak, Pakal, Sambikerep'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98286204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98286204',
            'Perjalanan Wisata di Sidoarjo',
            NULL,
            '915.98286204 Perjalanan Wisata di Sidoarjo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tarik, Prambon, Krembung, Porong, Jabon, Tanggulangin, Candi, Sidoarjo, Tulangan, Wonoayu,"},{"type":"note","text":"Krian, Balongbendo, Taman, Sukodono, Buduran, Gedangan, Sedati, Waru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":100,"raw_title":"915.98286204 Perjalanan Wisata di Sidoarjo"}]'::jsonb,
            100,
            'Begitu juga tempat wisata/pariwisata Tarik, Prambon, Krembung, Porong, Jabon, Tanggulangin, Candi, Sidoarjo, Tulangan, Wonoayu,
Krian, Balongbendo, Taman, Sukodono, Buduran, Gedangan, Sedati, Waru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98286304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98286304',
            'Perjalanan Wisata di Kabupaten Pasuruan',
            NULL,
            '915.98286304 Perjalanan Wisata di Kabupaten Pasuruan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982863' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Purwodadi, Tutur, Puspo, Lumbang, Pasrepan, Kejayan, Wonorejo, Purwosari, Sukorejo, Prigen,"},{"type":"note","text":"Pandaan, Gempol, Beji, Bangil, Rembang, Kraton, Pohjentrek, Gondangwetan, Winongan, Grati, Nguling, Lekok, Rejoso, Tosari"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":100,"raw_title":"915.98286304 Perjalanan Wisata di Kabupaten Pasuruan"}]'::jsonb,
            100,
            'Begitu juga tempat wisata/pariwisata Purwodadi, Tutur, Puspo, Lumbang, Pasrepan, Kejayan, Wonorejo, Purwosari, Sukorejo, Prigen,
Pandaan, Gempol, Beji, Bangil, Rembang, Kraton, Pohjentrek, Gondangwetan, Winongan, Grati, Nguling, Lekok, Rejoso, Tosari'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98286404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98286404',
            'Perjalanan Wisata di Kota Pasuruan',
            NULL,
            '915.98286404 Perjalanan Wisata di Kota Pasuruan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982864' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Gadingrejo, Purworejo, Bugul Kidul, Panggungrejo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":100,"raw_title":"915.98286404 Perjalanan Wisata di Kota Pasuruan"}]'::jsonb,
            100,
            'Begitu juga tempat wisata/pariwisata Gadingrejo, Purworejo, Bugul Kidul, Panggungrejo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98287104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98287104',
            'Perjalanan Wisata di Bondowoso',
            NULL,
            '915.98287104 Perjalanan Wisata di Bondowoso',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982871' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Maesan, Tamanan, Tlogosari, Sukosari, Pujer, Grujugan, Curahdami, Tenggarang, Wonosari,"},{"type":"note","text":"Tapen, Bondowoso, Wringin, Tegalampel, Klabang, Cermee, Prajekan, Pakem, Sumberwringin, Sempol, Binakal, Taman Krocok,"},{"type":"note","text":"Botolinggo, Jambesari Darus Sholah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":100,"raw_title":"915.98287104 Perjalanan Wisata di Bondowoso"}]'::jsonb,
            100,
            'Begitu juga tempat wisata/pariwisata Maesan, Tamanan, Tlogosari, Sukosari, Pujer, Grujugan, Curahdami, Tenggarang, Wonosari,
Tapen, Bondowoso, Wringin, Tegalampel, Klabang, Cermee, Prajekan, Pakem, Sumberwringin, Sempol, Binakal, Taman Krocok,
Botolinggo, Jambesari Darus Sholah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98287204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98287204',
            'Perjalanan Wisata di Situbondo',
            NULL,
            '915.98287204 Perjalanan Wisata di Situbondo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982872' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Jatibanteng, Besuki, Suboh, Mlandingan, Kendit, Panarukan, Situbondo, Panji, Mangaran,"},{"type":"note","text":"Kapongan, Arjasa, Jangkar, Asembagus, Banyuputih, Sumbermalang, Banyuglugur, Bungatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":100,"raw_title":"915.98287204 Perjalanan Wisata di Situbondo"}]'::jsonb,
            100,
            'Begitu juga tempat wisata/pariwisata Jatibanteng, Besuki, Suboh, Mlandingan, Kendit, Panarukan, Situbondo, Panji, Mangaran,
Kapongan, Arjasa, Jangkar, Asembagus, Banyuputih, Sumbermalang, Banyuglugur, Bungatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98287304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98287304',
            'Perjalanan Wisata di Kabupaten Probolinggo',
            NULL,
            '915.98287304 Perjalanan Wisata di Kabupaten Probolinggo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982873' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sukapura, Sumber, Kuripan, Bantaran, Leces, Banyuanyar, Tiris, Krucil, Gading, Pakuniran,"},{"type":"note","text":"Kotaanyar, Paiton, Besuk, Kraksaan, Krejengan, Pejarakan, Maron, Gending, Dringu, Tegalsiwalan, Sumberasih, Wonomerto, Tongas,"},{"type":"note","text":"Lumbang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":101,"raw_title":"915.98287304 Perjalanan Wisata di Kabupaten Probolinggo"}]'::jsonb,
            101,
            'Begitu juga tempat wisata/pariwisata Sukapura, Sumber, Kuripan, Bantaran, Leces, Banyuanyar, Tiris, Krucil, Gading, Pakuniran,
Kotaanyar, Paiton, Besuk, Kraksaan, Krejengan, Pejarakan, Maron, Gending, Dringu, Tegalsiwalan, Sumberasih, Wonomerto, Tongas,
Lumbang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98287404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98287404',
            'Perjalanan Wisata di Probolinggo',
            NULL,
            '915.98287404 Perjalanan Wisata di Probolinggo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982874' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kademangan, Wonoasih, Mayangan, Kanigaran, Kedopak"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":101,"raw_title":"915.98287404 Perjalanan Wisata di Probolinggo"}]'::jsonb,
            101,
            'Begitu juga tempat wisata/pariwisata Kademangan, Wonoasih, Mayangan, Kanigaran, Kedopak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98288104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98288104',
            'Perjalanan Wisata di Jember',
            NULL,
            '915.98288104 Perjalanan Wisata di Jember',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Jombang, Kencong, Sumberbaru, Gumukmas, Umbulsari, Tanggul, Semboro, Puger, Bangsalsari,"},{"type":"note","text":"Balung, Wuluhan, Ambulu, Rambipuji, Panti, Sukorambi, Jenggawah, Ajung, Tempurejo, Kaliwates, Patrang, Sumbersari, Arjasa,"},{"type":"note","text":"Mumbulsari, Pakusari, Jelbuk, Mayang, Kalisat, Ledokombo, Sukowono, Silo, Sumberjambe"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":101,"raw_title":"915.98288104 Perjalanan Wisata di Jember"}]'::jsonb,
            101,
            'Begitu juga tempat wisata/pariwisata Jombang, Kencong, Sumberbaru, Gumukmas, Umbulsari, Tanggul, Semboro, Puger, Bangsalsari,
Balung, Wuluhan, Ambulu, Rambipuji, Panti, Sukorambi, Jenggawah, Ajung, Tempurejo, Kaliwates, Patrang, Sumbersari, Arjasa,
Mumbulsari, Pakusari, Jelbuk, Mayang, Kalisat, Ledokombo, Sukowono, Silo, Sumberjambe'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98288204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98288204',
            'Perjalanan Wisata di Banyuwangi',
            NULL,
            '915.98288204 Perjalanan Wisata di Banyuwangi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982882' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pesanggaran, Bangorejo, Purwoharjom Tegaldlimo, Muncar, Cluring, Gambiran, Srono, Genteng,"},{"type":"note","text":"Glenmore, Kalibaru, Singojuruh, Rogojampi, Kabat, Glagah, Banyuwangi, Giri, Wongsorejo, Songgon, Sempu, Kalipuro, Siliragung,"},{"type":"note","text":"Tegalsari, Licin"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":101,"raw_title":"915.98288204 Perjalanan Wisata di Banyuwangi"}]'::jsonb,
            101,
            'Begitu juga tempat wisata/pariwisata Pesanggaran, Bangorejo, Purwoharjom Tegaldlimo, Muncar, Cluring, Gambiran, Srono, Genteng,
Glenmore, Kalibaru, Singojuruh, Rogojampi, Kabat, Glagah, Banyuwangi, Giri, Wongsorejo, Songgon, Sempu, Kalipuro, Siliragung,
Tegalsari, Licin'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98289104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98289104',
            'Perjalanan Wisata di Bangkalan',
            NULL,
            '915.98289104 Perjalanan Wisata di Bangkalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982891' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bangkalan, Socah, Burneh, Kamal, Arosbaya, Geger, Klampis, Sepulu, Tanjung Bumi, Kokop,"},{"type":"note","text":"Kwanyar, Labang, Tanah Merah, Tragah, Blega, Modung, Konang, Galis"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":101,"raw_title":"915.98289104 Perjalanan Wisata di Bangkalan"}]'::jsonb,
            101,
            'Begitu juga tempat wisata/pariwisata Bangkalan, Socah, Burneh, Kamal, Arosbaya, Geger, Klampis, Sepulu, Tanjung Bumi, Kokop,
Kwanyar, Labang, Tanah Merah, Tragah, Blega, Modung, Konang, Galis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98289204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98289204',
            'Perjalanan Wisata di Sampang',
            NULL,
            '915.98289204 Perjalanan Wisata di Sampang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982892' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sreseh, Torjun, Sampang, Camplong, Omben, Kedungdung, Jrengik, Tambelangan, Banyuates,"},{"type":"note","text":"Robatal, Sokobanah, Ketapang, Pangarengan, Karangpenang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":101,"raw_title":"915.98289204 Perjalanan Wisata di Sampang"}]'::jsonb,
            101,
            'Begitu juga tempat wisata/pariwisata Sreseh, Torjun, Sampang, Camplong, Omben, Kedungdung, Jrengik, Tambelangan, Banyuates,
Robatal, Sokobanah, Ketapang, Pangarengan, Karangpenang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98321104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98321104',
            'Perjalanan Wisata di Sambas',
            NULL,
            '915.98321104 Perjalanan Wisata di Sambas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983211' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sambas, Teluk Keramat, Jawai, Tebas, Pemangkat, Sejangkung, Selakau, Paloh, Sajingan Besar,"},{"type":"note","text":"Subah, Galing, Tekarang, Semparuk, Jawai Selatan, Sebawi, Sajad, Tangaran, Selakau Timur, Salatiga"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":105,"raw_title":"915.98321104 Perjalanan Wisata di Sambas"}]'::jsonb,
            105,
            'Begitu juga tempat wisata/pariwisata Sambas, Teluk Keramat, Jawai, Tebas, Pemangkat, Sejangkung, Selakau, Paloh, Sajingan Besar,
Subah, Galing, Tekarang, Semparuk, Jawai Selatan, Sebawi, Sajad, Tangaran, Selakau Timur, Salatiga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98321204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98321204',
            'Perjalanan Wisata di Singkawang',
            NULL,
            '915.98321204 Perjalanan Wisata di Singkawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983212' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Singkawang Tengah, Singkawang Barat, Singkawang Timur, Singkawang Utara, Singkawang"},{"type":"note","text":"Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":105,"raw_title":"915.98321204 Perjalanan Wisata di Singkawang"}]'::jsonb,
            105,
            'Begitu juga tempat wisata/pariwisata Singkawang Tengah, Singkawang Barat, Singkawang Timur, Singkawang Utara, Singkawang
Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98322104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98322104',
            'Perjalanan Wisata di Bengkayang',
            NULL,
            '915.98322104 Perjalanan Wisata di Bengkayang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983221' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sungai Raya, Samalantan, Ledo, Bengkayang, Seluas, Sanggau Ledo, Jagoi Babang, Monterado,"},{"type":"note","text":"Teriak, Suti Semarang, Capkala, Siding, Lumar, Sungai Betung, Sungai Raya Kepulauan, Lembah Bawang, Tujuh Belas"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":106,"raw_title":"915.98322104 Perjalanan Wisata di Bengkayang"}]'::jsonb,
            106,
            'Begitu juga tempat wisata/pariwisata Sungai Raya, Samalantan, Ledo, Bengkayang, Seluas, Sanggau Ledo, Jagoi Babang, Monterado,
Teriak, Suti Semarang, Capkala, Siding, Lumar, Sungai Betung, Sungai Raya Kepulauan, Lembah Bawang, Tujuh Belas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98322204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98322204',
            'Perjalanan Wisata di Landak',
            NULL,
            '915.98322204 Perjalanan Wisata di Landak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Ngabang, Mempawah Hulu, Menjalin, Mandor, Air Besar, Menyuke, Sengah Temila, Meranti, Kuala"},{"type":"note","text":"Behe, Sebangki, Jelimpo, Banyuke Hulu, Sompak"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":106,"raw_title":"915.98322204 Perjalanan Wisata di Landak"}]'::jsonb,
            106,
            'Begitu juga tempat wisata/pariwisata Ngabang, Mempawah Hulu, Menjalin, Mandor, Air Besar, Menyuke, Sengah Temila, Meranti, Kuala
Behe, Sebangki, Jelimpo, Banyuke Hulu, Sompak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98323204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98323204',
            'Perjalanan Wisata di Kota Pontianak',
            NULL,
            '915.98323204 Perjalanan Wisata di Kota Pontianak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pontianak Selatan, Pontianak Timur, Pontianak Barat, Pontianak Utara, Pontianak Kota, Pontianak"},{"type":"note","text":"Tenggara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":106,"raw_title":"915.98323204 Perjalanan Wisata di Kota Pontianak"}]'::jsonb,
            106,
            'Begitu juga tempat wisata/pariwisata Pontianak Selatan, Pontianak Timur, Pontianak Barat, Pontianak Utara, Pontianak Kota, Pontianak
Tenggara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98323304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98323304',
            'Perjalanan Wisata di Kubu Raya',
            NULL,
            '915.98323304 Perjalanan Wisata di Kubu Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sungai Raya, Kuala Mandor-B, Sungai Ambawang, Terentang, Batu Ampar, Kubu, Rasau Jaya,"},{"type":"note","text":"Teluk Pakedai, Sungai Kakap"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":106,"raw_title":"915.98323304 Perjalanan Wisata di Kubu Raya"}]'::jsonb,
            106,
            'Begitu juga tempat wisata/pariwisata Sungai Raya, Kuala Mandor-B, Sungai Ambawang, Terentang, Batu Ampar, Kubu, Rasau Jaya,
Teluk Pakedai, Sungai Kakap'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98324104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98324104',
            'Perjalanan Wisata di Ketapang',
            NULL,
            '915.98324104 Perjalanan Wisata di Ketapang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Matan Hilir Hulu, Marau, Manis Mata, Kendawangan, Sandai, Sungai Laur, Simpang Hulu, Nanga"},{"type":"note","text":"Tayap, Matan Hilir Selatan, Tumbang Titi, Jelai Hulu, Delta Pawan, Muara Pawan, Benua Kayong, Hulu Sungai, Simpang Dua, Air Upas,"},{"type":"note","text":"Singkup, Pemahan, Sungai Melayu Rayak"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":106,"raw_title":"915.98324104 Perjalanan Wisata di Ketapang"}]'::jsonb,
            106,
            'Begitu juga tempat wisata/pariwisata Matan Hilir Hulu, Marau, Manis Mata, Kendawangan, Sandai, Sungai Laur, Simpang Hulu, Nanga
Tayap, Matan Hilir Selatan, Tumbang Titi, Jelai Hulu, Delta Pawan, Muara Pawan, Benua Kayong, Hulu Sungai, Simpang Dua, Air Upas,
Singkup, Pemahan, Sungai Melayu Rayak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98324204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98324204',
            'Perjalanan Wisata di Kayong Utara',
            NULL,
            '915.98324204 Perjalanan Wisata di Kayong Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sukadana, Simpang Hilir, Teluk Batang, Seponti, Pulau Maya, Kepulauan Karimata"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":107,"raw_title":"915.98324204 Perjalanan Wisata di Kayong Utara"}]'::jsonb,
            107,
            'Begitu juga tempat wisata/pariwisata Sukadana, Simpang Hilir, Teluk Batang, Seponti, Pulau Maya, Kepulauan Karimata'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98324304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98324304',
            'Perjalanan Wisata di Melawi',
            NULL,
            '915.98324304 Perjalanan Wisata di Melawi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Belimbing, Nanga Pinoh, Ella Hilir, Menukung, Sayan, Tanah Pinoh, Sokan, Pinoh Utara, Pinoh"},{"type":"note","text":"Selatan, Belimbing Hulu, Tanah Pinoh Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":107,"raw_title":"915.98324304 Perjalanan Wisata di Melawi"}]'::jsonb,
            107,
            'Begitu juga tempat wisata/pariwisata Belimbing, Nanga Pinoh, Ella Hilir, Menukung, Sayan, Tanah Pinoh, Sokan, Pinoh Utara, Pinoh
Selatan, Belimbing Hulu, Tanah Pinoh Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98325104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98325104',
            'Perjalanan Wisata di Sanggau',
            NULL,
            '915.98325104 Perjalanan Wisata di Sanggau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983251' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kapuas, Mukok, Noyan, Jangkang, Bonti, Beduai, Sekayam, Kembayan, Parindu, Tayan Hulu,"},{"type":"note","text":"Tayan Hilir, Balai, Toba, Meliau, Entikong"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":107,"raw_title":"915.98325104 Perjalanan Wisata di Sanggau"}]'::jsonb,
            107,
            'Begitu juga tempat wisata/pariwisata Kapuas, Mukok, Noyan, Jangkang, Bonti, Beduai, Sekayam, Kembayan, Parindu, Tayan Hulu,
Tayan Hilir, Balai, Toba, Meliau, Entikong'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98325204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98325204',
            'Perjalanan Wisata di Sekadau',
            NULL,
            '915.98325204 Perjalanan Wisata di Sekadau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983252' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sekadau Hilir, Sekadau Hulu, Nanga Taman, Nanga Mahap, Belitang Hilir, Belitang, Belitang Hulu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":107,"raw_title":"915.98325204 Perjalanan Wisata di Sekadau"}]'::jsonb,
            107,
            'Begitu juga tempat wisata/pariwisata Sekadau Hilir, Sekadau Hulu, Nanga Taman, Nanga Mahap, Belitang Hilir, Belitang, Belitang Hulu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98326104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98326104',
            'Perjalanan Wisata di Sintang',
            NULL,
            '915.98326104 Perjalanan Wisata di Sintang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sintang, Tempunak, Sepauk, Ketaungu Hilir, Ketaungu Tengah, Ketaungu Hulu, Dedai, Kayan Hilir,"},{"type":"note","text":"Kayan Hulu, Serawai, Ambalau, Kelam Permai, Sungai Tebelian, Binjai Hulu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":107,"raw_title":"915.98326104 Perjalanan Wisata di Sintang"}]'::jsonb,
            107,
            'Begitu juga tempat wisata/pariwisata Sintang, Tempunak, Sepauk, Ketaungu Hilir, Ketaungu Tengah, Ketaungu Hulu, Dedai, Kayan Hilir,
Kayan Hulu, Serawai, Ambalau, Kelam Permai, Sungai Tebelian, Binjai Hulu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98326204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98326204',
            'Perjalanan Wisata di Kapuas Hulu',
            NULL,
            '915.98326204 Perjalanan Wisata di Kapuas Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Putussibau Utara, Bika, Embaloh Hilir, Embaloh Hulu, Bunut Hilir, Bunut Hulu, Jongkong, Hulu"},{"type":"note","text":"Gunung, Selimbau, Semiatu, Seberuang, Batang Lupar, Empanang, Badau, Silat Hilir, Silat Hulu, Putussibau Selatan, Kalis, Boyan"},{"type":"note","text":"Tanjung, Mentebah, Pengkadan, Suhaid, Puring Kencana"},{"type":"note","text":"Geografi Kalimantan Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":107,"raw_title":"915.98326204 Perjalanan Wisata di Kapuas Hulu"}]'::jsonb,
            107,
            'Begitu juga tempat wisata/pariwisata Putussibau Utara, Bika, Embaloh Hilir, Embaloh Hulu, Bunut Hilir, Bunut Hulu, Jongkong, Hulu
Gunung, Selimbau, Semiatu, Seberuang, Batang Lupar, Empanang, Badau, Silat Hilir, Silat Hulu, Putussibau Selatan, Kalis, Boyan
Tanjung, Mentebah, Pengkadan, Suhaid, Puring Kencana
Geografi Kalimantan Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98341104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98341104',
            'Perjalanan Wisata di Sukamara',
            NULL,
            '915.98341104 Perjalanan Wisata di Sukamara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983411' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sukamara, Jelai, Balai Riam, Pantai Lunci, Permata Kecubung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":110,"raw_title":"915.98341104 Perjalanan Wisata di Sukamara"}]'::jsonb,
            110,
            'Begitu juga tempat wisata/pariwisata Sukamara, Jelai, Balai Riam, Pantai Lunci, Permata Kecubung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98341204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98341204',
            'Perjalanan Wisata di Kotawaringin Barat',
            NULL,
            '915.98341204 Perjalanan Wisata di Kotawaringin Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983412' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kumai, Arut Selatan, Kotawaringin Lama, Arut Utara, Pangkalan Lada, Pangkalan Banteng"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":111,"raw_title":"915.98341204 Perjalanan Wisata di Kotawaringin Barat"}]'::jsonb,
            111,
            'Begitu juga tempat wisata/pariwisata Kumai, Arut Selatan, Kotawaringin Lama, Arut Utara, Pangkalan Lada, Pangkalan Banteng'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98341304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98341304',
            'Perjalanan Wisata di Lamandau',
            NULL,
            '915.98341304 Perjalanan Wisata di Lamandau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983413' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lamandau, Delang, Bulik, Bulik Timur, Menthobi Raya, Sematu Jaya, Belantikan Raya, Batang"},{"type":"note","text":"Kawa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":111,"raw_title":"915.98341304 Perjalanan Wisata di Lamandau"}]'::jsonb,
            111,
            'Begitu juga tempat wisata/pariwisata Lamandau, Delang, Bulik, Bulik Timur, Menthobi Raya, Sematu Jaya, Belantikan Raya, Batang
Kawa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98342104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98342104',
            'Perjalanan Wisata di Seruyan',
            NULL,
            '915.98342104 Perjalanan Wisata di Seruyan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983421' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Seruyan Hilir, Seruyan Tengah, Danau Sembuluh, Hanau, Seruyan Hulu, Seruyan Hilir Timur,"},{"type":"note","text":"Seruyan Raya, Danau Seluluk, Batu Ampar, Suling Tambun, Sembuluh Raya, Natai Kelampai, Sepan Biha, Seruyan Hulu Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":111,"raw_title":"915.98342104 Perjalanan Wisata di Seruyan"}]'::jsonb,
            111,
            'Begitu juga tempat wisata/pariwisata Seruyan Hilir, Seruyan Tengah, Danau Sembuluh, Hanau, Seruyan Hulu, Seruyan Hilir Timur,
Seruyan Raya, Danau Seluluk, Batu Ampar, Suling Tambun, Sembuluh Raya, Natai Kelampai, Sepan Biha, Seruyan Hulu Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98342204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98342204',
            'Perjalanan Wisata di Kotawaringin Timur',
            NULL,
            '915.98342204 Perjalanan Wisata di Kotawaringin Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983422' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Besi, Cempaga, Mentaya Hulu, Parenggean, Baamang, Mentawa Baru ketapang, Mentaya"},{"type":"note","text":"Hilir Utara, Mentaya Hilir Selatan, Pulau Hanaut, Antang Kalang, Teluk Sampit, Seranau, Cempaga Hulu, Telawang, Bukit Santuai,"},{"type":"note","text":"Tualan Hulu, Telaga Antang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":111,"raw_title":"915.98342204 Perjalanan Wisata di Kotawaringin Timur"}]'::jsonb,
            111,
            'Begitu juga tempat wisata/pariwisata Kota Besi, Cempaga, Mentaya Hulu, Parenggean, Baamang, Mentawa Baru ketapang, Mentaya
Hilir Utara, Mentaya Hilir Selatan, Pulau Hanaut, Antang Kalang, Teluk Sampit, Seranau, Cempaga Hulu, Telawang, Bukit Santuai,
Tualan Hulu, Telaga Antang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98343104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98343104',
            'Perjalanan Wisata di Katingan',
            NULL,
            '915.98343104 Perjalanan Wisata di Katingan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983431' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kampiang, Katingan Hilir, Tewang Sangalang Garing, Pulau Malan, Katingan Tengah, Sanaman"},{"type":"note","text":"Mantikei, Marikit, Katingan Hulu, Mendawai, Katingan Kuala, Tasik Payawan, Petak Malai, Bukit Raya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":111,"raw_title":"915.98343104 Perjalanan Wisata di Katingan"}]'::jsonb,
            111,
            'Begitu juga tempat wisata/pariwisata Kampiang, Katingan Hilir, Tewang Sangalang Garing, Pulau Malan, Katingan Tengah, Sanaman
Mantikei, Marikit, Katingan Hulu, Mendawai, Katingan Kuala, Tasik Payawan, Petak Malai, Bukit Raya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98343204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98343204',
            'Perjalanan Wisata di Gunung Mas',
            NULL,
            '915.98343204 Perjalanan Wisata di Gunung Mas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983432' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sepang Simin, Kurun, Tewah, Kahayan Hulu Utara, Rungan, Manuhing, Mihing Raya, Damang"},{"type":"note","text":"Batu, Miri Manasa, Rungan Hulu, Mahuning Raya, Rungan Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":111,"raw_title":"915.98343204 Perjalanan Wisata di Gunung Mas"}]'::jsonb,
            111,
            'Begitu juga tempat wisata/pariwisata Sepang Simin, Kurun, Tewah, Kahayan Hulu Utara, Rungan, Manuhing, Mihing Raya, Damang
Batu, Miri Manasa, Rungan Hulu, Mahuning Raya, Rungan Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98344104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98344104',
            'Perjalanan Wisata di Palangka Raya',
            NULL,
            '915.98344104 Perjalanan Wisata di Palangka Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983441' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pahandut, Bukit Batu, Jekan Raya, Sabangau, Rakumpit"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":112,"raw_title":"915.98344104 Perjalanan Wisata di Palangka Raya"}]'::jsonb,
            112,
            'Begitu juga tempat wisata/pariwisata Pahandut, Bukit Batu, Jekan Raya, Sabangau, Rakumpit'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98344204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98344204',
            'Perjalanan Wisata di Pulang Pisau',
            NULL,
            '915.98344204 Perjalanan Wisata di Pulang Pisau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983442' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pandih Batu, Kahayan Kuala, Kahayan Tengah, Banama Tingang, Kahayan Hilir, Maliku, Jabiren,"},{"type":"note","text":"Sebangau Kuala"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":112,"raw_title":"915.98344204 Perjalanan Wisata di Pulang Pisau"}]'::jsonb,
            112,
            'Begitu juga tempat wisata/pariwisata Pandih Batu, Kahayan Kuala, Kahayan Tengah, Banama Tingang, Kahayan Hilir, Maliku, Jabiren,
Sebangau Kuala'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98344304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98344304',
            'Perjalanan Wisata di Kapuas',
            NULL,
            '915.98344304 Perjalanan Wisata di Kapuas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983443' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Selat, Kapuas Hilir, Kapuas Timur, Kapuas Kuala, Kapuas Barat, Pulau Petak, Kapuas Murung,"},{"type":"note","text":"Basarang, Mantangai, Timpah, Kapuas Tengah, Kapuas Hulu, Tamban Catur, Pasak Talawang, Mandau Talawang, Dadahup, Bataguh"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":112,"raw_title":"915.98344304 Perjalanan Wisata di Kapuas"}]'::jsonb,
            112,
            'Begitu juga tempat wisata/pariwisata Selat, Kapuas Hilir, Kapuas Timur, Kapuas Kuala, Kapuas Barat, Pulau Petak, Kapuas Murung,
Basarang, Mantangai, Timpah, Kapuas Tengah, Kapuas Hulu, Tamban Catur, Pasak Talawang, Mandau Talawang, Dadahup, Bataguh'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98345104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98345104',
            'Perjalanan Wisata di Barito Selatan',
            NULL,
            '915.98345104 Perjalanan Wisata di Barito Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983451' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Jenamas, Dusun Hilir, Karau Kuala, Dusun Utara, Gunung Bintang Awai, Dusun Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":112,"raw_title":"915.98345104 Perjalanan Wisata di Barito Selatan"}]'::jsonb,
            112,
            'Begitu juga tempat wisata/pariwisata Jenamas, Dusun Hilir, Karau Kuala, Dusun Utara, Gunung Bintang Awai, Dusun Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98345204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98345204',
            'Perjalanan Wisata di Barito Timur',
            NULL,
            '915.98345204 Perjalanan Wisata di Barito Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983452' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Dusun Timur, Banua Lima, Patangkep Tutui, Awang, Dusun Tengah, Pematang Karau, Paju Epat,"},{"type":"note","text":"Raren Batuah, Paku, Karusen Janang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":112,"raw_title":"915.98345204 Perjalanan Wisata di Barito Timur"}]'::jsonb,
            112,
            'Begitu juga tempat wisata/pariwisata Dusun Timur, Banua Lima, Patangkep Tutui, Awang, Dusun Tengah, Pematang Karau, Paju Epat,
Raren Batuah, Paku, Karusen Janang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98345304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98345304',
            'Perjalanan Wisata di Barito Utara',
            NULL,
            '915.98345304 Perjalanan Wisata di Barito Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983453' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Montalat, Gunung Timang, Gunung Purei, Teweh Timur, Teweh Tengah, Lahei, Teweh Baru, Teweh"},{"type":"note","text":"Selatan, Lahei Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":112,"raw_title":"915.98345304 Perjalanan Wisata di Barito Utara"}]'::jsonb,
            112,
            'Begitu juga tempat wisata/pariwisata Montalat, Gunung Timang, Gunung Purei, Teweh Timur, Teweh Tengah, Lahei, Teweh Baru, Teweh
Selatan, Lahei Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98345404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98345404',
            'Perjalanan Wisata di Murung Raya',
            NULL,
            '915.98345404 Perjalanan Wisata di Murung Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983454' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Murung, Tanah Siang, Laung Tuhup, Permata Intan, Sumber Barito, Barito Tuhup Raya, Tanah"},{"type":"note","text":"Siang Selatan, Sungai Babuat, Seribu Riam, Uut Murung"},{"type":"note","text":"Geografi Kalimantan Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":113,"raw_title":"915.98345404 Perjalanan Wisata di Murung Raya"}]'::jsonb,
            113,
            'Begitu juga tempat wisata/pariwisata Murung, Tanah Siang, Laung Tuhup, Permata Intan, Sumber Barito, Barito Tuhup Raya, Tanah
Siang Selatan, Sungai Babuat, Seribu Riam, Uut Murung
Geografi Kalimantan Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98361104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98361104',
            'Perjalanan Wisata di Banjarmasin',
            NULL,
            '915.98361104 Perjalanan Wisata di Banjarmasin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Banjarmasin Selatan, Banjarmasin Timur, Banjarmasin Barat, Banjarmasin Utara, Banjarmasin"},{"type":"note","text":"Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":115,"raw_title":"915.98361104 Perjalanan Wisata di Banjarmasin"}]'::jsonb,
            115,
            'Begitu juga tempat wisata/pariwisata Banjarmasin Selatan, Banjarmasin Timur, Banjarmasin Barat, Banjarmasin Utara, Banjarmasin
Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98361204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98361204',
            'Perjalanan Wisata di Tanah Laut',
            NULL,
            '915.98361204 Perjalanan Wisata di Tanah Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983612' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Takisung, Jorong, Pelaihari, Kurau, Bati Bati, Panyipatan, Kintap, Tambang Ulang, Batu Ampar,"},{"type":"note","text":"Bajuin, Bumi Makmur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":116,"raw_title":"915.98361204 Perjalanan Wisata di Tanah Laut"}]'::jsonb,
            116,
            'Begitu juga tempat wisata/pariwisata Takisung, Jorong, Pelaihari, Kurau, Bati Bati, Panyipatan, Kintap, Tambang Ulang, Batu Ampar,
Bajuin, Bumi Makmur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98361304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98361304',
            'Perjalanan Wisata di Banjar Baru',
            NULL,
            '915.98361304 Perjalanan Wisata di Banjar Baru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Landasan Ulin, Cempaka, Banjarbaru Utara, Banjarbaru Selatan, Liang Anggang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":116,"raw_title":"915.98361304 Perjalanan Wisata di Banjar Baru"}]'::jsonb,
            116,
            'Begitu juga tempat wisata/pariwisata Landasan Ulin, Cempaka, Banjarbaru Utara, Banjarbaru Selatan, Liang Anggang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98361404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98361404',
            'Perjalanan Wisata di Banjar',
            NULL,
            '915.98361404 Perjalanan Wisata di Banjar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Aluh Aluh, Kertak Hanyar, Gambut, Sungai Tabuk, Martapura, Karang Intan, Astambul, Simpang"},{"type":"note","text":"Empat, Pengarom, Sungai Pinang, Aranio, Mataraman, Beruntung Baru, Martapura Barat, Martapura Timur, Sambung Makmur,"},{"type":"note","text":"Paramasan, Telaga Bauntung, Tatah Makmur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":116,"raw_title":"915.98361404 Perjalanan Wisata di Banjar"}]'::jsonb,
            116,
            'Begitu juga tempat wisata/pariwisata Aluh Aluh, Kertak Hanyar, Gambut, Sungai Tabuk, Martapura, Karang Intan, Astambul, Simpang
Empat, Pengarom, Sungai Pinang, Aranio, Mataraman, Beruntung Baru, Martapura Barat, Martapura Timur, Sambung Makmur,
Paramasan, Telaga Bauntung, Tatah Makmur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98362104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98362104',
            'Perjalanan Wisata di Barito Kuala',
            NULL,
            '915.98362104 Perjalanan Wisata di Barito Kuala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tabunganen, Tamban, Anjir Pasar, Anjir Muara, Alalak, Mandastana, Rantau Badauh, Belawang,"},{"type":"note","text":"Cerbon, Bakumpai, Kuripan, Tabukan, Mekarsari, Barambai, Marabahan, Wanaraya, Jejangkit"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":116,"raw_title":"915.98362104 Perjalanan Wisata di Barito Kuala"}]'::jsonb,
            116,
            'Begitu juga tempat wisata/pariwisata Tabunganen, Tamban, Anjir Pasar, Anjir Muara, Alalak, Mandastana, Rantau Badauh, Belawang,
Cerbon, Bakumpai, Kuripan, Tabukan, Mekarsari, Barambai, Marabahan, Wanaraya, Jejangkit'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98362204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98362204',
            'Perjalanan Wisata di Tapin',
            NULL,
            '915.98362204 Perjalanan Wisata di Tapin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Binuang, Tapin Selatan, Tapin Tengah, Tapin Utara, Candi Laras Selatan, Candi Laras Utara,"},{"type":"note","text":"Bakarangan, Piani, Bungur, Lokpaikat, Salam Babaris, Hatungun"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":116,"raw_title":"915.98362204 Perjalanan Wisata di Tapin"}]'::jsonb,
            116,
            'Begitu juga tempat wisata/pariwisata Binuang, Tapin Selatan, Tapin Tengah, Tapin Utara, Candi Laras Selatan, Candi Laras Utara,
Bakarangan, Piani, Bungur, Lokpaikat, Salam Babaris, Hatungun'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98363104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98363104',
            'Perjalanan Wisata di Hulu Sungai Selatan',
            NULL,
            '915.98363104 Perjalanan Wisata di Hulu Sungai Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sungai Raya, Padang Batung, Telaga Langsat, Angkinang, Kandangan, Simpur, Daha Selatan,"},{"type":"note","text":"Daha Utara, Kalumpang, Loksado, Daha Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":116,"raw_title":"915.98363104 Perjalanan Wisata di Hulu Sungai Selatan"}]'::jsonb,
            116,
            'Begitu juga tempat wisata/pariwisata Sungai Raya, Padang Batung, Telaga Langsat, Angkinang, Kandangan, Simpur, Daha Selatan,
Daha Utara, Kalumpang, Loksado, Daha Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98363204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98363204',
            'Perjalanan Wisata di Hulu Sungai Tengah',
            NULL,
            '915.98363204 Perjalanan Wisata di Hulu Sungai Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Haruyan, Batu Benawa, Labuan Amas Selatan, Labuan Amas Utara, Pandawan, Barabai, Batang"},{"type":"note","text":"Alai Selatan, Batang Alai Utara, Hantakan, Batang Alai Timur, Limpasu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":117,"raw_title":"915.98363204 Perjalanan Wisata di Hulu Sungai Tengah"}]'::jsonb,
            117,
            'Begitu juga tempat wisata/pariwisata Haruyan, Batu Benawa, Labuan Amas Selatan, Labuan Amas Utara, Pandawan, Barabai, Batang
Alai Selatan, Batang Alai Utara, Hantakan, Batang Alai Timur, Limpasu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98363304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98363304',
            'Perjalanan Wisata di Hulu Sungai Utara',
            NULL,
            '915.98363304 Perjalanan Wisata di Hulu Sungai Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Danau Panggung, Babirik, Sungai Pandan, Amuntai Selatan, Amuntai Tengah, Amuntai Utara,"},{"type":"note","text":"Banjang, Haur Gading, Paminggir, Sungai Tabukan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":117,"raw_title":"915.98363304 Perjalanan Wisata di Hulu Sungai Utara"}]'::jsonb,
            117,
            'Begitu juga tempat wisata/pariwisata Danau Panggung, Babirik, Sungai Pandan, Amuntai Selatan, Amuntai Tengah, Amuntai Utara,
Banjang, Haur Gading, Paminggir, Sungai Tabukan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98364104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98364104',
            'Perjalanan Wisata di Tabalong',
            NULL,
            '915.98364104 Perjalanan Wisata di Tabalong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983641' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Banua Lawas, Kelua, Tanta, Tanjung, Haruai, Murung Pudak, Muara Uya, Muara Harus, Pugaan,"},{"type":"note","text":"Upau, Jaro, Bintang Ara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":117,"raw_title":"915.98364104 Perjalanan Wisata di Tabalong"}]'::jsonb,
            117,
            'Begitu juga tempat wisata/pariwisata Banua Lawas, Kelua, Tanta, Tanjung, Haruai, Murung Pudak, Muara Uya, Muara Harus, Pugaan,
Upau, Jaro, Bintang Ara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98364204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98364204',
            'Perjalanan Wisata di Balangan',
            NULL,
            '915.98364204 Perjalanan Wisata di Balangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983642' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Juai, Halong, Awayan, Batu Mandi, Lampihong, Paringin, Paringin Selatan, Tebing Tinggi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":117,"raw_title":"915.98364204 Perjalanan Wisata di Balangan"}]'::jsonb,
            117,
            'Begitu juga tempat wisata/pariwisata Juai, Halong, Awayan, Batu Mandi, Lampihong, Paringin, Paringin Selatan, Tebing Tinggi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98365104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98365104',
            'Perjalanan Wisata di Kotabaru',
            NULL,
            '915.98365104 Perjalanan Wisata di Kotabaru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pulausembilan, Pulaulaut Barat, Pulaulaut Selatan, Pulaulaut Timur, Pulausebuku, Pulaulaut"},{"type":"note","text":"Utara, Kelumpang Selatan, Kelumpang Hulu, Kelumpang Tengah, Kelumpang Utara, Pamukan Selatan, Sampanahan, Pamukan Utara,"},{"type":"note","text":"Hampang, Sungaidurian, Pulaulaut Tengah, Kelumpang Hilir, Kelumpang Barat, Pamukan Barat, Pulaulaut Kepulauan, Pulaulaut"},{"type":"note","text":"Tanjung Selayar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":117,"raw_title":"915.98365104 Perjalanan Wisata di Kotabaru"}]'::jsonb,
            117,
            'Begitu juga tempat wisata/pariwisata Pulausembilan, Pulaulaut Barat, Pulaulaut Selatan, Pulaulaut Timur, Pulausebuku, Pulaulaut
Utara, Kelumpang Selatan, Kelumpang Hulu, Kelumpang Tengah, Kelumpang Utara, Pamukan Selatan, Sampanahan, Pamukan Utara,
Hampang, Sungaidurian, Pulaulaut Tengah, Kelumpang Hilir, Kelumpang Barat, Pamukan Barat, Pulaulaut Kepulauan, Pulaulaut
Tanjung Selayar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98365204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98365204',
            'Perjalanan Wisata di Tanah Bumbu',
            NULL,
            '915.98365204 Perjalanan Wisata di Tanah Bumbu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983652' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Batu Licin, Kusan Hilir, Sungai Loban, Satui, Kusan Hulu, Simpang Empat, Karang Bintang,"},{"type":"note","text":"Mantewe, Angsana, Kuranji"},{"type":"note","text":"Geografi Kalimantan Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":118,"raw_title":"915.98365204 Perjalanan Wisata di Tanah Bumbu"}]'::jsonb,
            118,
            'Begitu juga tempat wisata/pariwisata Batu Licin, Kusan Hilir, Sungai Loban, Satui, Kusan Hulu, Simpang Empat, Karang Bintang,
Mantewe, Angsana, Kuranji
Geografi Kalimantan Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98381104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98381104',
            'Perjalanan Wisata di Balikpapan',
            NULL,
            '915.98381104 Perjalanan Wisata di Balikpapan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Balikpapan Timur, Balikpapan Barat, Balikpapan Utara, Balikpapan Tengah, Balikpapan Selatan,"},{"type":"note","text":"Balikpapan Kota"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":120,"raw_title":"915.98381104 Perjalanan Wisata di Balikpapan"}]'::jsonb,
            120,
            'Begitu juga tempat wisata/pariwisata Balikpapan Timur, Balikpapan Barat, Balikpapan Utara, Balikpapan Tengah, Balikpapan Selatan,
Balikpapan Kota'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98381204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98381204',
            'Perjalanan Wisata di Paser',
            NULL,
            '915.98381204 Perjalanan Wisata di Paser',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Batu Sopang, Tanjung Harapan, Pasir Balengkong, Tanah Grogot, Kuaro, Long Ikis, Muara"},{"type":"note","text":"Komam, Long Kali, Batu Engau, Muara Samu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":120,"raw_title":"915.98381204 Perjalanan Wisata di Paser"}]'::jsonb,
            120,
            'Begitu juga tempat wisata/pariwisata Batu Sopang, Tanjung Harapan, Pasir Balengkong, Tanah Grogot, Kuaro, Long Ikis, Muara
Komam, Long Kali, Batu Engau, Muara Samu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98381304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98381304',
            'Perjalanan Wisata di Penajam Paser Utara',
            NULL,
            '915.98381304 Perjalanan Wisata di Penajam Paser Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Penajam, Waru, Babulu, Sepaku"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":120,"raw_title":"915.98381304 Perjalanan Wisata di Penajam Paser Utara"}]'::jsonb,
            120,
            'Begitu juga tempat wisata/pariwisata Penajam, Waru, Babulu, Sepaku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98382104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98382104',
            'Perjalanan Wisata di Kutai Barat',
            NULL,
            '915.98382104 Perjalanan Wisata di Kutai Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983821' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Long Iram, Melak, Barong Tongkok, Damai, Muara Lawa, Muara Pahu, Jempang, Bongan,"},{"type":"note","text":"Penyinggahan, Bentian Besar, Linggang Bigung, Nyuatan, Siluq Ngurai, Mook Manaar Bulam, Tering, Sekolaq Darat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":120,"raw_title":"915.98382104 Perjalanan Wisata di Kutai Barat"}]'::jsonb,
            120,
            'Begitu juga tempat wisata/pariwisata Long Iram, Melak, Barong Tongkok, Damai, Muara Lawa, Muara Pahu, Jempang, Bongan,
Penyinggahan, Bentian Besar, Linggang Bigung, Nyuatan, Siluq Ngurai, Mook Manaar Bulam, Tering, Sekolaq Darat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98382204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98382204',
            'Perjalanan Wisata di Mahakam Ulu',
            NULL,
            '915.98382204 Perjalanan Wisata di Mahakam Ulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Long Bagun, Long Hubung, Laham, Long Apari, Long Pahangai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":120,"raw_title":"915.98382204 Perjalanan Wisata di Mahakam Ulu"}]'::jsonb,
            120,
            'Begitu juga tempat wisata/pariwisata Long Bagun, Long Hubung, Laham, Long Apari, Long Pahangai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98383104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98383104',
            'Perjalanan Wisata di Samarinda',
            NULL,
            '915.98383104 Perjalanan Wisata di Samarinda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Palaran, Samarinda Seberang, Samarinda Ulu, Samarinda Ilir, Samarinda Utara, Sungai Kunjang,"},{"type":"note","text":"Sambutan, Sungai Pinang, Samarinda Kota, Loa Janan Ilir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":121,"raw_title":"915.98383104 Perjalanan Wisata di Samarinda"}]'::jsonb,
            121,
            'Begitu juga tempat wisata/pariwisata Palaran, Samarinda Seberang, Samarinda Ulu, Samarinda Ilir, Samarinda Utara, Sungai Kunjang,
Sambutan, Sungai Pinang, Samarinda Kota, Loa Janan Ilir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98383204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98383204',
            'Perjalanan Wisata di Kutai Kartanegara',
            NULL,
            '915.98383204 Perjalanan Wisata di Kutai Kartanegara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Muara Muntai, Loa Kulu, Loa Janan, Anggana, Muara Badak, Tenggarong, Sebulu, Kota Bangun,"},{"type":"note","text":"Kenohan, Kembang Janggut, Muara Kaman, Tabang, Samboja, Muara Jawa, Sanga Sanga, Tenggarong Seberang, Marang Kayu,"},{"type":"note","text":"Muara Wis"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":121,"raw_title":"915.98383204 Perjalanan Wisata di Kutai Kartanegara"}]'::jsonb,
            121,
            'Begitu juga tempat wisata/pariwisata Muara Muntai, Loa Kulu, Loa Janan, Anggana, Muara Badak, Tenggarong, Sebulu, Kota Bangun,
Kenohan, Kembang Janggut, Muara Kaman, Tabang, Samboja, Muara Jawa, Sanga Sanga, Tenggarong Seberang, Marang Kayu,
Muara Wis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98383304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98383304',
            'Perjalanan Wisata di Bontang',
            NULL,
            '915.98383304 Perjalanan Wisata di Bontang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983833' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bontang Utara, Bontang Selatan, Bontang Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":121,"raw_title":"915.98383304 Perjalanan Wisata di Bontang"}]'::jsonb,
            121,
            'Begitu juga tempat wisata/pariwisata Bontang Utara, Bontang Selatan, Bontang Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98384104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98384104',
            'Perjalanan Wisata di Kutai Timur',
            NULL,
            '915.98384104 Perjalanan Wisata di Kutai Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983841' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Muara Ancalong, Muara Wahau, Muara Bengkal, Sangatta Utara, Sangkulirang, Busang, Telen,"},{"type":"note","text":"Kombeng, Bengalon, Kaliorang, Sandaran, Sangatta Selatan, Teluk Pandan, Rantau Pulung, Kaubun, Karangan, Batu Ampar, Long"},{"type":"note","text":"Mesangat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":121,"raw_title":"915.98384104 Perjalanan Wisata di Kutai Timur"}]'::jsonb,
            121,
            'Begitu juga tempat wisata/pariwisata Muara Ancalong, Muara Wahau, Muara Bengkal, Sangatta Utara, Sangkulirang, Busang, Telen,
Kombeng, Bengalon, Kaliorang, Sandaran, Sangatta Selatan, Teluk Pandan, Rantau Pulung, Kaubun, Karangan, Batu Ampar, Long
Mesangat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98384204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98384204',
            'Perjalanan Wisata di Berau',
            NULL,
            '915.98384204 Perjalanan Wisata di Berau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kelay, Talisayan, Sambaliung, Segah, Tanjung Redeb, Gunung Tabur, Pulau Derawan, Biduk-"},{"type":"note","text":"Biduk, Teluk Bayur, Tabalar, Maratua, Batu Putih, Biatam"},{"type":"note","text":"Geografi Kalimantan Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":121,"raw_title":"915.98384204 Perjalanan Wisata di Berau"}]'::jsonb,
            121,
            'Begitu juga tempat wisata/pariwisata Kelay, Talisayan, Sambaliung, Segah, Tanjung Redeb, Gunung Tabur, Pulau Derawan, Biduk-
Biduk, Teluk Bayur, Tabalar, Maratua, Batu Putih, Biatam
Geografi Kalimantan Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98391104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98391104',
            'Perjalanan Wisata di Tarakan',
            NULL,
            '915.98391104 Perjalanan Wisata di Tarakan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983911' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tarakan Barat, Tarakan Timur, Tarakan Utara, Tarakan Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":123,"raw_title":"915.98391104 Perjalanan Wisata di Tarakan"}]'::jsonb,
            123,
            'Begitu juga tempat wisata/pariwisata Tarakan Barat, Tarakan Timur, Tarakan Utara, Tarakan Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98391204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98391204',
            'Perjalanan Wisata di Bulungan',
            NULL,
            '915.98391204 Perjalanan Wisata di Bulungan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983912' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Peso, Peso Hilir, Pulau Bunyu, Sekatak, Tanjung Palas, Tanjung Palas Barat, Tanjung Palas"},{"type":"note","text":"Tengah, Tanjung Palas Timur, Tanjung Palas Utara, Tanjung Selor"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":123,"raw_title":"915.98391204 Perjalanan Wisata di Bulungan"}]'::jsonb,
            123,
            'Begitu juga tempat wisata/pariwisata Peso, Peso Hilir, Pulau Bunyu, Sekatak, Tanjung Palas, Tanjung Palas Barat, Tanjung Palas
Tengah, Tanjung Palas Timur, Tanjung Palas Utara, Tanjung Selor'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98391304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98391304',
            'Perjalanan Wisata di Tana Tidung',
            NULL,
            '915.98391304 Perjalanan Wisata di Tana Tidung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983913' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tana Lia (Tanah Lia), Sesayap Hilir, Sesayap"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":123,"raw_title":"915.98391304 Perjalanan Wisata di Tana Tidung"}]'::jsonb,
            123,
            'Begitu juga tempat wisata/pariwisata Tana Lia (Tanah Lia), Sesayap Hilir, Sesayap'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98392104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98392104',
            'Perjalanan Wisata di Nunukan',
            NULL,
            '915.98392104 Perjalanan Wisata di Nunukan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983921' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sembakung, Sebuku, Sebatik Barat, Sebatik, Nunukan, Lumbis, Krayan Selatan, Krayan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":123,"raw_title":"915.98392104 Perjalanan Wisata di Nunukan"}]'::jsonb,
            123,
            'Begitu juga tempat wisata/pariwisata Sembakung, Sebuku, Sebatik Barat, Sebatik, Nunukan, Lumbis, Krayan Selatan, Krayan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98393204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98393204',
            'Perjalanan Wisata di Malinau',
            NULL,
            '915.98393204 Perjalanan Wisata di Malinau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983932' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sungai Boh, Pujungan, Mentarang Hulu, Mentarang, Malinau Utara, Malinau Selatan, Malinau"},{"type":"note","text":"Kota, Malinau Barat, Kayan Selatan, Kayan Hulu, Kayan Hilir, Bahau Hulu"},{"type":"note","text":"Geografi dan Perjalanan Wisata di Sulawesi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":123,"raw_title":"915.98393204 Perjalanan Wisata di Malinau"}]'::jsonb,
            123,
            'Begitu juga tempat wisata/pariwisata Sungai Boh, Pujungan, Mentarang Hulu, Mentarang, Malinau Utara, Malinau Selatan, Malinau
Kota, Malinau Barat, Kayan Selatan, Kayan Hulu, Kayan Hilir, Bahau Hulu
Geografi dan Perjalanan Wisata di Sulawesi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98421104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98421104',
            'Perjalanan Wisata di Kepulauan Sangihe',
            NULL,
            '915.98421104 Perjalanan Wisata di Kepulauan Sangihe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984211' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tabukan Utara, Nusa Tabukan, Manganitu Selatan, Tatoareng, Tamako, Manganitu, Tabukan"},{"type":"note","text":"Tengah, Tabukan Selatan, Kendahe, Tahuna, Tabukan Selatan Tengah, Tabukan Selatan Tenggara, Tahuna Barat, Tahuna Timur"},{"type":"note","text":"Kepulauan Marore"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":126,"raw_title":"915.98421104 Perjalanan Wisata di Kepulauan Sangihe"}]'::jsonb,
            126,
            'Begitu juga tempat wisata/pariwisata Tabukan Utara, Nusa Tabukan, Manganitu Selatan, Tatoareng, Tamako, Manganitu, Tabukan
Tengah, Tabukan Selatan, Kendahe, Tahuna, Tabukan Selatan Tengah, Tabukan Selatan Tenggara, Tahuna Barat, Tahuna Timur
Kepulauan Marore'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98421204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98421204',
            'Perjalanan Wisata di Kepulauan Talaud',
            NULL,
            '915.98421204 Perjalanan Wisata di Kepulauan Talaud',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984212' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lirung, Beo, Rainis, Essang, Nanusa, Kabaruan, Melonguane, Gemeh, Damau, Tampan Amma,"},{"type":"note","text":"Salibabu, Kalongan, Miangas, Beo Utara, Pulutan, Melonguane Timur, Moronge, Beo Selatan, Essang Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":127,"raw_title":"915.98421204 Perjalanan Wisata di Kepulauan Talaud"}]'::jsonb,
            127,
            'Begitu juga tempat wisata/pariwisata Lirung, Beo, Rainis, Essang, Nanusa, Kabaruan, Melonguane, Gemeh, Damau, Tampan Amma,
Salibabu, Kalongan, Miangas, Beo Utara, Pulutan, Melonguane Timur, Moronge, Beo Selatan, Essang Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98423104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98423104',
            'Perjalanan Wisata di Minahasa Utara',
            NULL,
            '915.98423104 Perjalanan Wisata di Minahasa Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kema, Kauditan, Airmadidi, Wori, Dimembe, Likupang Barat, Likupang Timur, Kalawat, Talawaan,"},{"type":"note","text":"Likupang Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":127,"raw_title":"915.98423104 Perjalanan Wisata di Minahasa Utara"}]'::jsonb,
            127,
            'Begitu juga tempat wisata/pariwisata Kema, Kauditan, Airmadidi, Wori, Dimembe, Likupang Barat, Likupang Timur, Kalawat, Talawaan,
Likupang Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98423204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98423204',
            'Perjalanan Wisata di Bitung',
            NULL,
            '915.98423204 Perjalanan Wisata di Bitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lembeh Selatan, Madidir, Ranowulu, Aertembaga, Matuari, Girian, Maesa, Lembeh Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":127,"raw_title":"915.98423204 Perjalanan Wisata di Bitung"}]'::jsonb,
            127,
            'Begitu juga tempat wisata/pariwisata Lembeh Selatan, Madidir, Ranowulu, Aertembaga, Matuari, Girian, Maesa, Lembeh Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98424104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98424104',
            'Perjalanan Wisata di Manado',
            NULL,
            '915.98424104 Perjalanan Wisata di Manado',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bunaken, Tuminiting, Singkil, Wenang, Tikala, Sario, Wanea, Mapanget, Malalayang, Bunaken"},{"type":"note","text":"Kepulauan, Paal Dua"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":127,"raw_title":"915.98424104 Perjalanan Wisata di Manado"}]'::jsonb,
            127,
            'Begitu juga tempat wisata/pariwisata Bunaken, Tuminiting, Singkil, Wenang, Tikala, Sario, Wanea, Mapanget, Malalayang, Bunaken
Kepulauan, Paal Dua'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98424204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98424204',
            'Perjalanan Wisata di Tomohon',
            NULL,
            '915.98424204 Perjalanan Wisata di Tomohon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tomohon Selatan, Tomohon Tengah, Tomohon Utara, Tomohon Barat, Tomohon Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":127,"raw_title":"915.98424204 Perjalanan Wisata di Tomohon"}]'::jsonb,
            127,
            'Begitu juga tempat wisata/pariwisata Tomohon Selatan, Tomohon Tengah, Tomohon Utara, Tomohon Barat, Tomohon Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98425104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98425104',
            'Perjalanan Wisata di Minahasa',
            NULL,
            '915.98425104 Perjalanan Wisata di Minahasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984251' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tondano Barat, Tondano Timur, Eris, Kombi, Lembean Timur, Kakas, Tompaso, Remboken,"},{"type":"note","text":"Langowan Timur, Langowan Barat, Sonder, Kawangkoan, Pineleng, Tombulu, Tombariri, Tondano Utara, Langowan Selatan, Tondano"},{"type":"note","text":"Selatan, Langowan Utara, Kakas Barat, Kawangkoan Utara, Kawangkoan Barat, Mandolang, Tombariri Timur, Tompaso Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":128,"raw_title":"915.98425104 Perjalanan Wisata di Minahasa"}]'::jsonb,
            128,
            'Begitu juga tempat wisata/pariwisata Tondano Barat, Tondano Timur, Eris, Kombi, Lembean Timur, Kakas, Tompaso, Remboken,
Langowan Timur, Langowan Barat, Sonder, Kawangkoan, Pineleng, Tombulu, Tombariri, Tondano Utara, Langowan Selatan, Tondano
Selatan, Langowan Utara, Kakas Barat, Kawangkoan Utara, Kawangkoan Barat, Mandolang, Tombariri Timur, Tompaso Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98425204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98425204',
            'Perjalanan Wisata di Minahasa Selatan',
            NULL,
            '915.98425204 Perjalanan Wisata di Minahasa Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984252' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Modoinding, Tompaso Baru, Ranoyapo, Motoling, Sinonsayang, Tenga, Amurang, Tumpaan,"},{"type":"note","text":"Kumelembuai, Maesaan, Amurang Barat, Amurang Timur, Tatapaan, Motoling Barat, Motoling Timur, Suluun Tareran"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":128,"raw_title":"915.98425204 Perjalanan Wisata di Minahasa Selatan"}]'::jsonb,
            128,
            'Begitu juga tempat wisata/pariwisata Modoinding, Tompaso Baru, Ranoyapo, Motoling, Sinonsayang, Tenga, Amurang, Tumpaan,
Kumelembuai, Maesaan, Amurang Barat, Amurang Timur, Tatapaan, Motoling Barat, Motoling Timur, Suluun Tareran'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98425304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98425304',
            'Perjalanan Wisata di Minahasa Tenggara',
            NULL,
            '915.98425304 Perjalanan Wisata di Minahasa Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984253' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Ratahan, Pusomaen, Belang, Ratatotok, Tombatu, Touluaan, Touluaan Selatan, Silian Raya,"},{"type":"note","text":"Tombatu Timur, Tombatu Utara, Pasan, Ratahan Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":128,"raw_title":"915.98425304 Perjalanan Wisata di Minahasa Tenggara"}]'::jsonb,
            128,
            'Begitu juga tempat wisata/pariwisata Ratahan, Pusomaen, Belang, Ratatotok, Tombatu, Touluaan, Touluaan Selatan, Silian Raya,
Tombatu Timur, Tombatu Utara, Pasan, Ratahan Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98426104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98426104',
            'Perjalanan Wisata di Bolaang Mongondow',
            NULL,
            '915.98426104 Perjalanan Wisata di Bolaang Mongondow',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sang Tombolang, Dumoga Barat, Dumoga Timur, Dumoga Utara, Lolak, Bolaang, Lolayan, Passi"},{"type":"note","text":"Barat, Poigar, Passi Timur, Bolaang Timur, Bilalang, Dumoga, Dumoga Tenggara, Dumoga Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":128,"raw_title":"915.98426104 Perjalanan Wisata di Bolaang Mongondow"}]'::jsonb,
            128,
            'Begitu juga tempat wisata/pariwisata Sang Tombolang, Dumoga Barat, Dumoga Timur, Dumoga Utara, Lolak, Bolaang, Lolayan, Passi
Barat, Poigar, Passi Timur, Bolaang Timur, Bilalang, Dumoga, Dumoga Tenggara, Dumoga Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98426204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98426204',
            'Perjalanan Wisata di Bolaang Mongondow Utara',
            NULL,
            '915.98426204 Perjalanan Wisata di Bolaang Mongondow Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sangkub, Bintauna, Bolangitang Timur, Bolangitang Barat, Kaidipang, Pinogaluman"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":128,"raw_title":"915.98426204 Perjalanan Wisata di Bolaang Mongondow Utara"}]'::jsonb,
            128,
            'Begitu juga tempat wisata/pariwisata Sangkub, Bintauna, Bolangitang Timur, Bolangitang Barat, Kaidipang, Pinogaluman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98426304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98426304',
            'Perjalanan Wisata di Bolaang Mongondow Timur',
            NULL,
            '915.98426304 Perjalanan Wisata di Bolaang Mongondow Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tutuyan, Kotabunan, Nuangan, Modayag, Modayag Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":128,"raw_title":"915.98426304 Perjalanan Wisata di Bolaang Mongondow Timur"}]'::jsonb,
            128,
            'Begitu juga tempat wisata/pariwisata Tutuyan, Kotabunan, Nuangan, Modayag, Modayag Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98426404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98426404',
            'Perjalanan Wisata di Bolaang Mongondow Selatan',
            NULL,
            '915.98426404 Perjalanan Wisata di Bolaang Mongondow Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bolaang Uki, Posigadan, Pinolosian, Pinolosian Tengah, Pinolosian Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":128,"raw_title":"915.98426404 Perjalanan Wisata di Bolaang Mongondow Selatan"}]'::jsonb,
            128,
            'Begitu juga tempat wisata/pariwisata Bolaang Uki, Posigadan, Pinolosian, Pinolosian Tengah, Pinolosian Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98431104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98431104',
            'Perjalanan Wisata di Bone Bolango',
            NULL,
            '915.98431104 Perjalanan Wisata di Bone Bolango',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984311' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tapa, Kabila, Suwawa, Bonepantai, Bulango Utara, Tilongkabila, Botupingge, Kabila Bone, Bone,"},{"type":"note","text":"Bone Raya, Suwawa Timur, Suwawa Selatan, Suwawa Tengah, Bulango Ulu, Bulango Selatan, Bulango Timur, Bulawa, Pinogu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":130,"raw_title":"915.98431104 Perjalanan Wisata di Bone Bolango"}]'::jsonb,
            130,
            'Begitu juga tempat wisata/pariwisata Tapa, Kabila, Suwawa, Bonepantai, Bulango Utara, Tilongkabila, Botupingge, Kabila Bone, Bone,
Bone Raya, Suwawa Timur, Suwawa Selatan, Suwawa Tengah, Bulango Ulu, Bulango Selatan, Bulango Timur, Bulawa, Pinogu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98431204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98431204',
            'Perjalanan Wisata di Kota Gorontalo',
            NULL,
            '915.98431204 Perjalanan Wisata di Kota Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984312' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Barat, Kota Selatan, Kota Utara, Dungingi, Kota Timur, Kota Tengah, Sipatana, Dumbo Raya,"},{"type":"note","text":"Hulonthalangi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":130,"raw_title":"915.98431204 Perjalanan Wisata di Kota Gorontalo"}]'::jsonb,
            130,
            'Begitu juga tempat wisata/pariwisata Kota Barat, Kota Selatan, Kota Utara, Dungingi, Kota Timur, Kota Tengah, Sipatana, Dumbo Raya,
Hulonthalangi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98432104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98432104',
            'Perjalanan Wisata di Kabupaten Gorontalo',
            NULL,
            '915.98432104 Perjalanan Wisata di Kabupaten Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Limboto, Telaga, Batudaa, Tibawa, Batudaa Pantai, Boliyohuto, Telaga Biru, Bongomeme,"},{"type":"note","text":"Tolangohula, Mootilango, Pulubala, Limboto Barat, Tilango, Tabongo, Biluhu, Asparaga, Talaga Jaya, Bilato, Dungaliyo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":130,"raw_title":"915.98432104 Perjalanan Wisata di Kabupaten Gorontalo"}]'::jsonb,
            130,
            'Begitu juga tempat wisata/pariwisata Limboto, Telaga, Batudaa, Tibawa, Batudaa Pantai, Boliyohuto, Telaga Biru, Bongomeme,
Tolangohula, Mootilango, Pulubala, Limboto Barat, Tilango, Tabongo, Biluhu, Asparaga, Talaga Jaya, Bilato, Dungaliyo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98432204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98432204',
            'Perjalanan Wisata di Gorontalo Utara',
            NULL,
            '915.98432204 Perjalanan Wisata di Gorontalo Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Atinggola, Kwandang, Anggrek, Sumalata, Tolinggula, Gentuma Raya, Tomolito, Ponelo"},{"type":"note","text":"Kepulauan, Monano, Biau, Sumalata Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":131,"raw_title":"915.98432204 Perjalanan Wisata di Gorontalo Utara"}]'::jsonb,
            131,
            'Begitu juga tempat wisata/pariwisata Atinggola, Kwandang, Anggrek, Sumalata, Tolinggula, Gentuma Raya, Tomolito, Ponelo
Kepulauan, Monano, Biau, Sumalata Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98433104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98433104',
            'Perjalanan Wisata di Boalemo',
            NULL,
            '915.98433104 Perjalanan Wisata di Boalemo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Paguyaman, Wonosari, Dulupi, Tilamuta, Mananggu, Botumoita, Paguyaman Pantai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":131,"raw_title":"915.98433104 Perjalanan Wisata di Boalemo"}]'::jsonb,
            131,
            'Begitu juga tempat wisata/pariwisata Paguyaman, Wonosari, Dulupi, Tilamuta, Mananggu, Botumoita, Paguyaman Pantai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98433204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98433204',
            'Perjalanan Wisata di Pohuwato',
            NULL,
            '915.98433204 Perjalanan Wisata di Pohuwato',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Popayato, Lemito, Randangan, Marisa, Paguat, Patilanggio, Taluditi, Dengilo, Buntulia, Duhiadaa,"},{"type":"note","text":"Wanggarasi, Popayato Timur, Popayato Barat"},{"type":"note","text":"Geografi Sulawesi Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":131,"raw_title":"915.98433204 Perjalanan Wisata di Pohuwato"}]'::jsonb,
            131,
            'Begitu juga tempat wisata/pariwisata Popayato, Lemito, Randangan, Marisa, Paguat, Patilanggio, Taluditi, Dengilo, Buntulia, Duhiadaa,
Wanggarasi, Popayato Timur, Popayato Barat
Geografi Sulawesi Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98441104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98441104',
            'Perjalanan Wisata di Buol',
            NULL,
            '915.98441104 Perjalanan Wisata di Buol',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984411' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Momunu, Lakea, Bokat, Bunobogu, Paleleh, Biau, Tiloan, Bukal, Gadung, Karamat, Paleleh Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":134,"raw_title":"915.98441104 Perjalanan Wisata di Buol"}]'::jsonb,
            134,
            'Begitu juga tempat wisata/pariwisata Momunu, Lakea, Bokat, Bunobogu, Paleleh, Biau, Tiloan, Bukal, Gadung, Karamat, Paleleh Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98441204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98441204',
            'Perjalanan Wisata di Toli Toli',
            NULL,
            '915.98441204 Perjalanan Wisata di Toli Toli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984412' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Dampal Selatan, Dampal Utara, Dondo, Basidondo, Ogodeide, Lampasio, Baolan, Galang, Toli Toli"},{"type":"note","text":"Utara, Dako Pemean"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":134,"raw_title":"915.98441204 Perjalanan Wisata di Toli Toli"}]'::jsonb,
            134,
            'Begitu juga tempat wisata/pariwisata Dampal Selatan, Dampal Utara, Dondo, Basidondo, Ogodeide, Lampasio, Baolan, Galang, Toli Toli
Utara, Dako Pemean'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98442104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98442104',
            'Perjalanan Wisata di Parigi Moutong',
            NULL,
            '915.98442104 Perjalanan Wisata di Parigi Moutong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984421' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Parigi, Ampibabo, Tinombo, Moutong, Tomini, Sausu, Bolano Lambunu, Kasimbar, Torue, Tinombo"},{"type":"note","text":"Selatan, Parigi Selatan, Mepanga, Toribulu, Taopa, Balinggi, Parigi Barat, Siniu, Palasa, Parigi Utara, Parigi Tengah, Bolano, Ongka"},{"type":"note","text":"Malino"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":134,"raw_title":"915.98442104 Perjalanan Wisata di Parigi Moutong"}]'::jsonb,
            134,
            'Begitu juga tempat wisata/pariwisata Parigi, Ampibabo, Tinombo, Moutong, Tomini, Sausu, Bolano Lambunu, Kasimbar, Torue, Tinombo
Selatan, Parigi Selatan, Mepanga, Toribulu, Taopa, Balinggi, Parigi Barat, Siniu, Palasa, Parigi Utara, Parigi Tengah, Bolano, Ongka
Malino'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98442204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98442204',
            'Perjalanan Wisata di Donggala',
            NULL,
            '915.98442204 Perjalanan Wisata di Donggala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984422' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Rio Pakava, Dompelas Sojol, Banawa, Labuan, Sindue, Sirenja, Balaesang, Sojol, Banawa"},{"type":"note","text":"Selatan, Tanantovea, Panembani, Sindue Tombusabora, Sindue Tobata, Banawa Tengah, Balaesang Tanjung, Sojol Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":134,"raw_title":"915.98442204 Perjalanan Wisata di Donggala"}]'::jsonb,
            134,
            'Begitu juga tempat wisata/pariwisata Rio Pakava, Dompelas Sojol, Banawa, Labuan, Sindue, Sirenja, Balaesang, Sojol, Banawa
Selatan, Tanantovea, Panembani, Sindue Tombusabora, Sindue Tobata, Banawa Tengah, Balaesang Tanjung, Sojol Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98443104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98443104',
            'Perjalanan Wisata di Palu',
            NULL,
            '915.98443104 Perjalanan Wisata di Palu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984431' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Palu Timur, Palu Barat, Palu Selatan, Palu Utara, Ulujadi, Tatanga, Tawaeli, Mantikulore"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":134,"raw_title":"915.98443104 Perjalanan Wisata di Palu"}]'::jsonb,
            134,
            'Begitu juga tempat wisata/pariwisata Palu Timur, Palu Barat, Palu Selatan, Palu Utara, Ulujadi, Tatanga, Tawaeli, Mantikulore'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98443204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98443204',
            'Perjalanan Wisata di Sigi',
            NULL,
            '915.98443204 Perjalanan Wisata di Sigi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984432' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sigi Biromaru, Palolo, Nokilalaki, Lindu, Kulawi, Kulawi Selatan, Pipikoro, Gumbasa, Dolo Selatan,"},{"type":"note","text":"Tanambulava, Dolo Barat, Dolo, Kinovaro, Marawola, Marawola Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":135,"raw_title":"915.98443204 Perjalanan Wisata di Sigi"}]'::jsonb,
            135,
            'Begitu juga tempat wisata/pariwisata Sigi Biromaru, Palolo, Nokilalaki, Lindu, Kulawi, Kulawi Selatan, Pipikoro, Gumbasa, Dolo Selatan,
Tanambulava, Dolo Barat, Dolo, Kinovaro, Marawola, Marawola Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98444104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98444104',
            'Perjalanan Wisata di Poso',
            NULL,
            '915.98444104 Perjalanan Wisata di Poso',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984441' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Poso Kota, Poso Pesisir, Lage, Pamona Puselemba, Pamona Timur, Pamona Selatan, Lore Utara,"},{"type":"note","text":"Lore Tengah, Lore Selatan, Poso Pesisir Utara, Poso Pesisir Selatan, Pamona Barat, Poso Kota Selatan, Poso Kota Utara, Lore Barat,"},{"type":"note","text":"Lore Timur, Lore Piore, Pamona Tenggara, Pamona Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":135,"raw_title":"915.98444104 Perjalanan Wisata di Poso"}]'::jsonb,
            135,
            'Begitu juga tempat wisata/pariwisata Poso Kota, Poso Pesisir, Lage, Pamona Puselemba, Pamona Timur, Pamona Selatan, Lore Utara,
Lore Tengah, Lore Selatan, Poso Pesisir Utara, Poso Pesisir Selatan, Pamona Barat, Poso Kota Selatan, Poso Kota Utara, Lore Barat,
Lore Timur, Lore Piore, Pamona Tenggara, Pamona Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98444204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98444204',
            'Perjalanan Wisata di Morowali',
            NULL,
            '915.98444204 Perjalanan Wisata di Morowali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984442' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bungku Tengah, Bungku Selatan, Menui Kepulauan, Bungku Barat, Bumi Raya, Bahodopi, Wita"},{"type":"note","text":"Ponda, Bungku Pesisir, Bungku Timur, Petasia Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":135,"raw_title":"915.98444204 Perjalanan Wisata di Morowali"}]'::jsonb,
            135,
            'Begitu juga tempat wisata/pariwisata Bungku Tengah, Bungku Selatan, Menui Kepulauan, Bungku Barat, Bumi Raya, Bahodopi, Wita
Ponda, Bungku Pesisir, Bungku Timur, Petasia Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98444304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98444304',
            'Perjalanan Wisata di Morowali Utara',
            NULL,
            '915.98444304 Perjalanan Wisata di Morowali Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984443' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Petasia, Petasia Timur, Lembo Raya, Lembo, Mori Atas, Mori Utara, Soyo Jaya, Bungku Utara,"},{"type":"note","text":"Mamosalato"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":135,"raw_title":"915.98444304 Perjalanan Wisata di Morowali Utara"}]'::jsonb,
            135,
            'Begitu juga tempat wisata/pariwisata Petasia, Petasia Timur, Lembo Raya, Lembo, Mori Atas, Mori Utara, Soyo Jaya, Bungku Utara,
Mamosalato'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98445104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98445104',
            'Perjalanan Wisata di Banggai',
            NULL,
            '915.98445104 Perjalanan Wisata di Banggai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984451' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Batui, Bunta, Kintom, Luwuk, Lamala, Balantak, Pagimana, Bualemo, Toili, Masama, Luwuk Timur,"},{"type":"note","text":"Toili Barat, Nuhon, Moilong, Batui Selatan, Lobu, Simpang Raya, Balantak Selatan, Balantak Utara, Luwuk Selatan, Luwuk Utara,"},{"type":"note","text":"Mantoh, Nambo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":135,"raw_title":"915.98445104 Perjalanan Wisata di Banggai"}]'::jsonb,
            135,
            'Begitu juga tempat wisata/pariwisata Batui, Bunta, Kintom, Luwuk, Lamala, Balantak, Pagimana, Bualemo, Toili, Masama, Luwuk Timur,
Toili Barat, Nuhon, Moilong, Batui Selatan, Lobu, Simpang Raya, Balantak Selatan, Balantak Utara, Luwuk Selatan, Luwuk Utara,
Mantoh, Nambo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98445204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98445204',
            'Perjalanan Wisata di Banggai Kepulauan',
            NULL,
            '915.98445204 Perjalanan Wisata di Banggai Kepulauan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984452' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Totikum, Tinangkung, Liang, Bulagi, Buko, Bulagi Selatan, Tinangkung Selatan, Totikum Selatan,"},{"type":"note","text":"Peling Tengah, Bulagi Utara, Buko Selatan, Tinangkung Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":136,"raw_title":"915.98445204 Perjalanan Wisata di Banggai Kepulauan"}]'::jsonb,
            136,
            'Begitu juga tempat wisata/pariwisata Totikum, Tinangkung, Liang, Bulagi, Buko, Bulagi Selatan, Tinangkung Selatan, Totikum Selatan,
Peling Tengah, Bulagi Utara, Buko Selatan, Tinangkung Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98445304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98445304',
            'Perjalanan Wisata di Banggai Laut',
            NULL,
            '915.98445304 Perjalanan Wisata di Banggai Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984453' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Banggai, Banggai Utara, Bokan Kepulauan, Bangkurung, labobo, Banggai Selatan, Banggai"},{"type":"note","text":"Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":136,"raw_title":"915.98445304 Perjalanan Wisata di Banggai Laut"}]'::jsonb,
            136,
            'Begitu juga tempat wisata/pariwisata Banggai, Banggai Utara, Bokan Kepulauan, Bangkurung, labobo, Banggai Selatan, Banggai
Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98445404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98445404',
            'Perjalanan Wisata di Tojo Una-Una',
            NULL,
            '915.98445404 Perjalanan Wisata di Tojo Una-Una',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984454' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Una Una, Togean, Walea Kepulauan, Ampana Tete, Ampana Kota, Ulubongka, Tojo Barat, Tojo,"},{"type":"note","text":"Walea Besar"},{"type":"note","text":"Geografi Sulawesi Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":136,"raw_title":"915.98445404 Perjalanan Wisata di Tojo Una-Una"}]'::jsonb,
            136,
            'Begitu juga tempat wisata/pariwisata Una Una, Togean, Walea Kepulauan, Ampana Tete, Ampana Kota, Ulubongka, Tojo Barat, Tojo,
Walea Besar
Geografi Sulawesi Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98461104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98461104',
            'Perjalanan Wisata di Mamuju Utara',
            NULL,
            '915.98461104 Perjalanan Wisata di Mamuju Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bambalamotu, Pasangkayu, Baras, Sarudu, Dapurang, Duripoku, Bulu Taba, Tikke Raya,"},{"type":"note","text":"Pedongga, Bambaira, Sarjo, Lariang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":137,"raw_title":"915.98461104 Perjalanan Wisata di Mamuju Utara"}]'::jsonb,
            137,
            'Begitu juga tempat wisata/pariwisata Bambalamotu, Pasangkayu, Baras, Sarudu, Dapurang, Duripoku, Bulu Taba, Tikke Raya,
Pedongga, Bambaira, Sarjo, Lariang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98461204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98461204',
            'Perjalanan Wisata di Mamuju',
            NULL,
            '915.98461204 Perjalanan Wisata di Mamuju',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984612' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mamuju, Tapalang, Kalukku, Kalumpang, Papalang, Sampaga, Tommo, Simboro dan Kepulauan,"},{"type":"note","text":"Tapalang Barat, Bonehau, Kep. Bala Balakang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":137,"raw_title":"915.98461204 Perjalanan Wisata di Mamuju"}]'::jsonb,
            137,
            'Begitu juga tempat wisata/pariwisata Mamuju, Tapalang, Kalukku, Kalumpang, Papalang, Sampaga, Tommo, Simboro dan Kepulauan,
Tapalang Barat, Bonehau, Kep. Bala Balakang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98462104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98462104',
            'Perjalanan Wisata di Mamasa',
            NULL,
            '915.98462104 Perjalanan Wisata di Mamasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mambi, Aralle, Mamasa, Pana, Tabulahan, Sumarorong, Messawa, Sesenapadang, Tanduk Kalua,"},{"type":"note","text":"Tabang, Bambang, Balla, Nosu, Tawalian, Rantebulahan Timur, Buntumalangka, Mehalaan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":138,"raw_title":"915.98462104 Perjalanan Wisata di Mamasa"}]'::jsonb,
            138,
            'Begitu juga tempat wisata/pariwisata Mambi, Aralle, Mamasa, Pana, Tabulahan, Sumarorong, Messawa, Sesenapadang, Tanduk Kalua,
Tabang, Bambang, Balla, Nosu, Tawalian, Rantebulahan Timur, Buntumalangka, Mehalaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98462204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98462204',
            'Perjalanan Wisata di Mamuju Tengah',
            NULL,
            '915.98462204 Perjalanan Wisata di Mamuju Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tobadak, Pangale, Budong Budong, Topoyo, Karossa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":138,"raw_title":"915.98462204 Perjalanan Wisata di Mamuju Tengah"}]'::jsonb,
            138,
            'Begitu juga tempat wisata/pariwisata Tobadak, Pangale, Budong Budong, Topoyo, Karossa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98463104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98463104',
            'Perjalanan Wisata di Majene',
            NULL,
            '915.98463104 Perjalanan Wisata di Majene',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Banggae, Pamboang, Sendana, Malunda, Ulumunda, Tammerodo Sendana, Tubo Sendana,"},{"type":"note","text":"Banggae Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":138,"raw_title":"915.98463104 Perjalanan Wisata di Majene"}]'::jsonb,
            138,
            'Begitu juga tempat wisata/pariwisata Banggae, Pamboang, Sendana, Malunda, Ulumunda, Tammerodo Sendana, Tubo Sendana,
Banggae Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98471104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98471104',
            'Perjalanan Wisata di Luwu Utara',
            NULL,
            '915.98471104 Perjalanan Wisata di Luwu Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984711' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Malangke, Bone Bone, Masamba, Sabbang, Limbong, Sukamaju, Seko, Malangke Barat, Rampi,"},{"type":"note","text":"Mappedeceng, Baebunta, Tana Lili"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":143,"raw_title":"915.98471104 Perjalanan Wisata di Luwu Utara"}]'::jsonb,
            143,
            'Begitu juga tempat wisata/pariwisata Malangke, Bone Bone, Masamba, Sabbang, Limbong, Sukamaju, Seko, Malangke Barat, Rampi,
Mappedeceng, Baebunta, Tana Lili'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98471204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98471204',
            'Perjalanan Wisata di Luwu Timur',
            NULL,
            '915.98471204 Perjalanan Wisata di Luwu Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984712' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wisata di Luwu dan Palopo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":143,"raw_title":"915.98471204 Perjalanan Wisata di Luwu Timur"}]'::jsonb,
            143,
            'Begitu juga tempat wisata/pariwisata Wisata di Luwu dan Palopo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98472104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98472104',
            'Perjalanan Wisata di Luwu',
            NULL,
            '915.98472104 Perjalanan Wisata di Luwu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984721' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Basse Sangtempe, Larompong, Suli, Bajo, Bua Ponrang, Walenrang, Belopa, Bua, Lamasi,"},{"type":"note","text":"Larompong Selatan, Ponrang, Latimojong, Kamanre, Belopa Utara, Walenrang Barat, Walenrang Utara, Walenrang Timur, Lamasi"},{"type":"note","text":"Timur, Suli Barat, Bajo Barat, Ponrang Selatan, Basse Sangtempe Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":143,"raw_title":"915.98472104 Perjalanan Wisata di Luwu"}]'::jsonb,
            143,
            'Begitu juga tempat wisata/pariwisata Basse Sangtempe, Larompong, Suli, Bajo, Bua Ponrang, Walenrang, Belopa, Bua, Lamasi,
Larompong Selatan, Ponrang, Latimojong, Kamanre, Belopa Utara, Walenrang Barat, Walenrang Utara, Walenrang Timur, Lamasi
Timur, Suli Barat, Bajo Barat, Ponrang Selatan, Basse Sangtempe Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98472204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98472204',
            'Perjalanan Wisata di Palopo',
            NULL,
            '915.98472204 Perjalanan Wisata di Palopo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984722' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wara, Wara Utara, Wara Selatan, Telluwanua, Wara Timur, Wara Barat, Sendana, Mungkajang,"},{"type":"note","text":"Bara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":143,"raw_title":"915.98472204 Perjalanan Wisata di Palopo"}]'::jsonb,
            143,
            'Begitu juga tempat wisata/pariwisata Wara, Wara Utara, Wara Selatan, Telluwanua, Wara Timur, Wara Barat, Sendana, Mungkajang,
Bara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98473104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98473104',
            'Perjalanan Wisata di Tana Toraja',
            NULL,
            '915.98473104 Perjalanan Wisata di Tana Toraja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984731' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Saluputi, Bittuang, Bonggakaradeng, Makale, Simbuang, Rantetayo, Mengkendek, Sangalla,"},{"type":"note","text":"Gandangbatu Sillanan, Rembon, Makale Utara, Mappak, Makale Selatan, Masanda, Sanalla Selatan, Sangalla Utara, Malimbong"},{"type":"note","text":"Balepe, Rano, Kurra"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":143,"raw_title":"915.98473104 Perjalanan Wisata di Tana Toraja"}]'::jsonb,
            143,
            'Begitu juga tempat wisata/pariwisata Saluputi, Bittuang, Bonggakaradeng, Makale, Simbuang, Rantetayo, Mengkendek, Sangalla,
Gandangbatu Sillanan, Rembon, Makale Utara, Mappak, Makale Selatan, Masanda, Sanalla Selatan, Sangalla Utara, Malimbong
Balepe, Rano, Kurra'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98473204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98473204',
            'Perjalanan Wisata di Toraja Utara',
            NULL,
            '915.98473204 Perjalanan Wisata di Toraja Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984732' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Rantepao, Sasean, Nanggala, Rindingallo, Buntao, Sa''dan, Sanggalangi, Sopai, Tikala, Balusu,"},{"type":"note","text":"Tallunglipu, Dende'' Piongan Napo, Buntu Pepasan, Baruppu, Kesu, Tondon, Bangkelekila, Rantebua, Sasean Suloara, Kapala Pitu,"},{"type":"note","text":"Awan Rante Karua"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":144,"raw_title":"915.98473204 Perjalanan Wisata di Toraja Utara"}]'::jsonb,
            144,
            'Begitu juga tempat wisata/pariwisata Rantepao, Sasean, Nanggala, Rindingallo, Buntao, Sa''dan, Sanggalangi, Sopai, Tikala, Balusu,
Tallunglipu, Dende'' Piongan Napo, Buntu Pepasan, Baruppu, Kesu, Tondon, Bangkelekila, Rantebua, Sasean Suloara, Kapala Pitu,
Awan Rante Karua'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98474104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98474104',
            'Perjalanan Wisata di Enrekang',
            NULL,
            '915.98474104 Perjalanan Wisata di Enrekang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984741' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Maiwa, Enrekang, Baraka, Anggeraja, Alla, Bungin, Cendana, Curio, Malua, Buntu Batu, Masalle,"},{"type":"note","text":"Baroko"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":144,"raw_title":"915.98474104 Perjalanan Wisata di Enrekang"}]'::jsonb,
            144,
            'Begitu juga tempat wisata/pariwisata Maiwa, Enrekang, Baraka, Anggeraja, Alla, Bungin, Cendana, Curio, Malua, Buntu Batu, Masalle,
Baroko'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98474204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98474204',
            'Perjalanan Wisata di Pinrang',
            NULL,
            '915.98474204 Perjalanan Wisata di Pinrang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984742' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Matirro Sompe, Suppa, Mattiro Bulu, Watang Sawito, Patampanua, Duampanua, Lembang,"},{"type":"note","text":"Cempa, Tiroang, Lansirang, Paleteang, Batu Lappa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":144,"raw_title":"915.98474204 Perjalanan Wisata di Pinrang"}]'::jsonb,
            144,
            'Begitu juga tempat wisata/pariwisata Matirro Sompe, Suppa, Mattiro Bulu, Watang Sawito, Patampanua, Duampanua, Lembang,
Cempa, Tiroang, Lansirang, Paleteang, Batu Lappa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98474304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98474304',
            'Perjalanan Wisata di Sidenreng Rappang',
            NULL,
            '915.98474304 Perjalanan Wisata di Sidenreng Rappang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984743' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Panca Lautan, Tellu Limpoe, Watang Pulu, Baranti, Panca Rijang, Kulo, Maritengngae, WT."},{"type":"note","text":"Sidenreng, Dua Pitue, Pitu Riawa, Pitu Raise"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":144,"raw_title":"915.98474304 Perjalanan Wisata di Sidenreng Rappang"}]'::jsonb,
            144,
            'Begitu juga tempat wisata/pariwisata Panca Lautan, Tellu Limpoe, Watang Pulu, Baranti, Panca Rijang, Kulo, Maritengngae, WT.
Sidenreng, Dua Pitue, Pitu Riawa, Pitu Raise'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98475104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98475104',
            'Perjalanan Wisata di Barru',
            NULL,
            '915.98475104 Perjalanan Wisata di Barru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984751' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tanete Riaja, Tanete Rilau, Barru, Soppeng Riaja, Mallusetasi, Pujananting, Balusu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":144,"raw_title":"915.98475104 Perjalanan Wisata di Barru"}]'::jsonb,
            144,
            'Begitu juga tempat wisata/pariwisata Tanete Riaja, Tanete Rilau, Barru, Soppeng Riaja, Mallusetasi, Pujananting, Balusu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98475204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98475204',
            'Perjalanan Wisata di Pare Pare',
            NULL,
            '915.98475204 Perjalanan Wisata di Pare Pare',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984752' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bacukiki, Ujung, Soreang, Bacukiki Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":145,"raw_title":"915.98475204 Perjalanan Wisata di Pare Pare"}]'::jsonb,
            145,
            'Begitu juga tempat wisata/pariwisata Bacukiki, Ujung, Soreang, Bacukiki Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98475304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98475304',
            'Perjalanan Wisata di Soppeng',
            NULL,
            '915.98475304 Perjalanan Wisata di Soppeng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984753' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Marioriwawo, Liliraja, Lilirilau, Lalabata, Marioriawa, Donri Donri, Ganra, Citta"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":145,"raw_title":"915.98475304 Perjalanan Wisata di Soppeng"}]'::jsonb,
            145,
            'Begitu juga tempat wisata/pariwisata Marioriwawo, Liliraja, Lilirilau, Lalabata, Marioriawa, Donri Donri, Ganra, Citta'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98475404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98475404',
            'Perjalanan Wisata di Pangkajene Kepulauan',
            NULL,
            '915.98475404 Perjalanan Wisata di Pangkajene Kepulauan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984754' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Liukang Tangaya, Liukang Kalmas, Liukang Tupabbiring, Pangkajene, Balocci, Bungoro,"},{"type":"note","text":"Labakkang, Marang, Segeri, Minasa Tene, Mandalle, Tondong Tallasa, Liukang Tupabbiring Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":145,"raw_title":"915.98475404 Perjalanan Wisata di Pangkajene Kepulauan"}]'::jsonb,
            145,
            'Begitu juga tempat wisata/pariwisata Liukang Tangaya, Liukang Kalmas, Liukang Tupabbiring, Pangkajene, Balocci, Bungoro,
Labakkang, Marang, Segeri, Minasa Tene, Mandalle, Tondong Tallasa, Liukang Tupabbiring Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98476104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98476104',
            'Perjalanan Wisata di Wajo',
            NULL,
            '915.98476104 Perjalanan Wisata di Wajo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984761' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sabangparu, Pammana, Takkalalla, Sajoanging, Majauleng, Tempe, Belawa, Tanasitolo,"},{"type":"note","text":"Maniangpajo, Pitumpanua, Bola, Penrang, Gilireng, Keera"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":145,"raw_title":"915.98476104 Perjalanan Wisata di Wajo"}]'::jsonb,
            145,
            'Begitu juga tempat wisata/pariwisata Sabangparu, Pammana, Takkalalla, Sajoanging, Majauleng, Tempe, Belawa, Tanasitolo,
Maniangpajo, Pitumpanua, Bola, Penrang, Gilireng, Keera'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98476204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98476204',
            'Perjalanan Wisata di Bone',
            NULL,
            '915.98476204 Perjalanan Wisata di Bone',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984762' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bontocani, Kahu, Kajuara, Salomekko, Tonra, Libureng, Mare, Sibulue, Barebbo, Cina, Ponre,"},{"type":"note","text":"Lappariaja, Lamuru, Ulaweng, Palakka, Awangpone, Tellu Siattinge, Ajangale, Dua Boccoe, Cenrana, Tanete Riattang, Tanete Riattang"},{"type":"note","text":"Barat, Tanete Riattang Timur, Amali, Tellulimpoe, Bengo, Patimpeng"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":145,"raw_title":"915.98476204 Perjalanan Wisata di Bone"}]'::jsonb,
            145,
            'Begitu juga tempat wisata/pariwisata Bontocani, Kahu, Kajuara, Salomekko, Tonra, Libureng, Mare, Sibulue, Barebbo, Cina, Ponre,
Lappariaja, Lamuru, Ulaweng, Palakka, Awangpone, Tellu Siattinge, Ajangale, Dua Boccoe, Cenrana, Tanete Riattang, Tanete Riattang
Barat, Tanete Riattang Timur, Amali, Tellulimpoe, Bengo, Patimpeng'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98477104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98477104',
            'Perjalanan Wisata di Makassar',
            NULL,
            '915.98477104 Perjalanan Wisata di Makassar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984771' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mariso, Mamajang, Makasar, Ujung Pandang, Wajo, Bontoala, Tallo, Ujun Tanah, Panakukkang,"},{"type":"note","text":"Tamalate, Biringkanaya, Manggala, Rappocini, Tamalanrea"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":145,"raw_title":"915.98477104 Perjalanan Wisata di Makassar"}]'::jsonb,
            145,
            'Begitu juga tempat wisata/pariwisata Mariso, Mamajang, Makasar, Ujung Pandang, Wajo, Bontoala, Tallo, Ujun Tanah, Panakukkang,
Tamalate, Biringkanaya, Manggala, Rappocini, Tamalanrea'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98477204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98477204',
            'Perjalanan Wisata di Maros',
            NULL,
            '915.98477204 Perjalanan Wisata di Maros',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984772' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mandai, Camba, Bantimurung, Maros Baru, Bontoa, Mallawa, Tanralili, Marusu, Simbang,"},{"type":"note","text":"Cenrana, Tompobulu, Lau, Moncong Loe, Turikale"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":146,"raw_title":"915.98477204 Perjalanan Wisata di Maros"}]'::jsonb,
            146,
            'Begitu juga tempat wisata/pariwisata Mandai, Camba, Bantimurung, Maros Baru, Bontoa, Mallawa, Tanralili, Marusu, Simbang,
Cenrana, Tompobulu, Lau, Moncong Loe, Turikale'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98477304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98477304',
            'Perjalanan Wisata di Gowa',
            NULL,
            '915.98477304 Perjalanan Wisata di Gowa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984773' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bontonompo, Bajeng, Tompobullu, Tinggimoncong, Parangloe, Bontomarannu, Palangga, Somba"},{"type":"note","text":"Upu, Bungaya, Tombolopao, Biringbulu, Barombong, Pattalasang, Manuju, Bontolempangang, Bontonompo Selatan, Parigi, Bajeng"},{"type":"note","text":"Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":146,"raw_title":"915.98477304 Perjalanan Wisata di Gowa"}]'::jsonb,
            146,
            'Begitu juga tempat wisata/pariwisata Bontonompo, Bajeng, Tompobullu, Tinggimoncong, Parangloe, Bontomarannu, Palangga, Somba
Upu, Bungaya, Tombolopao, Biringbulu, Barombong, Pattalasang, Manuju, Bontolempangang, Bontonompo Selatan, Parigi, Bajeng
Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98478104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98478104',
            'Perjalanan Wisata di Takalar',
            NULL,
            '915.98478104 Perjalanan Wisata di Takalar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984781' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mappakasunggu, Mangarabombang, Polombangkeng Selatan, Polombangkeng Utara, Galesong"},{"type":"note","text":"Selatan, Galesong Utara, Pattallassang, Sanrobone, Galesong"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":146,"raw_title":"915.98478104 Perjalanan Wisata di Takalar"}]'::jsonb,
            146,
            'Begitu juga tempat wisata/pariwisata Mappakasunggu, Mangarabombang, Polombangkeng Selatan, Polombangkeng Utara, Galesong
Selatan, Galesong Utara, Pattallassang, Sanrobone, Galesong'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98478204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98478204',
            'Perjalanan Wisata di Jeneponto',
            NULL,
            '915.98478204 Perjalanan Wisata di Jeneponto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984782' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bangkala, Tamalatea, Binamu, Batang, Kelara, Bangkala Barat, Bontoramba, Turatea, Arungkeke,"},{"type":"note","text":"Rumbia, Tarowang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":146,"raw_title":"915.98478204 Perjalanan Wisata di Jeneponto"}]'::jsonb,
            146,
            'Begitu juga tempat wisata/pariwisata Bangkala, Tamalatea, Binamu, Batang, Kelara, Bangkala Barat, Bontoramba, Turatea, Arungkeke,
Rumbia, Tarowang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98478304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98478304',
            'Perjalanan Wisata di Bantaeng',
            NULL,
            '915.98478304 Perjalanan Wisata di Bantaeng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984783' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bantaeng, Eremerasa, Tompo Bulu, Pajukukang, Uluere, Gantarang Keke, Sinoa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":146,"raw_title":"915.98478304 Perjalanan Wisata di Bantaeng"}]'::jsonb,
            146,
            'Begitu juga tempat wisata/pariwisata Bantaeng, Eremerasa, Tompo Bulu, Pajukukang, Uluere, Gantarang Keke, Sinoa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98479104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98479104',
            'Perjalanan Wisata di Sinjai',
            NULL,
            '915.98479104 Perjalanan Wisata di Sinjai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984791' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sinjai Barat, Sinjai Selatan, Sinjai Timur, Sinjai Tengah, Sinjai Utara, Bulupoddo, Sinjai Borong,"},{"type":"note","text":"Tellu Limpoe, Pulau Sembilan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":146,"raw_title":"915.98479104 Perjalanan Wisata di Sinjai"}]'::jsonb,
            146,
            'Begitu juga tempat wisata/pariwisata Sinjai Barat, Sinjai Selatan, Sinjai Timur, Sinjai Tengah, Sinjai Utara, Bulupoddo, Sinjai Borong,
Tellu Limpoe, Pulau Sembilan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98479204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98479204',
            'Perjalanan Wisata di Bulukumba',
            NULL,
            '915.98479204 Perjalanan Wisata di Bulukumba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984792' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Gantorang, Ujung Bulu, Bonto Bahari, Bonto Tiro, Herlang, Kajang, Bulukumpa, Kindang,"},{"type":"note","text":"Ujungloe, Rilauale"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":147,"raw_title":"915.98479204 Perjalanan Wisata di Bulukumba"}]'::jsonb,
            147,
            'Begitu juga tempat wisata/pariwisata Gantorang, Ujung Bulu, Bonto Bahari, Bonto Tiro, Herlang, Kajang, Bulukumpa, Kindang,
Ujungloe, Rilauale'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98479304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98479304',
            'Perjalanan Wisata di Kepulauan Selayar',
            NULL,
            '915.98479304 Perjalanan Wisata di Kepulauan Selayar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984793' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Benteng, Bontoharu, Bontomatene, Bontomanai, Bontosikuyu, Pasimasunggu, Pasimarannu, Taka"},{"type":"note","text":"Bonerate, Pasilambena, Pasimasunggu Timur, Buki"},{"type":"note","text":"Geografi Sulawesi Tenggara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":147,"raw_title":"915.98479304 Perjalanan Wisata di Kepulauan Selayar"}]'::jsonb,
            147,
            'Begitu juga tempat wisata/pariwisata Benteng, Bontoharu, Bontomatene, Bontomanai, Bontosikuyu, Pasimasunggu, Pasimarannu, Taka
Bonerate, Pasilambena, Pasimasunggu Timur, Buki
Geografi Sulawesi Tenggara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98481104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98481104',
            'Perjalanan Wisata di Kolaka Utara',
            NULL,
            '915.98481104 Perjalanan Wisata di Kolaka Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lasusua, Pakue, Batu Putih, Rante Angin, Kodeoha, Ngapa, Wawo, Lambai, Watunohu, Pakue"},{"type":"note","text":"Tengah, Pakue Utara, Porehu, Tolala, Tiwu, Katoi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":150,"raw_title":"915.98481104 Perjalanan Wisata di Kolaka Utara"}]'::jsonb,
            150,
            'Begitu juga tempat wisata/pariwisata Lasusua, Pakue, Batu Putih, Rante Angin, Kodeoha, Ngapa, Wawo, Lambai, Watunohu, Pakue
Tengah, Pakue Utara, Porehu, Tolala, Tiwu, Katoi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98481204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98481204',
            'Perjalanan Wisata di Konawe Utara',
            NULL,
            '915.98481204 Perjalanan Wisata di Konawe Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Asera, Wiwirano, Langgikima, Molawe, Lasolo, Lembo, Sawa, Oheo, Andowia, Motui"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":150,"raw_title":"915.98481204 Perjalanan Wisata di Konawe Utara"}]'::jsonb,
            150,
            'Begitu juga tempat wisata/pariwisata Asera, Wiwirano, Langgikima, Molawe, Lasolo, Lembo, Sawa, Oheo, Andowia, Motui'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98482104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98482104',
            'Perjalanan Wisata di Kolaka',
            NULL,
            '915.98482104 Perjalanan Wisata di Kolaka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984821' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wundulako, Kolaka, Pomalaa, Watubangga, Wolo, Baula, Latambaga, Tanggetada, Samaturu,"},{"type":"note","text":"Toari, Polinggona"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":150,"raw_title":"915.98482104 Perjalanan Wisata di Kolaka"}]'::jsonb,
            150,
            'Begitu juga tempat wisata/pariwisata Wundulako, Kolaka, Pomalaa, Watubangga, Wolo, Baula, Latambaga, Tanggetada, Samaturu,
Toari, Polinggona'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98482204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98482204',
            'Perjalanan Wisata di Kolaka Timur',
            NULL,
            '915.98482204 Perjalanan Wisata di Kolaka Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tirawuta, Loea, Ladongi, Poli Polia, Lambandia, Lalolae, Mowewe, Uluiwoi, Tinondo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":150,"raw_title":"915.98482204 Perjalanan Wisata di Kolaka Timur"}]'::jsonb,
            150,
            'Begitu juga tempat wisata/pariwisata Tirawuta, Loea, Ladongi, Poli Polia, Lambandia, Lalolae, Mowewe, Uluiwoi, Tinondo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98482304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98482304',
            'Perjalanan Wisata di Konawe',
            NULL,
            '915.98482304 Perjalanan Wisata di Konawe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984823' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lambuya, Unaaha, Wawotobi, Pondidaha, Sampara, Abuki, Soropia, Tongauna, Latoma, Puriala,"},{"type":"note","text":"Uepai, Wonggeduku, Besulutu, Bondoala, Routa, Anggaberi, Meluhu, Amonggedo, Asinua, Konawe, Kapoiala, Lalonggasumeeto,"},{"type":"note","text":"Onembute"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":150,"raw_title":"915.98482304 Perjalanan Wisata di Konawe"}]'::jsonb,
            150,
            'Begitu juga tempat wisata/pariwisata Lambuya, Unaaha, Wawotobi, Pondidaha, Sampara, Abuki, Soropia, Tongauna, Latoma, Puriala,
Uepai, Wonggeduku, Besulutu, Bondoala, Routa, Anggaberi, Meluhu, Amonggedo, Asinua, Konawe, Kapoiala, Lalonggasumeeto,
Onembute'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98483104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98483104',
            'Perjalanan Wisata di Kendari',
            NULL,
            '915.98483104 Perjalanan Wisata di Kendari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mandonga, Kendari, Baruga, Poasia, Kendari Barat, Abeli, Wua-Wua, Kadia, Puuwatu, Kambu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":151,"raw_title":"915.98483104 Perjalanan Wisata di Kendari"}]'::jsonb,
            151,
            'Begitu juga tempat wisata/pariwisata Mandonga, Kendari, Baruga, Poasia, Kendari Barat, Abeli, Wua-Wua, Kadia, Puuwatu, Kambu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98483204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98483204',
            'Perjalanan Wisata di Konawe Selatan',
            NULL,
            '915.98483204 Perjalanan Wisata di Konawe Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tinanggea, Angata, Andoolo, Palangga, Landono, Lainea, Konda, Ranomeeto, Kolono, Moramo,"},{"type":"note","text":"Laonti, Lalembuu, Benua, Palangga Selatan, Mowila, Moramo Utara, Buke, Wolasi, Laeya, Baito, Basala, Ranomeeta Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":151,"raw_title":"915.98483204 Perjalanan Wisata di Konawe Selatan"}]'::jsonb,
            151,
            'Begitu juga tempat wisata/pariwisata Tinanggea, Angata, Andoolo, Palangga, Landono, Lainea, Konda, Ranomeeto, Kolono, Moramo,
Laonti, Lalembuu, Benua, Palangga Selatan, Mowila, Moramo Utara, Buke, Wolasi, Laeya, Baito, Basala, Ranomeeta Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98483304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98483304',
            'Perjalanan Wisata di Bombana',
            NULL,
            '915.98483304 Perjalanan Wisata di Bombana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984833' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Poleang, Poleang Timur, Rarowatu, Rumbia, Kabaena, Kabaena Timur, Poleang Barat, Mata Oleo,"},{"type":"note","text":"Rarowatu Utara, Poleang Utara, Poleang Selatan, Poleang Tenggara, Kabaena Selatan, Kabaena Barat, Kabaena Utara, Kabaena"},{"type":"note","text":"Tengah, Kep. Masaloka Raya, Rumbia Tengah, Poleang Tengah, Tontonunu, Lantari Jaya, Mata Usu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":151,"raw_title":"915.98483304 Perjalanan Wisata di Bombana"}]'::jsonb,
            151,
            'Begitu juga tempat wisata/pariwisata Poleang, Poleang Timur, Rarowatu, Rumbia, Kabaena, Kabaena Timur, Poleang Barat, Mata Oleo,
Rarowatu Utara, Poleang Utara, Poleang Selatan, Poleang Tenggara, Kabaena Selatan, Kabaena Barat, Kabaena Utara, Kabaena
Tengah, Kep. Masaloka Raya, Rumbia Tengah, Poleang Tengah, Tontonunu, Lantari Jaya, Mata Usu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98483404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98483404',
            'Perjalanan Wisata di Konawe Kepulauan',
            NULL,
            '915.98483404 Perjalanan Wisata di Konawe Kepulauan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wawonii Barat, Wawonii Utara, Wawonii Timur Laut, Wawonii Timur, Wawonii Tenggara, Wawonii"},{"type":"note","text":"Selatan, Wawonii Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":151,"raw_title":"915.98483404 Perjalanan Wisata di Konawe Kepulauan"}]'::jsonb,
            151,
            'Begitu juga tempat wisata/pariwisata Wawonii Barat, Wawonii Utara, Wawonii Timur Laut, Wawonii Timur, Wawonii Tenggara, Wawonii
Selatan, Wawonii Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98484104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98484104',
            'Perjalanan Wisata di Muna',
            NULL,
            '915.98484104 Perjalanan Wisata di Muna',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984841' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Maginti, Tiworo Tengah, Tiworo Kepulauan, Sewergadi, Kusambi, Napabalano, Maligano,"},{"type":"note","text":"Wakorumba Selatan, Lasalepa, Batalaiwaru, Katobu, Duruka, Lohia, Watopute, Kontunaga, Barangka, Lawa, Kabangka, Kabawo,"},{"type":"note","text":"Parigi, Bone, Tongkuno, Pasir Putih, Kontu Kowuna, Marobo, Tongkuno Selatan, Pasi Kolaga, Batukara, Wa Daga, Napano Kusambi,"},{"type":"note","text":"Towea, Tiworo Selatan, Tiworo Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":151,"raw_title":"915.98484104 Perjalanan Wisata di Muna"}]'::jsonb,
            151,
            'Begitu juga tempat wisata/pariwisata Maginti, Tiworo Tengah, Tiworo Kepulauan, Sewergadi, Kusambi, Napabalano, Maligano,
Wakorumba Selatan, Lasalepa, Batalaiwaru, Katobu, Duruka, Lohia, Watopute, Kontunaga, Barangka, Lawa, Kabangka, Kabawo,
Parigi, Bone, Tongkuno, Pasir Putih, Kontu Kowuna, Marobo, Tongkuno Selatan, Pasi Kolaga, Batukara, Wa Daga, Napano Kusambi,
Towea, Tiworo Selatan, Tiworo Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98484204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98484204',
            'Perjalanan Wisata di Buton Utara',
            NULL,
            '915.98484204 Perjalanan Wisata di Buton Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kulisusu, Kambowa, Bonegunu, Kulisusu Barat, Kulisusu Utara, Wakorumba Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":151,"raw_title":"915.98484204 Perjalanan Wisata di Buton Utara"}]'::jsonb,
            151,
            'Begitu juga tempat wisata/pariwisata Kulisusu, Kambowa, Bonegunu, Kulisusu Barat, Kulisusu Utara, Wakorumba Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98485104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98485104',
            'Perjalanan Wisata di Buton',
            NULL,
            '915.98485104 Perjalanan Wisata di Buton',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984851' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mawasangka, Mawasanga Timur, Lakudo, Gu, Batauga, Sampolawa, Pasarwajo, Telaga Raya,"},{"type":"note","text":"Kadatua, Siompu, Batu Atas, Kapontori, Lasalimu, Lasalimu Selatan, Mawasangka Tengah, Sangia Wambulu, Siotapina, Wolowa,"},{"type":"note","text":"Wabula, Lapandewa, Siompu Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":152,"raw_title":"915.98485104 Perjalanan Wisata di Buton"}]'::jsonb,
            152,
            'Begitu juga tempat wisata/pariwisata Mawasangka, Mawasanga Timur, Lakudo, Gu, Batauga, Sampolawa, Pasarwajo, Telaga Raya,
Kadatua, Siompu, Batu Atas, Kapontori, Lasalimu, Lasalimu Selatan, Mawasangka Tengah, Sangia Wambulu, Siotapina, Wolowa,
Wabula, Lapandewa, Siompu Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98485204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98485204',
            'Perjalanan Wisata di Bau Bau',
            NULL,
            '915.98485204 Perjalanan Wisata di Bau Bau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Betoambiri, Wolio, Sora Walio, Bungi, Kokalukuna, Murhum, Lea-Lea, Batupoaro"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":152,"raw_title":"915.98485204 Perjalanan Wisata di Bau Bau"}]'::jsonb,
            152,
            'Begitu juga tempat wisata/pariwisata Betoambiri, Wolio, Sora Walio, Bungi, Kokalukuna, Murhum, Lea-Lea, Batupoaro'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98485304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98485304',
            'Perjalanan Wisata di Wakatobi',
            NULL,
            '915.98485304 Perjalanan Wisata di Wakatobi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984853' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wangi-Wangi, Kaledupa, Tomia, Binongko, Wangi Wangi Selatan, Kaledupa Selatan, Tomia Timur,"},{"type":"note","text":"Togo Binongko"},{"type":"note","text":"Geografi dan Perjalanan Wisata di Kepulauan Maluku"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":152,"raw_title":"915.98485304 Perjalanan Wisata di Wakatobi"}]'::jsonb,
            152,
            'Begitu juga tempat wisata/pariwisata Wangi-Wangi, Kaledupa, Tomia, Binongko, Wangi Wangi Selatan, Kaledupa Selatan, Tomia Timur,
Togo Binongko
Geografi dan Perjalanan Wisata di Kepulauan Maluku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [915.98282304 … 915.98485304] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
