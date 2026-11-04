-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [915.98128104 … 915.98282204] (Bagian 17 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98128104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98128104',
            'Perjalanan Wisata di Dairi',
            NULL,
            '915.98128104 Perjalanan Wisata di Dairi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sidikalang, Sumbul, Tigalingga, Siempat Nempu, Silima Pungga Punga, Tanah Pinem, Siempat"},{"type":"note","text":"Nempu Hulu, Siempat Nempu Hilir, Pegagan Hilir, Parbuluan, Lae Parira, Gunung Sitember, Brampu, Silahisabungan, Sitinjo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":20,"raw_title":"915.98128104 Perjalanan Wisata di Dairi"}]'::jsonb,
            20,
            'Begitu juga tempat wisata/pariwisata Sidikalang, Sumbul, Tigalingga, Siempat Nempu, Silima Pungga Punga, Tanah Pinem, Siempat
Nempu Hulu, Siempat Nempu Hilir, Pegagan Hilir, Parbuluan, Lae Parira, Gunung Sitember, Brampu, Silahisabungan, Sitinjo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98128204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98128204',
            'Perjalanan Wisata di Pakpak Barat',
            NULL,
            '915.98128204 Perjalanan Wisata di Pakpak Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sitelu Tali Urang Jehe, Kerajaan, Salak, Sitelu Tali Urang Julu, Pergetteng Getteng Sengkut,"},{"type":"note","text":"Pagindar, Tinada, Siempat Rube"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":20,"raw_title":"915.98128204 Perjalanan Wisata di Pakpak Barat"}]'::jsonb,
            20,
            'Begitu juga tempat wisata/pariwisata Sitelu Tali Urang Jehe, Kerajaan, Salak, Sitelu Tali Urang Julu, Pergetteng Getteng Sengkut,
Pagindar, Tinada, Siempat Rube'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98128304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98128304',
            'Perjalanan Wisata di Karo',
            NULL,
            '915.98128304 Perjalanan Wisata di Karo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kabanjahe, Berastagi, Barusjahe, Tigapanah, Merek, Munte, Juhar, Tigabinanga, Laubaleng,"},{"type":"note","text":"Mardingding, Payung, Simpang Empat, Kutabuluh, Dolat Rayat, Merdeka, Naman Teran, Tiganderket"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":20,"raw_title":"915.98128304 Perjalanan Wisata di Karo"}]'::jsonb,
            20,
            'Begitu juga tempat wisata/pariwisata Kabanjahe, Berastagi, Barusjahe, Tigapanah, Merek, Munte, Juhar, Tigabinanga, Laubaleng,
Mardingding, Payung, Simpang Empat, Kutabuluh, Dolat Rayat, Merdeka, Naman Teran, Tiganderket'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98129104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98129104',
            'Perjalanan Wisata di Nias',
            NULL,
            '915.98129104 Perjalanan Wisata di Nias',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981291' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Hiliduho, Gido, Idano Gawo, Bawolato, Hiliserangkai, Botomuzoi, Ulugawo, Ma''u, Somolo-Molo,"},{"type":"note","text":"Sogae''adu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":20,"raw_title":"915.98129104 Perjalanan Wisata di Nias"}]'::jsonb,
            20,
            'Begitu juga tempat wisata/pariwisata Hiliduho, Gido, Idano Gawo, Bawolato, Hiliserangkai, Botomuzoi, Ulugawo, Ma''u, Somolo-Molo,
Sogae''adu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98129204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98129204',
            'Perjalanan Wisata di Nias Utara',
            NULL,
            '915.98129204 Perjalanan Wisata di Nias Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981292' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lotu, Sawo, Tuhemberua, Sitolu Ori, Namohalu Esiwa, Alasa Talumuzoi, Alasa, Tugala Oyo, Afulu,"},{"type":"note","text":"Lahewa, Lahewa Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":20,"raw_title":"915.98129204 Perjalanan Wisata di Nias Utara"}]'::jsonb,
            20,
            'Begitu juga tempat wisata/pariwisata Lotu, Sawo, Tuhemberua, Sitolu Ori, Namohalu Esiwa, Alasa Talumuzoi, Alasa, Tugala Oyo, Afulu,
Lahewa, Lahewa Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98129304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98129304',
            'Perjalanan Wisata di Nias Selatan',
            NULL,
            '915.98129304 Perjalanan Wisata di Nias Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981293' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lolomatua, Gomo, Lahusa, Hibala, Pulau-Pulau Batu, Teluk Dalam, Amandraya, Lalowa''u, Susua,"},{"type":"note","text":"Maniamolo, Hilimegai, Toma, Mazino, Umbunasi, Aramo, Pulau-Pulau Batu Timur, Mazo, Fanayama, Ulunoyo, Huruna, O''o''u,"},{"type":"note","text":"Onohazumba, Hilisalawa''ahe, Ulususua, Sidua''ori, Somambawa, Boronadu, Simuk, Pulau-Pulau Batu Barat, Pulau-Pulau Batu Utara,"},{"type":"note","text":"Tanah Masa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":21,"raw_title":"915.98129304 Perjalanan Wisata di Nias Selatan"}]'::jsonb,
            21,
            'Begitu juga tempat wisata/pariwisata Lolomatua, Gomo, Lahusa, Hibala, Pulau-Pulau Batu, Teluk Dalam, Amandraya, Lalowa''u, Susua,
Maniamolo, Hilimegai, Toma, Mazino, Umbunasi, Aramo, Pulau-Pulau Batu Timur, Mazo, Fanayama, Ulunoyo, Huruna, O''o''u,
Onohazumba, Hilisalawa''ahe, Ulususua, Sidua''ori, Somambawa, Boronadu, Simuk, Pulau-Pulau Batu Barat, Pulau-Pulau Batu Utara,
Tanah Masa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98129404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98129404',
            'Perjalanan Wisata di Nias Barat',
            NULL,
            '915.98129404 Perjalanan Wisata di Nias Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981294' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lahomi, Sirombu, Mandrehe Barat, Moro''o, Mandrehe, Mandrehe Utara, Lolofitu Moi, Ulu Moro''o"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":21,"raw_title":"915.98129404 Perjalanan Wisata di Nias Barat"}]'::jsonb,
            21,
            'Begitu juga tempat wisata/pariwisata Lahomi, Sirombu, Mandrehe Barat, Moro''o, Mandrehe, Mandrehe Utara, Lolofitu Moi, Ulu Moro''o'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98129504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98129504',
            'Perjalanan Wisata di Gunung Sitoli',
            NULL,
            '915.98129504 Perjalanan Wisata di Gunung Sitoli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981295' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Gunungsitoli, Gunungsitoli Selatan, Gunungsitoli Utara, Gunungsitoli Idanoi, Gunungsitoli Alo''oa,"},{"type":"note","text":"Gunungsitoli Barat"},{"type":"note","text":"Geografi Sumatera Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":21,"raw_title":"915.98129504 Perjalanan Wisata di Gunung Sitoli"}]'::jsonb,
            21,
            'Begitu juga tempat wisata/pariwisata Gunungsitoli, Gunungsitoli Selatan, Gunungsitoli Utara, Gunungsitoli Idanoi, Gunungsitoli Alo''oa,
Gunungsitoli Barat
Geografi Sumatera Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98132104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98132104',
            'Perjalanan Wisata di Kabupaten Solok',
            NULL,
            '915.98132104 Perjalanan Wisata di Kabupaten Solok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pantai Cermin, Lembah Gumanti, Payung Sekaki, Sembang Jaya, Gunung Talang, Bukit Sundi, IX"},{"type":"note","text":"Koto Sei Lasi, Kubung, X Koto Singkarak, X Koto Diatas, Junjung Siri, Hiliran Gumanti, Tigo Lurah, Danau Kembar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":25,"raw_title":"915.98132104 Perjalanan Wisata di Kabupaten Solok"}]'::jsonb,
            25,
            'Begitu juga tempat wisata/pariwisata Pantai Cermin, Lembah Gumanti, Payung Sekaki, Sembang Jaya, Gunung Talang, Bukit Sundi, IX
Koto Sei Lasi, Kubung, X Koto Singkarak, X Koto Diatas, Junjung Siri, Hiliran Gumanti, Tigo Lurah, Danau Kembar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98132204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98132204',
            'Perjalanan Wisata di Kota Solok',
            NULL,
            '915.98132204 Perjalanan Wisata di Kota Solok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lubuk Sikarah, Tanjung Harapan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":25,"raw_title":"915.98132204 Perjalanan Wisata di Kota Solok"}]'::jsonb,
            25,
            'Begitu juga tempat wisata/pariwisata Lubuk Sikarah, Tanjung Harapan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98132304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98132304',
            'Perjalanan Wisata di Solok Selatan',
            NULL,
            '915.98132304 Perjalanan Wisata di Solok Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sangir, Sungai Pagu, Koto Parik Gadang Diateh, Sangir Jujuan, Sangir Batang Hari, Pauh Duo,"},{"type":"note","text":"Sangir Balai Janggo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":25,"raw_title":"915.98132304 Perjalanan Wisata di Solok Selatan"}]'::jsonb,
            25,
            'Begitu juga tempat wisata/pariwisata Sangir, Sungai Pagu, Koto Parik Gadang Diateh, Sangir Jujuan, Sangir Batang Hari, Pauh Duo,
Sangir Balai Janggo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98133104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98133104',
            'Perjalanan Wisata di Sijunjung',
            NULL,
            '915.98133104 Perjalanan Wisata di Sijunjung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Koto Baru, Pulau Punjung,Tanjung Gadang, Sijunjung, IV Nagari, Kamang Baru, Lubuak Tarok,"},{"type":"note","text":"Koto VII, Sumpur Kudus, Kupitan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":25,"raw_title":"915.98133104 Perjalanan Wisata di Sijunjung"}]'::jsonb,
            25,
            'Begitu juga tempat wisata/pariwisata Koto Baru, Pulau Punjung,Tanjung Gadang, Sijunjung, IV Nagari, Kamang Baru, Lubuak Tarok,
Koto VII, Sumpur Kudus, Kupitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98133204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98133204',
            'Perjalanan Wisata di Dharmasraya',
            NULL,
            '915.98133204 Perjalanan Wisata di Dharmasraya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Koto Baru, Pulau Punjung, Sungai Rumbai, Sitiung, Sembilan Koto, Timpeh, Koto Salak, Tiumang,"},{"type":"note","text":"Padang Laweh, Asam Jujuhan, Koto Besar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":25,"raw_title":"915.98133204 Perjalanan Wisata di Dharmasraya"}]'::jsonb,
            25,
            'Begitu juga tempat wisata/pariwisata Koto Baru, Pulau Punjung, Sungai Rumbai, Sitiung, Sembilan Koto, Timpeh, Koto Salak, Tiumang,
Padang Laweh, Asam Jujuhan, Koto Besar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98133304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98133304',
            'Perjalanan Wisata di Sawah Lunto',
            NULL,
            '915.98133304 Perjalanan Wisata di Sawah Lunto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lembah Segar, Barangin, Silungkang, Talawi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":26,"raw_title":"915.98133304 Perjalanan Wisata di Sawah Lunto"}]'::jsonb,
            26,
            'Begitu juga tempat wisata/pariwisata Lembah Segar, Barangin, Silungkang, Talawi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98134104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98134104',
            'Perjalanan Wisata di Tanah Datar',
            NULL,
            '915.98134104 Perjalanan Wisata di Tanah Datar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata X Koto, Batipuh, Rambatan, Lima Kaum, Tanjung Emas, Lintau Buo, Sungayang, Sungai Tarab,"},{"type":"note","text":"Pariangan, Salimpauang, Padang Ganting, Tanjuang Baru, Lintau Buo Utara, Batipuah Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":26,"raw_title":"915.98134104 Perjalanan Wisata di Tanah Datar"}]'::jsonb,
            26,
            'Begitu juga tempat wisata/pariwisata X Koto, Batipuh, Rambatan, Lima Kaum, Tanjung Emas, Lintau Buo, Sungayang, Sungai Tarab,
Pariangan, Salimpauang, Padang Ganting, Tanjuang Baru, Lintau Buo Utara, Batipuah Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98134204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98134204',
            'Perjalanan Wisata di Padang Panjang',
            NULL,
            '915.98134204 Perjalanan Wisata di Padang Panjang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Padang Panjang Timur, Padang Panjang Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":26,"raw_title":"915.98134204 Perjalanan Wisata di Padang Panjang"}]'::jsonb,
            26,
            'Begitu juga tempat wisata/pariwisata Padang Panjang Timur, Padang Panjang Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98135104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98135104',
            'Perjalanan Wisata di Padang Pariaman',
            NULL,
            '915.98135104 Perjalanan Wisata di Padang Pariaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981351' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lubuk Alung, Batang Anai, Nan Sabaris, 2 x 11 Enam Lingkuang, VII Koto Sungai Sarik, V Koto"},{"type":"note","text":"Kampung Dalam, Sungai Garingging, Sungai Limau, IV Koto Aur Malintang, Ulakan Tapakih, Sintuak Toboh Gadang, Padang Sago,"},{"type":"note","text":"Batang Gasan, V Koto Timur, 2 x 11 Kayu Tanam, Patamuan, Enam Lingkung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":26,"raw_title":"915.98135104 Perjalanan Wisata di Padang Pariaman"}]'::jsonb,
            26,
            'Begitu juga tempat wisata/pariwisata Lubuk Alung, Batang Anai, Nan Sabaris, 2 x 11 Enam Lingkuang, VII Koto Sungai Sarik, V Koto
Kampung Dalam, Sungai Garingging, Sungai Limau, IV Koto Aur Malintang, Ulakan Tapakih, Sintuak Toboh Gadang, Padang Sago,
Batang Gasan, V Koto Timur, 2 x 11 Kayu Tanam, Patamuan, Enam Lingkung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98135204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98135204',
            'Perjalanan Wisata di Kepulauan Mentawai',
            NULL,
            '915.98135204 Perjalanan Wisata di Kepulauan Mentawai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pagai Utara, Sipora Selatan, Siberut Selatan, Siberut Utara, Siberut Barat, Siberut Barat Daya,"},{"type":"note","text":"Siberut Tengah, Sipora Utara, Sikakap, Pagai Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":26,"raw_title":"915.98135204 Perjalanan Wisata di Kepulauan Mentawai"}]'::jsonb,
            26,
            'Begitu juga tempat wisata/pariwisata Pagai Utara, Sipora Selatan, Siberut Selatan, Siberut Utara, Siberut Barat, Siberut Barat Daya,
Siberut Tengah, Sipora Utara, Sikakap, Pagai Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98135304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98135304',
            'Perjalanan Wisata di Pariaman',
            NULL,
            '915.98135304 Perjalanan Wisata di Pariaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981353' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pariaman Tengah, Pariaman Utara, Pariaman Selatan, Pariaman Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":26,"raw_title":"915.98135304 Perjalanan Wisata di Pariaman"}]'::jsonb,
            26,
            'Begitu juga tempat wisata/pariwisata Pariaman Tengah, Pariaman Utara, Pariaman Selatan, Pariaman Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98136104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98136104',
            'Perjalanan Wisata di Pasaman',
            NULL,
            '915.98136104 Perjalanan Wisata di Pasaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sungai Beremas, Lembah Melintang, Pasaman, Bonjol, Lubuk Sikaping, Talamau, Panti, Mapat"},{"type":"note","text":"Tunggul, Kinali, Gunung Tuleh, Ranah Batahan, Duo Koto, Tigo Nagari, Rao, Mapat Tunggul Selatan, Simpang Alahan Mati,"},{"type":"note","text":"PadangGelugur, Rao Utara, Rao Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":27,"raw_title":"915.98136104 Perjalanan Wisata di Pasaman"}]'::jsonb,
            27,
            'Begitu juga tempat wisata/pariwisata Sungai Beremas, Lembah Melintang, Pasaman, Bonjol, Lubuk Sikaping, Talamau, Panti, Mapat
Tunggul, Kinali, Gunung Tuleh, Ranah Batahan, Duo Koto, Tigo Nagari, Rao, Mapat Tunggul Selatan, Simpang Alahan Mati,
PadangGelugur, Rao Utara, Rao Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98136204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98136204',
            'Perjalanan Wisata di Pasaman Barat',
            NULL,
            '915.98136204 Perjalanan Wisata di Pasaman Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sungaiberemas, Lembah Melintang, Pasaman, Talamau, Kinali, Gunungtuleh, Ranah Batahan,"},{"type":"note","text":"Koto Balingka, Sungaiaur, Luhak Nan Duo, Sasak Ranah Pesisir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":27,"raw_title":"915.98136204 Perjalanan Wisata di Pasaman Barat"}]'::jsonb,
            27,
            'Begitu juga tempat wisata/pariwisata Sungaiberemas, Lembah Melintang, Pasaman, Talamau, Kinali, Gunungtuleh, Ranah Batahan,
Koto Balingka, Sungaiaur, Luhak Nan Duo, Sasak Ranah Pesisir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98138104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98138104',
            'Perjalanan Wisata di Bukittinggi',
            NULL,
            '915.98138104 Perjalanan Wisata di Bukittinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Guguak Panjang, Mandiangin K. Selayan, Aur Birugo Tigo Baleh"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":27,"raw_title":"915.98138104 Perjalanan Wisata di Bukittinggi"}]'::jsonb,
            27,
            'Begitu juga tempat wisata/pariwisata Guguak Panjang, Mandiangin K. Selayan, Aur Birugo Tigo Baleh'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98138204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98138204',
            'Perjalanan Wisata di Agam',
            NULL,
            '915.98138204 Perjalanan Wisata di Agam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tanjung Mutiara, Lubuk Basung, Tanjung Raya, Matur, IV Koto, Banuhampu, IV Angkat Candung,"},{"type":"note","text":"Baso, Tilatang Kamang, Palupuh, Pelembayan, Sungai Pua, Ampek Nagari, Candung, Kamang Magek. Malalak"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":27,"raw_title":"915.98138204 Perjalanan Wisata di Agam"}]'::jsonb,
            27,
            'Begitu juga tempat wisata/pariwisata Tanjung Mutiara, Lubuk Basung, Tanjung Raya, Matur, IV Koto, Banuhampu, IV Angkat Candung,
Baso, Tilatang Kamang, Palupuh, Pelembayan, Sungai Pua, Ampek Nagari, Candung, Kamang Magek. Malalak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98139104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98139104',
            'Perjalanan Wisata di Payakumbuh',
            NULL,
            '915.98139104 Perjalanan Wisata di Payakumbuh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Payakumbuh Barat, Payakumbuh Utara, Payakumbuh Timur, Lamposi Tigo Nagori, Payakumbuh"},{"type":"note","text":"Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":28,"raw_title":"915.98139104 Perjalanan Wisata di Payakumbuh"}]'::jsonb,
            28,
            'Begitu juga tempat wisata/pariwisata Payakumbuh Barat, Payakumbuh Utara, Payakumbuh Timur, Lamposi Tigo Nagori, Payakumbuh
Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98139204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98139204',
            'Perjalanan Wisata di Lima Puluh Kota',
            NULL,
            '915.98139204 Perjalanan Wisata di Lima Puluh Kota',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981392' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Suliki, Guguak, Payakumbuh, Luak, Harau, Pangkalan Koto Baru, Kapur IX, Gunuang Omeh,"},{"type":"note","text":"Lareh Sago Halaban, Situjuah Limo Nagari, Mungka, Bukik Barisan, Akabiluru"},{"type":"note","text":"Geografi Riau dan Kepulauan Riau"},{"type":"note","text":"Geografi Riau"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":28,"raw_title":"915.98139204 Perjalanan Wisata di Lima Puluh Kota"}]'::jsonb,
            28,
            'Begitu juga tempat wisata/pariwisata Suliki, Guguak, Payakumbuh, Luak, Harau, Pangkalan Koto Baru, Kapur IX, Gunuang Omeh,
Lareh Sago Halaban, Situjuah Limo Nagari, Mungka, Bukik Barisan, Akabiluru
Geografi Riau dan Kepulauan Riau
Geografi Riau'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98141104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98141104',
            'Perjalanan Wisata di Pekanbaru dan Kampar',
            NULL,
            '915.98141104 Perjalanan Wisata di Pekanbaru dan Kampar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981411' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":31,"raw_title":"915.98141104 Perjalanan Wisata di Pekanbaru dan Kampar"}]'::jsonb,
            31,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98141204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98141204',
            'Perjalanan Wisata di Pelalawan dan Siak',
            NULL,
            '915.98141204 Perjalanan Wisata di Pelalawan dan Siak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981412' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":31,"raw_title":"915.98141204 Perjalanan Wisata di Pelalawan dan Siak"}]'::jsonb,
            31,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98141304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98141304',
            'Perjalanan Wisata di Bengkalis dan Kepulauan Meranti',
            NULL,
            '915.98141304 Perjalanan Wisata di Bengkalis dan Kepulauan Meranti',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981413' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":32,"raw_title":"915.98141304 Perjalanan Wisata di Bengkalis dan Kepulauan Meranti"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98141404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98141404',
            'Perjalanan Wisata di Dumai',
            NULL,
            '915.98141404 Perjalanan Wisata di Dumai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981414' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Dumai Barat, Dumai Timur, Bukit Kapur, Sungai Sembilan, Medang Kampai, Dumai Kota, Dumai"},{"type":"note","text":"Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":32,"raw_title":"915.98141404 Perjalanan Wisata di Dumai"}]'::jsonb,
            32,
            'Begitu juga tempat wisata/pariwisata Dumai Barat, Dumai Timur, Bukit Kapur, Sungai Sembilan, Medang Kampai, Dumai Kota, Dumai
Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98141504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98141504',
            'Perjalanan Wisata di Indragiri Hulu dan Indragiri Hilir',
            NULL,
            '915.98141504 Perjalanan Wisata di Indragiri Hulu dan Indragiri Hilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981415' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":32,"raw_title":"915.98141504 Perjalanan Wisata di Indragiri Hulu dan Indragiri Hilir"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98141604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98141604',
            'Perjalanan Wisata di Rokan Hilir dan Rokan Hulu',
            NULL,
            '915.98141604 Perjalanan Wisata di Rokan Hilir dan Rokan Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981416' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":32,"raw_title":"915.98141604 Perjalanan Wisata di Rokan Hilir dan Rokan Hulu"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98141704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98141704',
            'Perjalanan Wisata di Kuantan Singingi',
            NULL,
            '915.98141704 Perjalanan Wisata di Kuantan Singingi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981417' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kuantan Mudik, Kuantan Tengah, Singingi, Kuantan Hilir, Cerenti, Benai, Gunungtoar, Singingi"},{"type":"note","text":"Hilir, Pangean, Logas Tanah Darat, Inuman, Hulu Kuantan, Kuantan Hilir Seberang, Sentajo Raya, Pucuk Rantau"},{"type":"note","text":"Geografi Kepulauan Riau"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":33,"raw_title":"915.98141704 Perjalanan Wisata di Kuantan Singingi"}]'::jsonb,
            33,
            'Begitu juga tempat wisata/pariwisata Kuantan Mudik, Kuantan Tengah, Singingi, Kuantan Hilir, Cerenti, Benai, Gunungtoar, Singingi
Hilir, Pangean, Logas Tanah Darat, Inuman, Hulu Kuantan, Kuantan Hilir Seberang, Sentajo Raya, Pucuk Rantau
Geografi Kepulauan Riau'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98143104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98143104',
            'Perjalanan Wisata di Bintan',
            NULL,
            '915.98143104 Perjalanan Wisata di Bintan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981431' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Singkep, Lingga, Senayang, Gunung Kijang, Singkep Barat, Bintan Timur, Bintan Utara, Teluk"},{"type":"note","text":"Bintan, Tambelan, Telok Sebong, Lingga Utara, Toapaya, Mantang, Bintan Pesisir, Seri Kuala Lobam"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":34,"raw_title":"915.98143104 Perjalanan Wisata di Bintan"}]'::jsonb,
            34,
            'Begitu juga tempat wisata/pariwisata Singkep, Lingga, Senayang, Gunung Kijang, Singkep Barat, Bintan Timur, Bintan Utara, Teluk
Bintan, Tambelan, Telok Sebong, Lingga Utara, Toapaya, Mantang, Bintan Pesisir, Seri Kuala Lobam'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98143204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98143204',
            'Perjalanan Wisata di Karimun',
            NULL,
            '915.98143204 Perjalanan Wisata di Karimun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981432' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Moro, Kundur, Karimun, Meral, Tebing, Buru, Kundur Utara, Kundur Barat, Durai, Meral Barat,"},{"type":"note","text":"Ungar, Belat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":34,"raw_title":"915.98143204 Perjalanan Wisata di Karimun"}]'::jsonb,
            34,
            'Begitu juga tempat wisata/pariwisata Moro, Kundur, Karimun, Meral, Tebing, Buru, Kundur Utara, Kundur Barat, Durai, Meral Barat,
Ungar, Belat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98143304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98143304',
            'Perjalanan Wisata di Natuna',
            NULL,
            '915.98143304 Perjalanan Wisata di Natuna',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Jemaja, Palmatak, Siantan, Midai, Bunguran Barat, Serasan, Bunguran Timur, Bunguran Utara,"},{"type":"note","text":"Subi, Pulau Laut, Pulau Tiga, Jemaja Timur, Siantan Selatan, Siantan Timur, Bunguran Timur Laut, Bunguran Tengah, Siantan Tengah,"},{"type":"note","text":"Bunguran Selatan, Serasan Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":35,"raw_title":"915.98143304 Perjalanan Wisata di Natuna"}]'::jsonb,
            35,
            'Begitu juga tempat wisata/pariwisata Jemaja, Palmatak, Siantan, Midai, Bunguran Barat, Serasan, Bunguran Timur, Bunguran Utara,
Subi, Pulau Laut, Pulau Tiga, Jemaja Timur, Siantan Selatan, Siantan Timur, Bunguran Timur Laut, Bunguran Tengah, Siantan Tengah,
Bunguran Selatan, Serasan Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98143404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98143404',
            'Perjalanan Wisata di Lingga',
            NULL,
            '915.98143404 Perjalanan Wisata di Lingga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981434' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Singkep, Lingga, Senayang, Singkep Barat, Lingga Utara, Singkep Pesisir, Lingga Timur, Selayar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":35,"raw_title":"915.98143404 Perjalanan Wisata di Lingga"}]'::jsonb,
            35,
            'Begitu juga tempat wisata/pariwisata Singkep, Lingga, Senayang, Singkep Barat, Lingga Utara, Singkep Pesisir, Lingga Timur, Selayar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98143504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98143504',
            'Perjalanan Wisata di Kepulauan Anambas',
            NULL,
            '915.98143504 Perjalanan Wisata di Kepulauan Anambas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981435' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Siantan, Palmatak, Siantan Timur, Siantan Selatan, Jemaja Timur, Jemaja, Siantan Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":35,"raw_title":"915.98143504 Perjalanan Wisata di Kepulauan Anambas"}]'::jsonb,
            35,
            'Begitu juga tempat wisata/pariwisata Siantan, Palmatak, Siantan Timur, Siantan Selatan, Jemaja Timur, Jemaja, Siantan Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98143604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98143604',
            'Perjalanan Wisata di Batam',
            NULL,
            '915.98143604 Perjalanan Wisata di Batam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981436' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Belakang Padang, Batu Ampar, Sekupang, Nongsa, Bulang, Lubuk Baja, Sei Beduk, Galang,"},{"type":"note","text":"Bengkong, Batam Kota, Sagulung, Batu Aji"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":35,"raw_title":"915.98143604 Perjalanan Wisata di Batam"}]'::jsonb,
            35,
            'Begitu juga tempat wisata/pariwisata Belakang Padang, Batu Ampar, Sekupang, Nongsa, Bulang, Lubuk Baja, Sei Beduk, Galang,
Bengkong, Batam Kota, Sagulung, Batu Aji'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98143704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98143704',
            'Perjalanan Wisata di Tanjungpinang',
            NULL,
            '915.98143704 Perjalanan Wisata di Tanjungpinang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981437' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tanjungpinang Barat, Tanjungpinang Timur, Tanjungpinang Kota, Bukit Bestari"},{"type":"note","text":"Geografi Jambi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":35,"raw_title":"915.98143704 Perjalanan Wisata di Tanjungpinang"}]'::jsonb,
            35,
            'Begitu juga tempat wisata/pariwisata Tanjungpinang Barat, Tanjungpinang Timur, Tanjungpinang Kota, Bukit Bestari
Geografi Jambi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98151104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98151104',
            'Perjalanan Wisata di Kerinci',
            NULL,
            '915.98151104 Perjalanan Wisata di Kerinci',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981511' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Gunung Raya, Danau Kerinci, Sitinjau Laut, Air Hangat, Gunung Kerinci, Batang Merangin, Keliling"},{"type":"note","text":"Danau, Kayu Aro, Air Hangat Timur, Gunung Tujuh, Siulak, Depati Tujuh, Siulak Mukai, Kayu Aro Barat, Bukitkerman, Air Hangat Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":37,"raw_title":"915.98151104 Perjalanan Wisata di Kerinci"}]'::jsonb,
            37,
            'Begitu juga tempat wisata/pariwisata Gunung Raya, Danau Kerinci, Sitinjau Laut, Air Hangat, Gunung Kerinci, Batang Merangin, Keliling
Danau, Kayu Aro, Air Hangat Timur, Gunung Tujuh, Siulak, Depati Tujuh, Siulak Mukai, Kayu Aro Barat, Bukitkerman, Air Hangat Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98151204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98151204',
            'Perjalanan Wisata di Sungai Penuh',
            NULL,
            '915.98151204 Perjalanan Wisata di Sungai Penuh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981512' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sungaipenuh, Pesisir Bukit, Hamparan Rawang, Tanah Kampung, Kumun Debai, Pondok Tinggi,"},{"type":"note","text":"Koto Baru, Sungaibungkal"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":38,"raw_title":"915.98151204 Perjalanan Wisata di Sungai Penuh"}]'::jsonb,
            38,
            'Begitu juga tempat wisata/pariwisata Sungaipenuh, Pesisir Bukit, Hamparan Rawang, Tanah Kampung, Kumun Debai, Pondok Tinggi,
Koto Baru, Sungaibungkal'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98151304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98151304',
            'Perjalanan Wisata di Merangin',
            NULL,
            '915.98151304 Perjalanan Wisata di Merangin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981513' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Jangkat, Bangko, Muara Siau, Sungai Manau, Tabir, Pamenang, Tabir Ulu, Tabir Selatan, Lembah"},{"type":"note","text":"Masurai, Bangko Barat, Nalo Tatan, Batang Masumai, Pamenang Barat, Tabir Ilir, Tabir Timur, Renah Pembarap, Pangkalan Jambu,"},{"type":"note","text":"Sungai Tenang, Renah Pamenang, Pamenang Selatan, Margo Tabir, Tabir Lintas, Tabir Barat, Tiang Pumpung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":38,"raw_title":"915.98151304 Perjalanan Wisata di Merangin"}]'::jsonb,
            38,
            'Begitu juga tempat wisata/pariwisata Jangkat, Bangko, Muara Siau, Sungai Manau, Tabir, Pamenang, Tabir Ulu, Tabir Selatan, Lembah
Masurai, Bangko Barat, Nalo Tatan, Batang Masumai, Pamenang Barat, Tabir Ilir, Tabir Timur, Renah Pembarap, Pangkalan Jambu,
Sungai Tenang, Renah Pamenang, Pamenang Selatan, Margo Tabir, Tabir Lintas, Tabir Barat, Tiang Pumpung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98152104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98152104',
            'Perjalanan Wisata di Sarolangun',
            NULL,
            '915.98152104 Perjalanan Wisata di Sarolangun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981521' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Batang Asai, Limun, Sarolangun, Pauh, Pelawan, Mandiangin, Air Hitam, Bathin VIII, Singkut,"},{"type":"note","text":"Cermin Nan Gedang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":38,"raw_title":"915.98152104 Perjalanan Wisata di Sarolangun"}]'::jsonb,
            38,
            'Begitu juga tempat wisata/pariwisata Batang Asai, Limun, Sarolangun, Pauh, Pelawan, Mandiangin, Air Hitam, Bathin VIII, Singkut,
Cermin Nan Gedang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98152204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98152204',
            'Perjalanan Wisata di Batanghari',
            NULL,
            '915.98152204 Perjalanan Wisata di Batanghari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mersam, Muara Tembesi, Muara Bulian, Batin XXIV, Pemayung, Maro Sebo Ulu, Bajubang, Maro"},{"type":"note","text":"Sebo Ilir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":38,"raw_title":"915.98152204 Perjalanan Wisata di Batanghari"}]'::jsonb,
            38,
            'Begitu juga tempat wisata/pariwisata Mersam, Muara Tembesi, Muara Bulian, Batin XXIV, Pemayung, Maro Sebo Ulu, Bajubang, Maro
Sebo Ilir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98153104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98153104',
            'Perjalanan Wisata di Bungo',
            NULL,
            '915.98153104 Perjalanan Wisata di Bungo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981531' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tanah Tumbuh, Rantau Pandan, Pasar Muaro Bungo, Jujuhan, Tanah Sepenggal, Pelepat, Limbur"},{"type":"note","text":"Lubuk Mengkuang, Muko-muko Bathin VII, Pelepat Ilir, Batin II Babeko, Bathin III, Bungo Dani, Rimbo Tengah, Bathin III Ulu, Bathin II"},{"type":"note","text":"Pelayang, Jujuhan Ilir, Tanah Sepenggal Lintas"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":38,"raw_title":"915.98153104 Perjalanan Wisata di Bungo"}]'::jsonb,
            38,
            'Begitu juga tempat wisata/pariwisata Tanah Tumbuh, Rantau Pandan, Pasar Muaro Bungo, Jujuhan, Tanah Sepenggal, Pelepat, Limbur
Lubuk Mengkuang, Muko-muko Bathin VII, Pelepat Ilir, Batin II Babeko, Bathin III, Bungo Dani, Rimbo Tengah, Bathin III Ulu, Bathin II
Pelayang, Jujuhan Ilir, Tanah Sepenggal Lintas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98153204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98153204',
            'Perjalanan Wisata di Tebo',
            NULL,
            '915.98153204 Perjalanan Wisata di Tebo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981532' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tebo Tengah, Tebo Ilir, Tebo Ulu, Rimbo Bujang, Sumay, VII Koto, Rimbo Ulu, Rimbo Ilir, Tengah"},{"type":"note","text":"Ilir, Serai Serumpun. VII Koto Ilir, Muara Tabir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":39,"raw_title":"915.98153204 Perjalanan Wisata di Tebo"}]'::jsonb,
            39,
            'Begitu juga tempat wisata/pariwisata Tebo Tengah, Tebo Ilir, Tebo Ulu, Rimbo Bujang, Sumay, VII Koto, Rimbo Ulu, Rimbo Ilir, Tengah
Ilir, Serai Serumpun. VII Koto Ilir, Muara Tabir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98154104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98154104',
            'Perjalanan Wisata di Kota Jambi',
            NULL,
            '915.98154104 Perjalanan Wisata di Kota Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981541' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Telanaipura, Jambi Selatan, Jambi Timur, Pasar Jambi, Pelayangan, Danau Teluk, Kota Baru,"},{"type":"note","text":"Jelutung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":39,"raw_title":"915.98154104 Perjalanan Wisata di Kota Jambi"}]'::jsonb,
            39,
            'Begitu juga tempat wisata/pariwisata Telanaipura, Jambi Selatan, Jambi Timur, Pasar Jambi, Pelayangan, Danau Teluk, Kota Baru,
Jelutung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98154204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98154204',
            'Perjalanan Wisata di Muaro Jambi',
            NULL,
            '915.98154204 Perjalanan Wisata di Muaro Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Jambi Luar Kota, Sekernan, Kumpeh, Maro Sebo, Mestong, Kumpeh Ulu, Sungai Bahar, Sungai"},{"type":"note","text":"Gelam, Bahar Utara, Bahar Selatan, Taman Rajo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":39,"raw_title":"915.98154204 Perjalanan Wisata di Muaro Jambi"}]'::jsonb,
            39,
            'Begitu juga tempat wisata/pariwisata Jambi Luar Kota, Sekernan, Kumpeh, Maro Sebo, Mestong, Kumpeh Ulu, Sungai Bahar, Sungai
Gelam, Bahar Utara, Bahar Selatan, Taman Rajo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98155104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98155104',
            'Perjalanan Wisata di Tanjung Jabung Barat',
            NULL,
            '915.98155104 Perjalanan Wisata di Tanjung Jabung Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981551' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tungkal Ulu, Tungkal Ilir, Pengabuan, Betara, Merlung, Tebing Tinggi, Batang Asam, Renah"},{"type":"note","text":"Mendaluh, Muara Papalik, Seberang Kota, Bram Itam, Kuala Betara, Senyerang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":39,"raw_title":"915.98155104 Perjalanan Wisata di Tanjung Jabung Barat"}]'::jsonb,
            39,
            'Begitu juga tempat wisata/pariwisata Tungkal Ulu, Tungkal Ilir, Pengabuan, Betara, Merlung, Tebing Tinggi, Batang Asam, Renah
Mendaluh, Muara Papalik, Seberang Kota, Bram Itam, Kuala Betara, Senyerang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98155204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98155204',
            'Perjalanan Wisata di Tanjung Jabung Timur',
            NULL,
            '915.98155204 Perjalanan Wisata di Tanjung Jabung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981552' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Muara Sabak Timur, Nipah Panjang, Mendahara, Rantau Rasau, Sadu, Dendang, Muara Sabak"},{"type":"note","text":"Barat, Kuala Jambi, Mendahara Ulu, Geragai, Berbak"},{"type":"note","text":"Geografi Sumatera Selatan dan Bangka Belitung"},{"type":"note","text":"Geografi Sumatera Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":39,"raw_title":"915.98155204 Perjalanan Wisata di Tanjung Jabung Timur"}]'::jsonb,
            39,
            'Begitu juga tempat wisata/pariwisata Muara Sabak Timur, Nipah Panjang, Mendahara, Rantau Rasau, Sadu, Dendang, Muara Sabak
Barat, Kuala Jambi, Mendahara Ulu, Geragai, Berbak
Geografi Sumatera Selatan dan Bangka Belitung
Geografi Sumatera Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98161104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98161104',
            'Perjalanan Wisata di Ogan Komering Ulu dan sekitarnya',
            NULL,
            '915.98161104 Perjalanan Wisata di Ogan Komering Ulu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Ogan Komering Ulu Timur dan Ogan Komering Ulu Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":43,"raw_title":"915.98161104 Perjalanan Wisata di Ogan Komering Ulu dan sekitarnya"}]'::jsonb,
            43,
            'Begitu juga tempat wisata/pariwisata Ogan Komering Ulu Timur dan Ogan Komering Ulu Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98161204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98161204',
            'Perjalanan Wisata di Pagar Alam dan sekitarnya',
            NULL,
            '915.98161204 Perjalanan Wisata di Pagar Alam dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981612' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lahat dan Empat Lawang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":44,"raw_title":"915.98161204 Perjalanan Wisata di Pagar Alam dan sekitarnya"}]'::jsonb,
            44,
            'Begitu juga tempat wisata/pariwisata Lahat dan Empat Lawang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98161304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98161304',
            'Perjalanan Wisata di Lubuk Linggau dan sekitarnya.',
            NULL,
            '915.98161304 Perjalanan Wisata di Lubuk Linggau dan sekitarnya.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Musi Rawas dan Musi Rawas Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":44,"raw_title":"915.98161304 Perjalanan Wisata di Lubuk Linggau dan sekitarnya."}]'::jsonb,
            44,
            'Begitu juga tempat wisata/pariwisata Musi Rawas dan Musi Rawas Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98161404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98161404',
            'Perjalanan Wisata di Prabumulih dan sekitarnya',
            NULL,
            '915.98161404 Perjalanan Wisata di Prabumulih dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Muara Enim, Penukal Abab Lematang Ilir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":45,"raw_title":"915.98161404 Perjalanan Wisata di Prabumulih dan sekitarnya"}]'::jsonb,
            45,
            'Begitu juga tempat wisata/pariwisata Muara Enim, Penukal Abab Lematang Ilir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98161504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98161504',
            'Perjalanan Wisata di Musi Banyuasin',
            NULL,
            '915.98161504 Perjalanan Wisata di Musi Banyuasin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981615' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sekayu, Lais, Sungai Keruh, Batang Hari Leko, Sanga Desa, Babat Toman, Sungai Lilin, Keluang,"},{"type":"note","text":"Bayung Lencir, Plakat Tinggi, Lalan, Tungkal Jaya, Lawang Wetan, Babat Supat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":45,"raw_title":"915.98161504 Perjalanan Wisata di Musi Banyuasin"}]'::jsonb,
            45,
            'Begitu juga tempat wisata/pariwisata Sekayu, Lais, Sungai Keruh, Batang Hari Leko, Sanga Desa, Babat Toman, Sungai Lilin, Keluang,
Bayung Lencir, Plakat Tinggi, Lalan, Tungkal Jaya, Lawang Wetan, Babat Supat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98161604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98161604',
            'Perjalanan Wisata di Ogan Ilir dan Palembang',
            NULL,
            '915.98161604 Perjalanan Wisata di Ogan Ilir dan Palembang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981616' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":46,"raw_title":"915.98161604 Perjalanan Wisata di Ogan Ilir dan Palembang"}]'::jsonb,
            46,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98161704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98161704',
            'Perjalanan Wisata di Banyuasin',
            NULL,
            '915.98161704 Perjalanan Wisata di Banyuasin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981617' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Banyuasin I, Banyuasin II, Banyuasin III, Pulau Rimau, Betung, Rambutan, Muara Padang, Muara"},{"type":"note","text":"Telang, Makarti Jaya, Talang Kelapa, Rantau Bayur, Tanjung Lago, Muara Sugihan, Air Salek, Tungkal Ilir, Suak Tapeh, Sembawa,"},{"type":"note","text":"Sumber Marga Telang, Air Kumbang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":46,"raw_title":"915.98161704 Perjalanan Wisata di Banyuasin"}]'::jsonb,
            46,
            'Begitu juga tempat wisata/pariwisata Banyuasin I, Banyuasin II, Banyuasin III, Pulau Rimau, Betung, Rambutan, Muara Padang, Muara
Telang, Makarti Jaya, Talang Kelapa, Rantau Bayur, Tanjung Lago, Muara Sugihan, Air Salek, Tungkal Ilir, Suak Tapeh, Sembawa,
Sumber Marga Telang, Air Kumbang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98161804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98161804',
            'Perjalanan Wisata di Ogan Komering Ilir',
            NULL,
            '915.98161804 Perjalanan Wisata di Ogan Komering Ilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981618' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tanjung Lubuk, Pedamaran, Mesuji, Kayu Agung, Sirah Pulau Padang, Tulung Selapan,"},{"type":"note","text":"Pampangan, Lempuing, Air Sugihan, Sungai Menang, Jejawi, Cengal, Pangkalan Lampam, Mesuji Makmur, Mesuji Raya, Lempuing"},{"type":"note","text":"Jaya, Teluk Gelam, Pedamaran Timur"},{"type":"note","text":"Geografi Kepulauan Bangka Belitung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":46,"raw_title":"915.98161804 Perjalanan Wisata di Ogan Komering Ilir"}]'::jsonb,
            46,
            'Begitu juga tempat wisata/pariwisata Tanjung Lubuk, Pedamaran, Mesuji, Kayu Agung, Sirah Pulau Padang, Tulung Selapan,
Pampangan, Lempuing, Air Sugihan, Sungai Menang, Jejawi, Cengal, Pangkalan Lampam, Mesuji Makmur, Mesuji Raya, Lempuing
Jaya, Teluk Gelam, Pedamaran Timur
Geografi Kepulauan Bangka Belitung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98163104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98163104',
            'Perjalanan Wisata di Pangkal Pinang dan sekitarnya',
            NULL,
            '915.98163104 Perjalanan Wisata di Pangkal Pinang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bangka, Bangka Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":48,"raw_title":"915.98163104 Perjalanan Wisata di Pangkal Pinang dan sekitarnya"}]'::jsonb,
            48,
            'Begitu juga tempat wisata/pariwisata Bangka, Bangka Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98163204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98163204',
            'Perjalanan Wisata di Bangka Selatan dan Bangka Tengah',
            NULL,
            '915.98163204 Perjalanan Wisata di Bangka Selatan dan Bangka Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":48,"raw_title":"915.98163204 Perjalanan Wisata di Bangka Selatan dan Bangka Tengah"}]'::jsonb,
            48,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98163304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98163304',
            'Perjalanan Wisata di Belitung dan Belitung Timur',
            NULL,
            '915.98163304 Perjalanan Wisata di Belitung dan Belitung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":48,"raw_title":"915.98163304 Perjalanan Wisata di Belitung dan Belitung Timur"}]'::jsonb,
            48,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98171104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98171104',
            'Perjalanan Wisata di Bengkulu Utara',
            NULL,
            '915.98171104 Perjalanan Wisata di Bengkulu Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981711' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Enggano, Kerkap, Arga Makmur, Giri Mulya, Padang Jaya, Lais, Batik Nau, Ketahun, Napal Putih,"},{"type":"note","text":"Putri Hijau, Air Besi, Air Napal, Hulu Palik, Air Padang, Arma Jaya, Tanjungagung Palik, Ulok Kupai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":51,"raw_title":"915.98171104 Perjalanan Wisata di Bengkulu Utara"}]'::jsonb,
            51,
            'Begitu juga tempat wisata/pariwisata Enggano, Kerkap, Arga Makmur, Giri Mulya, Padang Jaya, Lais, Batik Nau, Ketahun, Napal Putih,
Putri Hijau, Air Besi, Air Napal, Hulu Palik, Air Padang, Arma Jaya, Tanjungagung Palik, Ulok Kupai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98171204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98171204',
            'Perjalanan Wisata di Bengkulu Tengah',
            NULL,
            '915.98171204 Perjalanan Wisata di Bengkulu Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981712' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Karang Tinggi, Pondok Kubang, Merigi Sakti, Merigi Kelindang, Taba Pananjung, Pagar Jati,"},{"type":"note","text":"Pematang Tiga, Pondok Kelapa, Talang Empat, Bang Haji"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":51,"raw_title":"915.98171204 Perjalanan Wisata di Bengkulu Tengah"}]'::jsonb,
            51,
            'Begitu juga tempat wisata/pariwisata Karang Tinggi, Pondok Kubang, Merigi Sakti, Merigi Kelindang, Taba Pananjung, Pagar Jati,
Pematang Tiga, Pondok Kelapa, Talang Empat, Bang Haji'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98171304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98171304',
            'Perjalanan Wisata di Mukomuko',
            NULL,
            '915.98171304 Perjalanan Wisata di Mukomuko',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981713' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lubuk Pinang, Kota Mukomuko, Teras Terunjam, Pondok Suguh, Ipuh, Malin Deman, Air Rami,"},{"type":"note","text":"Teramang Jaya, Selagan Raya, Penarik, XIV Koto, V Koto, Air Majunto, Air Dikit, Sungai Rumbai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":51,"raw_title":"915.98171304 Perjalanan Wisata di Mukomuko"}]'::jsonb,
            51,
            'Begitu juga tempat wisata/pariwisata Lubuk Pinang, Kota Mukomuko, Teras Terunjam, Pondok Suguh, Ipuh, Malin Deman, Air Rami,
Teramang Jaya, Selagan Raya, Penarik, XIV Koto, V Koto, Air Majunto, Air Dikit, Sungai Rumbai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98172104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98172104',
            'Perjalanan Wisata di Kaur',
            NULL,
            '915.98172104 Perjalanan Wisata di Kaur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981721' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kinal, Tanjung Kemuning, Kaur Utara, Kaur Tengah, Kaur Selatan, Maje, Nasal, Semidang Gumay,"},{"type":"note","text":"Kelam Tengah, Luas, Muara Sahung, Tetap, Lungkang Kule, Padang Guci Hilir, Padang Guci Hulu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":51,"raw_title":"915.98172104 Perjalanan Wisata di Kaur"}]'::jsonb,
            51,
            'Begitu juga tempat wisata/pariwisata Kinal, Tanjung Kemuning, Kaur Utara, Kaur Tengah, Kaur Selatan, Maje, Nasal, Semidang Gumay,
Kelam Tengah, Luas, Muara Sahung, Tetap, Lungkang Kule, Padang Guci Hilir, Padang Guci Hulu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98172204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98172204',
            'Perjalanan Wisata di Bengkulu Selatan',
            NULL,
            '915.98172204 Perjalanan Wisata di Bengkulu Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981722' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kedurang, Seginim, Pino, Manna, Kota Manna, Pino Raya, Kedurang Ilir, Air Nipis, Ulu Manna,"},{"type":"note","text":"Bunga Mas, Pasar Manna"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":51,"raw_title":"915.98172204 Perjalanan Wisata di Bengkulu Selatan"}]'::jsonb,
            51,
            'Begitu juga tempat wisata/pariwisata Kedurang, Seginim, Pino, Manna, Kota Manna, Pino Raya, Kedurang Ilir, Air Nipis, Ulu Manna,
Bunga Mas, Pasar Manna'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98172304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98172304',
            'Perjalanan Wisata di Seluma',
            NULL,
            '915.98172304 Perjalanan Wisata di Seluma',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981723' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sukaraja, Seluma, Talo, Semidang Alas, Semidang Alas Maras, Air Periukan, Lubuk Sandi, Seluma"},{"type":"note","text":"Barat, Seluma Timur, Seluma Utara, Seluma Selatan, Talo Kecil, Ulu Talo, Ilir Talo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":52,"raw_title":"915.98172304 Perjalanan Wisata di Seluma"}]'::jsonb,
            52,
            'Begitu juga tempat wisata/pariwisata Sukaraja, Seluma, Talo, Semidang Alas, Semidang Alas Maras, Air Periukan, Lubuk Sandi, Seluma
Barat, Seluma Timur, Seluma Utara, Seluma Selatan, Talo Kecil, Ulu Talo, Ilir Talo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98173104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98173104',
            'Perjalanan Wisata di Kota Bengkulu',
            NULL,
            '915.98173104 Perjalanan Wisata di Kota Bengkulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981731' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Selebar, Gading Cempaka, Teluk Segara, Muara Bangka Hulu, Kampung Melayu, Ratu Agung,"},{"type":"note","text":"Ratu Samban, Sungai Serut, Singaran Pati"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":52,"raw_title":"915.98173104 Perjalanan Wisata di Kota Bengkulu"}]'::jsonb,
            52,
            'Begitu juga tempat wisata/pariwisata Selebar, Gading Cempaka, Teluk Segara, Muara Bangka Hulu, Kampung Melayu, Ratu Agung,
Ratu Samban, Sungai Serut, Singaran Pati'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98173204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98173204',
            'Perjalanan Wisata di Kepahiang',
            NULL,
            '915.98173204 Perjalanan Wisata di Kepahiang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981732' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bermani Ilir, Ujan Mas, Tebat Karai, Kepahiang, Merigi, Kebawetan, Seberang Musi, Muara"},{"type":"note","text":"Kemumu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":52,"raw_title":"915.98173204 Perjalanan Wisata di Kepahiang"}]'::jsonb,
            52,
            'Begitu juga tempat wisata/pariwisata Bermani Ilir, Ujan Mas, Tebat Karai, Kepahiang, Merigi, Kebawetan, Seberang Musi, Muara
Kemumu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98173304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98173304',
            'Perjalanan Wisata di Rejang Lebong',
            NULL,
            '915.98173304 Perjalanan Wisata di Rejang Lebong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981733' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Padang, Padang Ulak Tanding, Sindang Kelingi, Curup, Bermani Ulu, Selupu Rejang, Curup Utara, Curup"},{"type":"note","text":"Timur, Curup Selatan, Curup Tengah, Binduriang, Sindang Beliti Ulu, Sindang Dataran, Sindang Beliti Ilir, Bermani Ulu Raya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":52,"raw_title":"915.98173304 Perjalanan Wisata di Rejang Lebong"}]'::jsonb,
            52,
            'Begitu juga geografi Kota Padang, Padang Ulak Tanding, Sindang Kelingi, Curup, Bermani Ulu, Selupu Rejang, Curup Utara, Curup
Timur, Curup Selatan, Curup Tengah, Binduriang, Sindang Beliti Ulu, Sindang Dataran, Sindang Beliti Ilir, Bermani Ulu Raya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98173404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98173404',
            'Perjalanan Wisata di Lebong',
            NULL,
            '915.98173404 Perjalanan Wisata di Lebong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981734' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lebong Utara, Lebong Atas, Lebong Tengah, Lebong Selatan, Rimbo Pengadang, Topos, Bingin"},{"type":"note","text":"Kuning, Lebong Sakti, Pelabai, Amen, Uram Jaya, Pinang Belapis"},{"type":"note","text":"Geografi Lampung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":52,"raw_title":"915.98173404 Perjalanan Wisata di Lebong"}]'::jsonb,
            52,
            'Begitu juga tempat wisata/pariwisata Lebong Utara, Lebong Atas, Lebong Tengah, Lebong Selatan, Rimbo Pengadang, Topos, Bingin
Kuning, Lebong Sakti, Pelabai, Amen, Uram Jaya, Pinang Belapis
Geografi Lampung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98181104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98181104',
            'Perjalanan Wisata di Lampung Barat',
            NULL,
            '915.98181104 Perjalanan Wisata di Lampung Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pesisir Selatan, Pesisir Tengah, Pesisir Utara, Balik Bukit, Sumber Jaya, Belalau, Way Tenong,"},{"type":"note","text":"Sekincau, Suoh, Batu Brak, Sukau, Karya Penggawa, Lemong, Bengkunat, Gedung Surian, Ngambur, Bangkunat Belimbing, Kebun"},{"type":"note","text":"Tebu, Air Hitam, Pagar Dewa, Batu Ketulis, Lumbok Seminung, Bandar Negeri Suoh, Way Krui, Krui Selatan, Pulaupisang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":55,"raw_title":"915.98181104 Perjalanan Wisata di Lampung Barat"}]'::jsonb,
            55,
            'Begitu juga tempat wisata/pariwisata Pesisir Selatan, Pesisir Tengah, Pesisir Utara, Balik Bukit, Sumber Jaya, Belalau, Way Tenong,
Sekincau, Suoh, Batu Brak, Sukau, Karya Penggawa, Lemong, Bengkunat, Gedung Surian, Ngambur, Bangkunat Belimbing, Kebun
Tebu, Air Hitam, Pagar Dewa, Batu Ketulis, Lumbok Seminung, Bandar Negeri Suoh, Way Krui, Krui Selatan, Pulaupisang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98181204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98181204',
            'Perjalanan Wisata di Tanggamus',
            NULL,
            '915.98181204 Perjalanan Wisata di Tanggamus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Agung, Talang Padang, Wonosobo, Pulau Panggung, Cukuh Balak, Gading Rejo, Pugung,"},{"type":"note","text":"Semaka, Sumber Rejo, Ulu Belu, Pematang Sawa, Klumbayan, Kota Agung Barat, Kota Agung Timur, Gisting, Gunung Alip, Limau,"},{"type":"note","text":"Bandar Negeri Semuong, Air Naningan, Bulok, Klumbayan Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":56,"raw_title":"915.98181204 Perjalanan Wisata di Tanggamus"}]'::jsonb,
            56,
            'Begitu juga tempat wisata/pariwisata Kota Agung, Talang Padang, Wonosobo, Pulau Panggung, Cukuh Balak, Gading Rejo, Pugung,
Semaka, Sumber Rejo, Ulu Belu, Pematang Sawa, Klumbayan, Kota Agung Barat, Kota Agung Timur, Gisting, Gunung Alip, Limau,
Bandar Negeri Semuong, Air Naningan, Bulok, Klumbayan Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98181304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98181304',
            'Perjalanan Wisata di Pringsewu',
            NULL,
            '915.98181304 Perjalanan Wisata di Pringsewu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pringsewu, Gading Rejo, Ambarawa, Pardasuka, Pagelaran, Banyumas, Adiluwih, Sukoharjo,"},{"type":"note","text":"Pagelaran Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":56,"raw_title":"915.98181304 Perjalanan Wisata di Pringsewu"}]'::jsonb,
            56,
            'Begitu juga tempat wisata/pariwisata Pringsewu, Gading Rejo, Ambarawa, Pardasuka, Pagelaran, Banyumas, Adiluwih, Sukoharjo,
Pagelaran Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98182104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98182104',
            'Perjalanan Wisata di Lampung Utara',
            NULL,
            '915.98182104 Perjalanan Wisata di Lampung Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981821' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bukit Kemuning, Kotabumi, Sungkai Selatan, Tanjung Raja, Abung Timur, Abung Barat, Abung"},{"type":"note","text":"Selatan, Sungkai Utara, Kotabumi Utara, Kotabumi Selatan, Abung Tengah, Abung Tinggi, Abung Semuli, Abung Surakarta, Muara"},{"type":"note","text":"Sungkai, Bunga Mayang, Hulu Sungkai, Sungkai Tengah, Abung Pekurun, Sungkai Jaya, Sungkai Barat, Abung Kunang, Blambangan"},{"type":"note","text":"Pagar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":56,"raw_title":"915.98182104 Perjalanan Wisata di Lampung Utara"}]'::jsonb,
            56,
            'Begitu juga tempat wisata/pariwisata Bukit Kemuning, Kotabumi, Sungkai Selatan, Tanjung Raja, Abung Timur, Abung Barat, Abung
Selatan, Sungkai Utara, Kotabumi Utara, Kotabumi Selatan, Abung Tengah, Abung Tinggi, Abung Semuli, Abung Surakarta, Muara
Sungkai, Bunga Mayang, Hulu Sungkai, Sungkai Tengah, Abung Pekurun, Sungkai Jaya, Sungkai Barat, Abung Kunang, Blambangan
Pagar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98182204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98182204',
            'Perjalanan Wisata di Way Kanan',
            NULL,
            '915.98182204 Perjalanan Wisata di Way Kanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Blambangan Umpu, Kasui, Banjit, Baradatu, Bahuga, Pakuan Ratu, Negeri Agung, Way Tuba,"},{"type":"note","text":"Rebang Tangkas, Gunung Labuhan, Negara Batin, Negeri Besar, Buay Bahuga, Bumi Agung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":56,"raw_title":"915.98182204 Perjalanan Wisata di Way Kanan"}]'::jsonb,
            56,
            'Begitu juga tempat wisata/pariwisata Blambangan Umpu, Kasui, Banjit, Baradatu, Bahuga, Pakuan Ratu, Negeri Agung, Way Tuba,
Rebang Tangkas, Gunung Labuhan, Negara Batin, Negeri Besar, Buay Bahuga, Bumi Agung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98183104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98183104',
            'Perjalanan Wisata di Lampung Selatan',
            NULL,
            '915.98183104 Perjalanan Wisata di Lampung Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Natar, Tanjung Bintang, Kalianda, Sidomulyo, Katibung, Penengahan, Palas, Jati Agung,"},{"type":"note","text":"Ketapang, Sragi, Raja Basa, Candipuro, Merbau Mataram, Bakauheni, Tanjung Sari, Way Sulan, Way Panji"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":56,"raw_title":"915.98183104 Perjalanan Wisata di Lampung Selatan"}]'::jsonb,
            56,
            'Begitu juga tempat wisata/pariwisata Natar, Tanjung Bintang, Kalianda, Sidomulyo, Katibung, Penengahan, Palas, Jati Agung,
Ketapang, Sragi, Raja Basa, Candipuro, Merbau Mataram, Bakauheni, Tanjung Sari, Way Sulan, Way Panji'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98183204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98183204',
            'Perjalanan Wisata di Pesawaran',
            NULL,
            '915.98183204 Perjalanan Wisata di Pesawaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Gedong Tataan, Negeri Katon, Tegineneng, Way Lima, Padang Cermin, Punduh Pidada,"},{"type":"note","text":"Kedondong, Marga Punduh, Way Khilau"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":57,"raw_title":"915.98183204 Perjalanan Wisata di Pesawaran"}]'::jsonb,
            57,
            'Begitu juga tempat wisata/pariwisata Gedong Tataan, Negeri Katon, Tegineneng, Way Lima, Padang Cermin, Punduh Pidada,
Kedondong, Marga Punduh, Way Khilau'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98183304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98183304',
            'Perjalanan Wisata di Bandar Lampung',
            NULL,
            '915.98183304 Perjalanan Wisata di Bandar Lampung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981833' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kedaton, Sukarame, TanjungkarangBarat, Panjang, TanjungkarangTimur, Tanjungkarang Pusat,"},{"type":"note","text":"Telukbetung Selatan, Telukbetung Barat, Telukbetung Utara, Rajabasa, Tanjung Senang, Sukabumi, Kemiling, Labuhan Ratu, Way"},{"type":"note","text":"Halim, Langkapura, Enggal, Kedamaian, Telukbetung Timur, Bumi Waras"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":57,"raw_title":"915.98183304 Perjalanan Wisata di Bandar Lampung"}]'::jsonb,
            57,
            'Begitu juga tempat wisata/pariwisata Kedaton, Sukarame, TanjungkarangBarat, Panjang, TanjungkarangTimur, Tanjungkarang Pusat,
Telukbetung Selatan, Telukbetung Barat, Telukbetung Utara, Rajabasa, Tanjung Senang, Sukabumi, Kemiling, Labuhan Ratu, Way
Halim, Langkapura, Enggal, Kedamaian, Telukbetung Timur, Bumi Waras'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98183404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98183404',
            'Perjalanan Wisata di Metro',
            NULL,
            '915.98183404 Perjalanan Wisata di Metro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Metro Pusat, Metro Utara, Metro Barat, Metro Timur, Metro Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":57,"raw_title":"915.98183404 Perjalanan Wisata di Metro"}]'::jsonb,
            57,
            'Begitu juga tempat wisata/pariwisata Metro Pusat, Metro Utara, Metro Barat, Metro Timur, Metro Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98184104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98184104',
            'Perjalanan Wisata di Lampung Timur',
            NULL,
            '915.98184104 Perjalanan Wisata di Lampung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981841' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sukadana, Labuhan Maringgai, Jabung, Pekalongan, Sekampung, Batanghari, Way Jepara,"},{"type":"note","text":"Purbolinggo, Raman Utara, Metro Kibang, Marga Tiga, Sekampung Udik, Batanghari Nuban, Bumi Agung, Bandar Sribhawono,"},{"type":"note","text":"Mataram Baru, Melinting, Gunung Pelindung, Pasir Sakti, Waway Karya, Labuhan Ratu, Braja Selebah, Way Bungur, Marga"},{"type":"note","text":"Sekampung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":57,"raw_title":"915.98184104 Perjalanan Wisata di Lampung Timur"}]'::jsonb,
            57,
            'Begitu juga tempat wisata/pariwisata Sukadana, Labuhan Maringgai, Jabung, Pekalongan, Sekampung, Batanghari, Way Jepara,
Purbolinggo, Raman Utara, Metro Kibang, Marga Tiga, Sekampung Udik, Batanghari Nuban, Bumi Agung, Bandar Sribhawono,
Mataram Baru, Melinting, Gunung Pelindung, Pasir Sakti, Waway Karya, Labuhan Ratu, Braja Selebah, Way Bungur, Marga
Sekampung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98184204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98184204',
            'Perjalanan Wisata di Lampung Tengah',
            NULL,
            '915.98184204 Perjalanan Wisata di Lampung Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kalirejo, Bangun Rejo, Padang Ratu, Gunung Sugih, Trimurjo, Punggur, Terbanggi Besar, Seputih"},{"type":"note","text":"Raman, Rumbia, Seputih Banyak, Seputih Mataram, Seputih Surabaya, Terusan Nunyai, Bumi Ratu Nuban, Bekri, Seputih Agung, Way"},{"type":"note","text":"Pangubuan, Bandar Mataram, Pubian, Selagai Lingga, Anak Tuha, Sendang Agung, Kota Gajah, Bumi Nabung, Way Seputih, Bandar"},{"type":"note","text":"Surabaya, Anak Ratu Aji, Putra Rumbia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":57,"raw_title":"915.98184204 Perjalanan Wisata di Lampung Tengah"}]'::jsonb,
            57,
            'Begitu juga tempat wisata/pariwisata Kalirejo, Bangun Rejo, Padang Ratu, Gunung Sugih, Trimurjo, Punggur, Terbanggi Besar, Seputih
Raman, Rumbia, Seputih Banyak, Seputih Mataram, Seputih Surabaya, Terusan Nunyai, Bumi Ratu Nuban, Bekri, Seputih Agung, Way
Pangubuan, Bandar Mataram, Pubian, Selagai Lingga, Anak Tuha, Sendang Agung, Kota Gajah, Bumi Nabung, Way Seputih, Bandar
Surabaya, Anak Ratu Aji, Putra Rumbia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98185104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98185104',
            'Perjalanan Wisata di Tulang Bawang',
            NULL,
            '915.98185104 Perjalanan Wisata di Tulang Bawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981851' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Menggala, Gedung Aji, Banjar Agung, Gedung Meneng, Rawa Jitu Selatan, Penawar Tama, Rawa"},{"type":"note","text":"Jitu Timur, Banjar Margo, Rawa Pitu, Penawar Aji, Dente Teladas, Meraksa Aji, Gedung Aji Baru, Banjar Baru, Menggala Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":58,"raw_title":"915.98185104 Perjalanan Wisata di Tulang Bawang"}]'::jsonb,
            58,
            'Begitu juga tempat wisata/pariwisata Menggala, Gedung Aji, Banjar Agung, Gedung Meneng, Rawa Jitu Selatan, Penawar Tama, Rawa
Jitu Timur, Banjar Margo, Rawa Pitu, Penawar Aji, Dente Teladas, Meraksa Aji, Gedung Aji Baru, Banjar Baru, Menggala Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98185204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98185204',
            'Perjalanan Wisata di Tulang Bawang Barat',
            NULL,
            '915.98185204 Perjalanan Wisata di Tulang Bawang Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tulang Bawang Tengah, Tumijajar, Tulang Bawang Udik, Gunung Terang, Gunung Agung, Way"},{"type":"note","text":"Kenanga, Lambu Kibang, Pagar Dewa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":58,"raw_title":"915.98185204 Perjalanan Wisata di Tulang Bawang Barat"}]'::jsonb,
            58,
            'Begitu juga tempat wisata/pariwisata Tulang Bawang Tengah, Tumijajar, Tulang Bawang Udik, Gunung Terang, Gunung Agung, Way
Kenanga, Lambu Kibang, Pagar Dewa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98185304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98185304',
            'Perjalanan Wisata di Mesuji',
            NULL,
            '915.98185304 Perjalanan Wisata di Mesuji',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981853' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mesuji, Mesuji Timur, Rawa Jitu Utara, Way Serdang, Simpang Pematang, Panca Jaya, Tanjung"},{"type":"note","text":"Raya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":58,"raw_title":"915.98185304 Perjalanan Wisata di Mesuji"}]'::jsonb,
            58,
            'Begitu juga tempat wisata/pariwisata Mesuji, Mesuji Timur, Rawa Jitu Utara, Way Serdang, Simpang Pematang, Panca Jaya, Tanjung
Raya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98231104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98231104',
            'Perjalanan Wisata di Pandeglang',
            NULL,
            '915.98231104 Perjalanan Wisata di Pandeglang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982311' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sumur, Cimanggu, Cibaliung, Cikeusik, Cigeulis, Panimbang, Angsana, Munjul, Pagelaran, Bojong,"},{"type":"note","text":"Picung, Labuan, Menes, Saketi, Cipeucang, Jiput, Mandalawangi, Cimanuk, Kaduhejo, Banjar, Pandeglang, Cadasari, Cisata, Patia,"},{"type":"note","text":"Karang Tanjung, Cikedal, Cibitung, Carita, Sukaresmi, Mekarjaya, Sindangresmi, Pulosari, Koroncong, Majasari, Sobang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":62,"raw_title":"915.98231104 Perjalanan Wisata di Pandeglang"}]'::jsonb,
            62,
            'Begitu juga tempat wisata/pariwisata Sumur, Cimanggu, Cibaliung, Cikeusik, Cigeulis, Panimbang, Angsana, Munjul, Pagelaran, Bojong,
Picung, Labuan, Menes, Saketi, Cipeucang, Jiput, Mandalawangi, Cimanuk, Kaduhejo, Banjar, Pandeglang, Cadasari, Cisata, Patia,
Karang Tanjung, Cikedal, Cibitung, Carita, Sukaresmi, Mekarjaya, Sindangresmi, Pulosari, Koroncong, Majasari, Sobang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98231204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98231204',
            'Perjalanan Wisata di Lebak',
            NULL,
            '915.98231204 Perjalanan Wisata di Lebak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982312' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Malingping, Panggarangan, Bayah, Cipanas, Muncang, Leuwidamar, Bojongmanik,"},{"type":"note","text":"Gunungkencana, Banjarsari, Cileles, Cimarga, Sajira, Maja, Rangkasbitung, Warunggunung, Cijaku, Cikulur, Cibadak, Cibeber,"},{"type":"note","text":"Cilograng, Wanasalam, Sobang, Curug bitung, Kalanganyar, Lebakgedong, Cihara, Cirinten, Cigemlong"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":62,"raw_title":"915.98231204 Perjalanan Wisata di Lebak"}]'::jsonb,
            62,
            'Begitu juga tempat wisata/pariwisata Malingping, Panggarangan, Bayah, Cipanas, Muncang, Leuwidamar, Bojongmanik,
Gunungkencana, Banjarsari, Cileles, Cimarga, Sajira, Maja, Rangkasbitung, Warunggunung, Cijaku, Cikulur, Cibadak, Cibeber,
Cilograng, Wanasalam, Sobang, Curug bitung, Kalanganyar, Lebakgedong, Cihara, Cirinten, Cigemlong'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98232104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98232104',
            'Perjalanan Wisata di Kabupaten Tangerang',
            NULL,
            '915.98232104 Perjalanan Wisata di Kabupaten Tangerang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Balaraja, Jayanti, Tigaraksa, Jambe, Cisoka, Kresek, Kronjo, Mauk, Kemiri, Sukadiri, Rajeg, Pasar"},{"type":"note","text":"Kemis, Teluknaga, Kosambi, Pakuhaji, Sepatan, Curug, Cikupa, Panongan, Legok, Pagedangan, Cisauk, Sukamulya, Kelapa Dua,"},{"type":"note","text":"Sindang Jaya, Sepatan Timur, Solear, Gunung Kaler, Mekar Baru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":63,"raw_title":"915.98232104 Perjalanan Wisata di Kabupaten Tangerang"}]'::jsonb,
            63,
            'Begitu juga tempat wisata/pariwisata Balaraja, Jayanti, Tigaraksa, Jambe, Cisoka, Kresek, Kronjo, Mauk, Kemiri, Sukadiri, Rajeg, Pasar
Kemis, Teluknaga, Kosambi, Pakuhaji, Sepatan, Curug, Cikupa, Panongan, Legok, Pagedangan, Cisauk, Sukamulya, Kelapa Dua,
Sindang Jaya, Sepatan Timur, Solear, Gunung Kaler, Mekar Baru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98232204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98232204',
            'Perjalanan Wisata di Kota Tangerang',
            NULL,
            '915.98232204 Perjalanan Wisata di Kota Tangerang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tangerang, Jatiuwung, Batuceper, Benda, Cipondoh, Ciledug, Karawaci, Periuk, Cibodas,"},{"type":"note","text":"Neglasari, Pinang, Karang Tengah, Larangan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":63,"raw_title":"915.98232204 Perjalanan Wisata di Kota Tangerang"}]'::jsonb,
            63,
            'Begitu juga tempat wisata/pariwisata Tangerang, Jatiuwung, Batuceper, Benda, Cipondoh, Ciledug, Karawaci, Periuk, Cibodas,
Neglasari, Pinang, Karang Tengah, Larangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98232304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98232304',
            'Perjalanan Wisata di Tangerang Selatan',
            NULL,
            '915.98232304 Perjalanan Wisata di Tangerang Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Serpong, Serpong Utara, Pondok Aren, Ciputat, Ciputat Timur, Pamulang, Setu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":63,"raw_title":"915.98232304 Perjalanan Wisata di Tangerang Selatan"}]'::jsonb,
            63,
            'Begitu juga tempat wisata/pariwisata Serpong, Serpong Utara, Pondok Aren, Ciputat, Ciputat Timur, Pamulang, Setu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98233104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98233104',
            'Perjalanan Wisata di Kabupaten Serang',
            NULL,
            '915.98233104 Perjalanan Wisata di Kabupaten Serang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982331' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kramatwatu, Waringinkurung, Bojonegara, Pulo Ampel, Ciruas, Kragilan, Pontang, Tirtayasa,"},{"type":"note","text":"Tanara, Cikande, Kibin, Carenang, Binuang, Petir, Tunjung Teja, Baros, Cikeusal, Pamarayan, Kopo, Jawilan, Ciomas, Pabuaran,"},{"type":"note","text":"Padarincang, Anyar, Cinangka, Mancak, Gunung Sari, Bandung, Lebak Wangi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":63,"raw_title":"915.98233104 Perjalanan Wisata di Kabupaten Serang"}]'::jsonb,
            63,
            'Begitu juga tempat wisata/pariwisata Kramatwatu, Waringinkurung, Bojonegara, Pulo Ampel, Ciruas, Kragilan, Pontang, Tirtayasa,
Tanara, Cikande, Kibin, Carenang, Binuang, Petir, Tunjung Teja, Baros, Cikeusal, Pamarayan, Kopo, Jawilan, Ciomas, Pabuaran,
Padarincang, Anyar, Cinangka, Mancak, Gunung Sari, Bandung, Lebak Wangi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98233204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98233204',
            'Perjalanan Wisata di Kota Serang',
            NULL,
            '915.98233204 Perjalanan Wisata di Kota Serang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982332' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Serang, Kasamen, Walantaka, Curug, Cipucuk Jaya, Taktakan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":63,"raw_title":"915.98233204 Perjalanan Wisata di Kota Serang"}]'::jsonb,
            63,
            'Begitu juga tempat wisata/pariwisata Serang, Kasamen, Walantaka, Curug, Cipucuk Jaya, Taktakan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98233304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98233304',
            'Perjalanan Wisata di Cilegon',
            NULL,
            '915.98233304 Perjalanan Wisata di Cilegon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982333' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Cibeber, Cilegon, Pulomerak, Ciwandan, Jombang, Gerogol, Purwakarta, Citangkil"},{"type":"note","text":"Geografi Jawa Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":63,"raw_title":"915.98233304 Perjalanan Wisata di Cilegon"}]'::jsonb,
            63,
            'Begitu juga tempat wisata/pariwisata Cibeber, Cilegon, Pulomerak, Ciwandan, Jombang, Gerogol, Purwakarta, Citangkil
Geografi Jawa Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98241104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98241104',
            'Perjalanan Wisata di Kabupaten Bogor',
            NULL,
            '915.98241104 Perjalanan Wisata di Kabupaten Bogor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982411' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Cibinong, Gunung Putri, Citeureup, Sukaraja, Babakan Madang, Jonggol, Cileungsi, Cariu,"},{"type":"note","text":"Sukamakmur, Parung, Gunung Sindur, Kemang, Bojong Gede, Leuwiliang, Ciampea, Cibungbulang, Pamijahan, Rumpin, Jasinga,"},{"type":"note","text":"Parung Panjang, Nanggung, Cigudeg, Tenjo, Ciawi, Cisarua, Megamendung, Caringin, Cijeruk, Ciomas, Dramaga, Tamansari,"},{"type":"note","text":"Klapanunggal, Ciseeng, Ranca Bungur, Sukajaya, Tanjungsari, Tajurhalang, Cigombong, Leuwisadeng, Tenjolaya."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":69,"raw_title":"915.98241104 Perjalanan Wisata di Kabupaten Bogor"}]'::jsonb,
            69,
            'Begitu juga tempat wisata/pariwisata Cibinong, Gunung Putri, Citeureup, Sukaraja, Babakan Madang, Jonggol, Cileungsi, Cariu,
Sukamakmur, Parung, Gunung Sindur, Kemang, Bojong Gede, Leuwiliang, Ciampea, Cibungbulang, Pamijahan, Rumpin, Jasinga,
Parung Panjang, Nanggung, Cigudeg, Tenjo, Ciawi, Cisarua, Megamendung, Caringin, Cijeruk, Ciomas, Dramaga, Tamansari,
Klapanunggal, Ciseeng, Ranca Bungur, Sukajaya, Tanjungsari, Tajurhalang, Cigombong, Leuwisadeng, Tenjolaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98241204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98241204',
            'Perjalanan Wisata di Kota Bogor',
            NULL,
            '915.98241204 Perjalanan Wisata di Kota Bogor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982412' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bogor Selatan, Bogor Timur, Bogor Tengah, Bogor Barat, Bogor Utara, Tanah Sareal."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":69,"raw_title":"915.98241204 Perjalanan Wisata di Kota Bogor"}]'::jsonb,
            69,
            'Begitu juga tempat wisata/pariwisata Bogor Selatan, Bogor Timur, Bogor Tengah, Bogor Barat, Bogor Utara, Tanah Sareal.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98241304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98241304',
            'Perjalanan Wisata di Depok',
            NULL,
            '915.98241304 Perjalanan Wisata di Depok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982413' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pancoran Mas, Cimanggis, Sawangan, Limo, Sukmajaya, Beji, Cipayung, Cilodong, Cinere, Tapos,"},{"type":"note","text":"Bojongsari."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":69,"raw_title":"915.98241304 Perjalanan Wisata di Depok"}]'::jsonb,
            69,
            'Begitu juga tempat wisata/pariwisata Pancoran Mas, Cimanggis, Sawangan, Limo, Sukmajaya, Beji, Cipayung, Cilodong, Cinere, Tapos,
Bojongsari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98241404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98241404',
            'Perjalanan Wisata di Kabupaten Sukabumi',
            NULL,
            '915.98241404 Perjalanan Wisata di Kabupaten Sukabumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982414' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pelabuhan Ratu, Simpenan, Cikakak, Bantar Gadung, Cisolok, Cikidang, Lengkong, Jampang"},{"type":"note","text":"Tengah, Warung Kiara, Cikembar, Cibadak, Nagrak, Parung Kuda, Bojong Genteng, Parakan Salak, Cicurug, Cidahu, Kalapa Nunggal,"},{"type":"note","text":"Kabandungan, Waluran, Jampang Kulon, Ciemas, Kalibunder, Surade, Cibitung, Ciracap, Gunung Guruh, Cicantayan, Cisaat,"},{"type":"note","text":"Kadudampit, Caringin, Sukabumi, Sukaraja, Kebon Pedes, Cireunghas, Sukalarang, Pabuaran, Purabaya, Nyalindung, Geger Bitung,"},{"type":"note","text":"Sagaranten, Curug Kembar, Cidolog, Cidadap, Tegalbuleud, Cimanggu, Ciambar."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":69,"raw_title":"915.98241404 Perjalanan Wisata di Kabupaten Sukabumi"}]'::jsonb,
            69,
            'Begitu juga tempat wisata/pariwisata Pelabuhan Ratu, Simpenan, Cikakak, Bantar Gadung, Cisolok, Cikidang, Lengkong, Jampang
Tengah, Warung Kiara, Cikembar, Cibadak, Nagrak, Parung Kuda, Bojong Genteng, Parakan Salak, Cicurug, Cidahu, Kalapa Nunggal,
Kabandungan, Waluran, Jampang Kulon, Ciemas, Kalibunder, Surade, Cibitung, Ciracap, Gunung Guruh, Cicantayan, Cisaat,
Kadudampit, Caringin, Sukabumi, Sukaraja, Kebon Pedes, Cireunghas, Sukalarang, Pabuaran, Purabaya, Nyalindung, Geger Bitung,
Sagaranten, Curug Kembar, Cidolog, Cidadap, Tegalbuleud, Cimanggu, Ciambar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98241504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98241504',
            'Perjalanan Wisata di Kota Sukabumi',
            NULL,
            '915.98241504 Perjalanan Wisata di Kota Sukabumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982415' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Gunung Puyuh, Cikole, Citamiang, Warudoyong, Baros, Lembursitu, Cibeureum."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":70,"raw_title":"915.98241504 Perjalanan Wisata di Kota Sukabumi"}]'::jsonb,
            70,
            'Begitu juga tempat wisata/pariwisata Gunung Puyuh, Cikole, Citamiang, Warudoyong, Baros, Lembursitu, Cibeureum.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98241604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98241604',
            'Perjalanan Wisata di Cianjur',
            NULL,
            '915.98241604 Perjalanan Wisata di Cianjur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982416' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Cianjur, Warungkondang, Cibeber, Cilaku, Ciranjang, Bojongpicung, Karangtengah, Mande,"},{"type":"note","text":"Sukaluyu, Pacet, Cugenang, Cikalongkulon, Sukaresmi, Sukanagara, Campaka, Takokak, Kadupandak, Pagelaran, Tanggeung,"},{"type":"note","text":"Cibinong, Sindangbarang, Agrabinta, Cidaun, Naringgul, Campakamulya, Cikadu, Gekbrong, Cipanas, Cijati, Leles, Haurwangi,"},{"type":"note","text":"Pasirkuda."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":70,"raw_title":"915.98241604 Perjalanan Wisata di Cianjur"}]'::jsonb,
            70,
            'Begitu juga tempat wisata/pariwisata Cianjur, Warungkondang, Cibeber, Cilaku, Ciranjang, Bojongpicung, Karangtengah, Mande,
Sukaluyu, Pacet, Cugenang, Cikalongkulon, Sukaresmi, Sukanagara, Campaka, Takokak, Kadupandak, Pagelaran, Tanggeung,
Cibinong, Sindangbarang, Agrabinta, Cidaun, Naringgul, Campakamulya, Cikadu, Gekbrong, Cipanas, Cijati, Leles, Haurwangi,
Pasirkuda.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98242104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98242104',
            'Perjalanan Wisata di Kabupaten Bekasi',
            NULL,
            '915.98242104 Perjalanan Wisata di Kabupaten Bekasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982421' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tarumajaya, Babelan, Sukawangi, Tambelang, Tambun Utara, Tambun Selatan, Cibitung, Cikarang"},{"type":"note","text":"Barat, Cikarang Utara, Karang Bahagia, Cikarang Timur, Kedung Waringin, Pebayuran, Sukakarya, Sukatani, Cabangbungin,"},{"type":"note","text":"Muaragembong, Setu, Cikarang Selatan, Cikarang Pusat, Serang Baru, Cibarusah, Bojongmangu."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":70,"raw_title":"915.98242104 Perjalanan Wisata di Kabupaten Bekasi"}]'::jsonb,
            70,
            'Begitu juga tempat wisata/pariwisata Tarumajaya, Babelan, Sukawangi, Tambelang, Tambun Utara, Tambun Selatan, Cibitung, Cikarang
Barat, Cikarang Utara, Karang Bahagia, Cikarang Timur, Kedung Waringin, Pebayuran, Sukakarya, Sukatani, Cabangbungin,
Muaragembong, Setu, Cikarang Selatan, Cikarang Pusat, Serang Baru, Cibarusah, Bojongmangu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98242204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98242204',
            '',
            NULL,
            '915.98242204',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982422' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bekasi Timur, Bekasi Barat, Bekasi Utara, Bekasi Selatan, Rawa Lumbu, Medan Satria, Bantar"},{"type":"note","text":"Gebang, Pondok Gede, Jatiasih, Jati Sempurna, Mustika Jaya, Pondok Melati."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":60,"raw_title":"915.98242204"},{"file":"Kelas 915.98.pdf","page":70,"raw_title":"915.98242204 Perjalanan Wisata di Kota Bekasi"}]'::jsonb,
            60,
            'Begitu juga tempat wisata/pariwisata Bekasi Timur, Bekasi Barat, Bekasi Utara, Bekasi Selatan, Rawa Lumbu, Medan Satria, Bantar
Gebang, Pondok Gede, Jatiasih, Jati Sempurna, Mustika Jaya, Pondok Melati.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98242304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98242304',
            'Perjalanan Wisata di Karawang',
            NULL,
            '915.98242304 Perjalanan Wisata di Karawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982423' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Karawang Barat, Pangkalan, Teluk jambe Timur, Ciampel, Klari, Rengasdengklok, Kutawaluya,"},{"type":"note","text":"Batujaya, Tirtajaya, Pedes, Cibuaya, Pakisjaya, Cikampek, Jatisari, Cilamaya Wetan, Tirtamulya, Telagasari, Rawamerta, Lemahabang,"},{"type":"note","text":"Tempuran, Majalaya, Jayakerta, Cilamaya Kulon, Banyusari, Kota Baru, Karawang Timur, Telukjambe Barat, Tegalwaru, Purwasari,"},{"type":"note","text":"Cilebar."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":70,"raw_title":"915.98242304 Perjalanan Wisata di Karawang"}]'::jsonb,
            70,
            'Begitu juga tempat wisata/pariwisata Karawang Barat, Pangkalan, Teluk jambe Timur, Ciampel, Klari, Rengasdengklok, Kutawaluya,
Batujaya, Tirtajaya, Pedes, Cibuaya, Pakisjaya, Cikampek, Jatisari, Cilamaya Wetan, Tirtamulya, Telagasari, Rawamerta, Lemahabang,
Tempuran, Majalaya, Jayakerta, Cilamaya Kulon, Banyusari, Kota Baru, Karawang Timur, Telukjambe Barat, Tegalwaru, Purwasari,
Cilebar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98242504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98242504',
            'Perjalanan Wisata di Subang',
            NULL,
            '915.98242504 Perjalanan Wisata di Subang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sagalaherang, Cisalak, Subang, Kalijati, Pabuaran, Purwadadi, Pagaden, Binong, Ciasem,"},{"type":"note","text":"Pusakanagara, Pamanukan, Jalancagak, Blanakan, Tanjungsiang, Compreng, Patokbeusi, Cibogo, Cipunagara, Cijambe, Cipeunduey,"},{"type":"note","text":"Legonkulon, Cikaum, Serangpanjang, Sukasari, Tambakdahan, Kasomalang, Dawuan, Pagaden Barat, Ciater, Pusakajaya."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":71,"raw_title":"915.98242504 Perjalanan Wisata di Subang"}]'::jsonb,
            71,
            'Begitu juga tempat wisata/pariwisata Sagalaherang, Cisalak, Subang, Kalijati, Pabuaran, Purwadadi, Pagaden, Binong, Ciasem,
Pusakanagara, Pamanukan, Jalancagak, Blanakan, Tanjungsiang, Compreng, Patokbeusi, Cibogo, Cipunagara, Cijambe, Cipeunduey,
Legonkulon, Cikaum, Serangpanjang, Sukasari, Tambakdahan, Kasomalang, Dawuan, Pagaden Barat, Ciater, Pusakajaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98243104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98243104',
            'Perjalanan Wisata di Kabupaten Bandung',
            NULL,
            '915.98243104 Perjalanan Wisata di Kabupaten Bandung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982431' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Cileunyi, Cimenyan, Cilengkrang, Bojongsoang, Margahayu, Margaasih, Katapang, Dayeuhkolot,"},{"type":"note","text":"Banjaran, Pameungpeuk, Pangalengan, Arjasari, Cimaung, Cicalengka, Nagreg, Cikancung, Rancaekek, Ciparay, Pacet, Kertasari,"},{"type":"note","text":"Baleendah, Majalaya, Solokanjeruk, Paseh, Ibun, Soreang, Pasirjambu, Ciwidey, Rancabali, Cangkuang, Kutawaringin."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":71,"raw_title":"915.98243104 Perjalanan Wisata di Kabupaten Bandung"}]'::jsonb,
            71,
            'Begitu juga tempat wisata/pariwisata Cileunyi, Cimenyan, Cilengkrang, Bojongsoang, Margahayu, Margaasih, Katapang, Dayeuhkolot,
Banjaran, Pameungpeuk, Pangalengan, Arjasari, Cimaung, Cicalengka, Nagreg, Cikancung, Rancaekek, Ciparay, Pacet, Kertasari,
Baleendah, Majalaya, Solokanjeruk, Paseh, Ibun, Soreang, Pasirjambu, Ciwidey, Rancabali, Cangkuang, Kutawaringin.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98243204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98243204',
            'Perjalanan Wisata di Kota Bandung',
            NULL,
            '915.98243204 Perjalanan Wisata di Kota Bandung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982432' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sukasari, Coblong, Babakan Ciparay, Bojongloa Kaler, Andir, Cicendo, Sukajadi, Cidadap,"},{"type":"note","text":"Bandung Wetan, Astana Anyar, Regol, Batununggal, Lengkong, Cibeunying Kidul, Bandung Kulon, Kiaracondong, Bojongloa Kidul,"},{"type":"note","text":"Cibeunying Kaler, Sumur Bandung, Antapani, Bandung Kidul, Buahbatu, Rancasari, Arcamanik, Cibiru, Ujung Berung, Gedebage,"},{"type":"note","text":"Panyileukan, Cinambo, Mandalajati."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":71,"raw_title":"915.98243204 Perjalanan Wisata di Kota Bandung"}]'::jsonb,
            71,
            'Begitu juga tempat wisata/pariwisata Sukasari, Coblong, Babakan Ciparay, Bojongloa Kaler, Andir, Cicendo, Sukajadi, Cidadap,
Bandung Wetan, Astana Anyar, Regol, Batununggal, Lengkong, Cibeunying Kidul, Bandung Kulon, Kiaracondong, Bojongloa Kidul,
Cibeunying Kaler, Sumur Bandung, Antapani, Bandung Kidul, Buahbatu, Rancasari, Arcamanik, Cibiru, Ujung Berung, Gedebage,
Panyileukan, Cinambo, Mandalajati.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98243304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98243304',
            'Perjalanan Wisata di Bandung Barat',
            NULL,
            '915.98243304 Perjalanan Wisata di Bandung Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lembang, Parongpong, Cisarua, Cikalongwetan, Cipeundeuy, Ngamprah, Cipatat, Padalarang,"},{"type":"note","text":"Batujajar, Cihampelas, Cililin, Cipongkor, Rongga, Sindangkerta, Gununghalu, Saguling."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":71,"raw_title":"915.98243304 Perjalanan Wisata di Bandung Barat"}]'::jsonb,
            71,
            'Begitu juga tempat wisata/pariwisata Lembang, Parongpong, Cisarua, Cikalongwetan, Cipeundeuy, Ngamprah, Cipatat, Padalarang,
Batujajar, Cihampelas, Cililin, Cipongkor, Rongga, Sindangkerta, Gununghalu, Saguling.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98243404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98243404',
            'Perjalanan Wisata di Cimahi',
            NULL,
            '915.98243404 Perjalanan Wisata di Cimahi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982434' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Cimahi Selatan, Cimahi Tengah, Cimahi Utara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":72,"raw_title":"915.98243404 Perjalanan Wisata di Cimahi"}]'::jsonb,
            72,
            'Begitu juga tempat wisata/pariwisata Cimahi Selatan, Cimahi Tengah, Cimahi Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98244104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98244104',
            'Perjalanan Wisata di Garut',
            NULL,
            '915.98244104 Perjalanan Wisata di Garut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982441' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Garut Kota, Karangpawitan, Wanaraja, Tarogong Kaler, Tarogong Kidul, Banyuresmi, Samarang,"},{"type":"note","text":"Pasirwangi, Leles, Kadungora, Leuwigoong, Cibatu, Kersamanah, Malangbong, Sukawening, Karangtengah, Bayongbong, Cigedug,"},{"type":"note","text":"Cilawu, Cisurupan, Sukaresmi, Cikajang, Banjarwangi, Singajaya, Cihurip, Peundeuy, Pameungpeuk, Cisompet, Cibalong, Cikelet,"},{"type":"note","text":"Bungbulang, Mekarmukti, Pakenjeng, Pamulihan, Cisewu, Caringin, Talegong, Bl. Limbangan, Selaawi, Cibiuk, Pangatikan, Sucinaraja."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":72,"raw_title":"915.98244104 Perjalanan Wisata di Garut"}]'::jsonb,
            72,
            'Begitu juga tempat wisata/pariwisata Garut Kota, Karangpawitan, Wanaraja, Tarogong Kaler, Tarogong Kidul, Banyuresmi, Samarang,
Pasirwangi, Leles, Kadungora, Leuwigoong, Cibatu, Kersamanah, Malangbong, Sukawening, Karangtengah, Bayongbong, Cigedug,
Cilawu, Cisurupan, Sukaresmi, Cikajang, Banjarwangi, Singajaya, Cihurip, Peundeuy, Pameungpeuk, Cisompet, Cibalong, Cikelet,
Bungbulang, Mekarmukti, Pakenjeng, Pamulihan, Cisewu, Caringin, Talegong, Bl. Limbangan, Selaawi, Cibiuk, Pangatikan, Sucinaraja.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98244204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98244204',
            'Perjalanan Wisata di Banjar',
            NULL,
            '915.98244204 Perjalanan Wisata di Banjar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982442' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Banjar, Pataruman, Purwaharja, Langen Sari."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":72,"raw_title":"915.98244204 Perjalanan Wisata di Banjar"}]'::jsonb,
            72,
            'Begitu juga tempat wisata/pariwisata Banjar, Pataruman, Purwaharja, Langen Sari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98244304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98244304',
            'Perjalanan Wisata di Ciamis',
            NULL,
            '915.98244304 Perjalanan Wisata di Ciamis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982443' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Ciamis, Cikoneng, Cijeungjing, Sadananya, Cidolog, Cihaurbeuti, Panumbangan, Panjalu, Kawali,"},{"type":"note","text":"Panawangan, Pangandaran, Cipaku, Jatinagara, Rajadesa, Sukadana, Rancah, Tambaksari, Lakbok, Banjarsari, Pamarican,"},{"type":"note","text":"Cimaragas, Cisaga, Sindangkasih, Baregbeg, Sukamantri, Lumbung, Purwadadi."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":72,"raw_title":"915.98244304 Perjalanan Wisata di Ciamis"}]'::jsonb,
            72,
            'Begitu juga tempat wisata/pariwisata Ciamis, Cikoneng, Cijeungjing, Sadananya, Cidolog, Cihaurbeuti, Panumbangan, Panjalu, Kawali,
Panawangan, Pangandaran, Cipaku, Jatinagara, Rajadesa, Sukadana, Rancah, Tambaksari, Lakbok, Banjarsari, Pamarican,
Cimaragas, Cisaga, Sindangkasih, Baregbeg, Sukamantri, Lumbung, Purwadadi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98244404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98244404',
            'Perjalanan Wisata di Sumedang',
            NULL,
            '915.98244404 Perjalanan Wisata di Sumedang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982444' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wado, Jatinunggal, Darmaraja, Cibugel, Cisitu, Situraja, Conggeang, Paseh, Surian, Buahdua,"},{"type":"note","text":"Tanjungsari, Sukasari, Pamulihan, Cimanggung, Jatinangor, Rancakalong, Sumedang Selatan, Sumedang Utara, Ganeas,"},{"type":"note","text":"Tanjungkerta, Tanjungmedar, Cimalaka, Cisarua, Tomo, Ujungjaya, Jatigede."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":72,"raw_title":"915.98244404 Perjalanan Wisata di Sumedang"}]'::jsonb,
            72,
            'Begitu juga tempat wisata/pariwisata Wado, Jatinunggal, Darmaraja, Cibugel, Cisitu, Situraja, Conggeang, Paseh, Surian, Buahdua,
Tanjungsari, Sukasari, Pamulihan, Cimanggung, Jatinangor, Rancakalong, Sumedang Selatan, Sumedang Utara, Ganeas,
Tanjungkerta, Tanjungmedar, Cimalaka, Cisarua, Tomo, Ujungjaya, Jatigede.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98244504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98244504',
            'Perjalanan Wisata di Kabupaten Tasikmalaya',
            NULL,
            '915.98244504 Perjalanan Wisata di Kabupaten Tasikmalaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Cipatujah, Karangnunggal, Cikalong, Panca Tengah, Cikatomas, Cibalong, Parungponteng, Bantarkalong,"},{"type":"note","text":"Bojongasih, Culamega, Bojonggambir, Sodonghilir, Taraju, Salawu, Puspahiang, Tanjungjaya, Sukaraja, Salopa, Jatiwaras, Cineam,"},{"type":"note","text":"Karang Jaya, Manonjaya, Gunung Tanjung, Singaparna, Mangunreja, Sukarame, Cigalontang, Leuwisari, Padakembang, Sariwangi,"},{"type":"note","text":"Sukaratu, Cisayong, Sukahening, Rajapolah, Jamanis, Ciawi, Kadipaten, Pagerageung, Sukaresik."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":73,"raw_title":"915.98244504 Perjalanan Wisata di Kabupaten Tasikmalaya"}]'::jsonb,
            73,
            'Begitu juga geografi Cipatujah, Karangnunggal, Cikalong, Panca Tengah, Cikatomas, Cibalong, Parungponteng, Bantarkalong,
Bojongasih, Culamega, Bojonggambir, Sodonghilir, Taraju, Salawu, Puspahiang, Tanjungjaya, Sukaraja, Salopa, Jatiwaras, Cineam,
Karang Jaya, Manonjaya, Gunung Tanjung, Singaparna, Mangunreja, Sukarame, Cigalontang, Leuwisari, Padakembang, Sariwangi,
Sukaratu, Cisayong, Sukahening, Rajapolah, Jamanis, Ciawi, Kadipaten, Pagerageung, Sukaresik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98244604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98244604',
            'Perjalanan Wisata di Kota Tasikmalaya',
            NULL,
            '915.98244604 Perjalanan Wisata di Kota Tasikmalaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982446' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Cihideung, Cipedes, Tawang, Indihiang, Kawalu, Cibeureum, Tamansari, Mangkubumi, Bungursari,"},{"type":"note","text":"Purbaratu."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":73,"raw_title":"915.98244604 Perjalanan Wisata di Kota Tasikmalaya"}]'::jsonb,
            73,
            'Begitu juga tempat wisata/pariwisata Cihideung, Cipedes, Tawang, Indihiang, Kawalu, Cibeureum, Tamansari, Mangkubumi, Bungursari,
Purbaratu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98244704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98244704',
            'Perjalanan Wisata di Pangandaran',
            NULL,
            '915.98244704 Perjalanan Wisata di Pangandaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982447' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sidamulih, Parigi, Pangandaran, Padaherang, Mangunjaya, Langkaplancar, Kalipucang, Cimerak,"},{"type":"note","text":"Cijulang, Cigugur."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":73,"raw_title":"915.98244704 Perjalanan Wisata di Pangandaran"}]'::jsonb,
            73,
            'Begitu juga tempat wisata/pariwisata Sidamulih, Parigi, Pangandaran, Padaherang, Mangunjaya, Langkaplancar, Kalipucang, Cimerak,
Cijulang, Cigugur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98245104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98245104',
            'Perjalanan Wisata di Kabupaten Cirebon',
            NULL,
            '915.98245104 Perjalanan Wisata di Kabupaten Cirebon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982451' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Waled, Ciledug, Losari, Pabedilan, Babakan, Karangsembung, Lemahabang, Susukan Lebak,"},{"type":"note","text":"Sedong, Astanajapura, Pangenan, Mundu, Beber, Talun, Sumber, Dukupuntang, Palimanan, Plumbon, Weru, Kedawung, Gunung Jati,"},{"type":"note","text":"Kapetakan, Klangenan, Arjawinangun, Panguragan, Ciwaringin, Susukan, Gegesik, Kaliwedi, Gebang, Depok, Pasaleman, Pabuaran,"},{"type":"note","text":"Karangwareng, Tengah Tani, Plered, Gempol, Greged, Suranenggala, Jamblang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":73,"raw_title":"915.98245104 Perjalanan Wisata di Kabupaten Cirebon"}]'::jsonb,
            73,
            'Begitu juga tempat wisata/pariwisata Waled, Ciledug, Losari, Pabedilan, Babakan, Karangsembung, Lemahabang, Susukan Lebak,
Sedong, Astanajapura, Pangenan, Mundu, Beber, Talun, Sumber, Dukupuntang, Palimanan, Plumbon, Weru, Kedawung, Gunung Jati,
Kapetakan, Klangenan, Arjawinangun, Panguragan, Ciwaringin, Susukan, Gegesik, Kaliwedi, Gebang, Depok, Pasaleman, Pabuaran,
Karangwareng, Tengah Tani, Plered, Gempol, Greged, Suranenggala, Jamblang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98245204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98245204',
            'Perjalanan Wisata di Kota Cirebon',
            NULL,
            '915.98245204 Perjalanan Wisata di Kota Cirebon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982452' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kejaksan, Lemah Wungkuk, Harjamukti, Pekalipan, Kesambi."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":73,"raw_title":"915.98245204 Perjalanan Wisata di Kota Cirebon"}]'::jsonb,
            73,
            'Begitu juga tempat wisata/pariwisata Kejaksan, Lemah Wungkuk, Harjamukti, Pekalipan, Kesambi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98245304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98245304',
            'Perjalanan Wisata di Indramayu',
            NULL,
            '915.98245304 Perjalanan Wisata di Indramayu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982453' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Haurgeulis, Kroya, Gabuswetan, Cikedung, Lelea, Bangodua, Widasari, Kertasemaya, Krangkeng,"},{"type":"note","text":"Karangampel, Juntinyuat, Sliyeg, Jatibarang, Balongan, Indramayu, Sindang, Cantigi, Lohbener, Arahan, Losarang, Kandanghaur,"},{"type":"note","text":"Bongas, Anjatan, Sukra, Gantar, Trisi, Sukagumiwang, Kedokan Bunder, Pasekan, Tukdana, Patrol."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":73,"raw_title":"915.98245304 Perjalanan Wisata di Indramayu"}]'::jsonb,
            73,
            'Begitu juga tempat wisata/pariwisata Haurgeulis, Kroya, Gabuswetan, Cikedung, Lelea, Bangodua, Widasari, Kertasemaya, Krangkeng,
Karangampel, Juntinyuat, Sliyeg, Jatibarang, Balongan, Indramayu, Sindang, Cantigi, Lohbener, Arahan, Losarang, Kandanghaur,
Bongas, Anjatan, Sukra, Gantar, Trisi, Sukagumiwang, Kedokan Bunder, Pasekan, Tukdana, Patrol.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98245404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98245404',
            'Perjalanan Wisata di Kuningan',
            NULL,
            '915.98245404 Perjalanan Wisata di Kuningan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982454' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kadugede, Ciniru, Subang, Ciwaru, Cibingbin, Luragung, Lebakwangi, Garawangi, Kuningan,"},{"type":"note","text":"Ciawigebang, Cidahu, Jalaksana, Cilimus, Mandirancan, Selajambe, Kramatmulya, Darma, Cigugur, Pasawahan, Nusaherang,"},{"type":"note","text":"Cipicung, Pancalang, Japara, Cimahi, Cilebak, Hantara, Kalimanggis, Cibeureum, Karang Kancana, Maleber, Sindang Agung,"},{"type":"note","text":"Cigandamekar."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":74,"raw_title":"915.98245404 Perjalanan Wisata di Kuningan"}]'::jsonb,
            74,
            'Begitu juga tempat wisata/pariwisata Kadugede, Ciniru, Subang, Ciwaru, Cibingbin, Luragung, Lebakwangi, Garawangi, Kuningan,
Ciawigebang, Cidahu, Jalaksana, Cilimus, Mandirancan, Selajambe, Kramatmulya, Darma, Cigugur, Pasawahan, Nusaherang,
Cipicung, Pancalang, Japara, Cimahi, Cilebak, Hantara, Kalimanggis, Cibeureum, Karang Kancana, Maleber, Sindang Agung,
Cigandamekar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98245504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98245504',
            'Perjalanan Wisata di Majalengka',
            NULL,
            '915.98245504 Perjalanan Wisata di Majalengka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982455' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lemahsugih, Bantarujeg, Cikijing, Talaga, Argapura, Maja, Majalengka, Sukahaji, Rajagaluh,"},{"type":"note","text":"Leuwimunding, Jatiwangi, Dawuan, Kadipaten, Kertajati, Jatitujuh, Ligung, Sumberjaya, Panyingkiran, Palasah, Cigasong,"},{"type":"note","text":"Sindangwangi, Banjaran, Cingambul, Kasokandel, Sindang, Malausma."},{"type":"note","text":"Geografi Jawa Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":74,"raw_title":"915.98245504 Perjalanan Wisata di Majalengka"}]'::jsonb,
            74,
            'Begitu juga tempat wisata/pariwisata Lemahsugih, Bantarujeg, Cikijing, Talaga, Argapura, Maja, Majalengka, Sukahaji, Rajagaluh,
Leuwimunding, Jatiwangi, Dawuan, Kadipaten, Kertajati, Jatitujuh, Ligung, Sumberjaya, Panyingkiran, Palasah, Cigasong,
Sindangwangi, Banjaran, Cingambul, Kasokandel, Sindang, Malausma.
Geografi Jawa Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98261104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98261104',
            'Perjalanan Wisata di Kabupaten Tegal',
            NULL,
            '915.98261104 Perjalanan Wisata di Kabupaten Tegal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Margasari, Bumijawa, Bojong, Balapulang, Pagerbarang, Lebaksiu, Jatinegara, Kedungbanteng,"},{"type":"note","text":"Pangkah, Slawi, Adiwerna, Talang, Dukuhturi, Tarub, Kramat, Suradadi, Warureja, Dukuhwaru."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":80,"raw_title":"915.98261104 Perjalanan Wisata di Kabupaten Tegal"}]'::jsonb,
            80,
            'Begitu juga tempat wisata/pariwisata Margasari, Bumijawa, Bojong, Balapulang, Pagerbarang, Lebaksiu, Jatinegara, Kedungbanteng,
Pangkah, Slawi, Adiwerna, Talang, Dukuhturi, Tarub, Kramat, Suradadi, Warureja, Dukuhwaru.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98261204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98261204',
            'Perjalanan Wisata di Kota Tegal',
            NULL,
            '915.98261204 Perjalanan Wisata di Kota Tegal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982612' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tegal Barat, Tegal Timur, Tegal Selatan, Margadana."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":81,"raw_title":"915.98261204 Perjalanan Wisata di Kota Tegal"}]'::jsonb,
            81,
            'Begitu juga tempat wisata/pariwisata Tegal Barat, Tegal Timur, Tegal Selatan, Margadana.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98261304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98261304',
            'Perjalanan Wisata di Brebes',
            NULL,
            '915.98261304 Perjalanan Wisata di Brebes',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Salem, Bantarkawung, Bumiayu, Paguyangan, Sirampog, Tonjong, Jatibarang, Wanasari, Brebes,"},{"type":"note","text":"Songgom, Kersana, Losari, Tanjung, Bulakamba, Larangan, Ketanggungan, Banjarharjo."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":81,"raw_title":"915.98261304 Perjalanan Wisata di Brebes"}]'::jsonb,
            81,
            'Begitu juga tempat wisata/pariwisata Salem, Bantarkawung, Bumiayu, Paguyangan, Sirampog, Tonjong, Jatibarang, Wanasari, Brebes,
Songgom, Kersana, Losari, Tanjung, Bulakamba, Larangan, Ketanggungan, Banjarharjo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98261404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98261404',
            'Perjalanan Wisata di Pemalang',
            NULL,
            '915.98261404 Perjalanan Wisata di Pemalang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Moga, Pulosari, Belik, Watukumpul, Bodeh, Bantarbolang, Randudongkal, Pemalang, Taman,"},{"type":"note","text":"Petarukan, Ampelgading, Comal, Ulujami, Warungpring."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":81,"raw_title":"915.98261404 Perjalanan Wisata di Pemalang"}]'::jsonb,
            81,
            'Begitu juga tempat wisata/pariwisata Moga, Pulosari, Belik, Watukumpul, Bodeh, Bantarbolang, Randudongkal, Pemalang, Taman,
Petarukan, Ampelgading, Comal, Ulujami, Warungpring.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98262104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98262104',
            'Perjalanan Wisata di Banyumas',
            NULL,
            '915.98262104 Perjalanan Wisata di Banyumas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Lumbir, Wangon, Jatilawang, Rawalo, Kebasen, Kemranjen, Sumpiuh, Tambak, Somagede,"},{"type":"note","text":"Kalibagor, Banyumas, Purwojati, Ajibarang, Gumelar, Pekuncen, Cilongok, Karang Lewas, Sokaraja, Kembaran, Sumbang, Baturaden,"},{"type":"note","text":"Kedung Banteng, Purwokerto Selatan, Purwokerto Barat, Purwokerto Timur, Purwokerto Utara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":81,"raw_title":"915.98262104 Perjalanan Wisata di Banyumas"}]'::jsonb,
            81,
            'Begitu juga tempat wisata/pariwisata Lumbir, Wangon, Jatilawang, Rawalo, Kebasen, Kemranjen, Sumpiuh, Tambak, Somagede,
Kalibagor, Banyumas, Purwojati, Ajibarang, Gumelar, Pekuncen, Cilongok, Karang Lewas, Sokaraja, Kembaran, Sumbang, Baturaden,
Kedung Banteng, Purwokerto Selatan, Purwokerto Barat, Purwokerto Timur, Purwokerto Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98262204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98262204',
            'Perjalanan Wisata di Cilacap',
            NULL,
            '915.98262204 Perjalanan Wisata di Cilacap',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kedungreja, Kesugihan, Adipala, Binangun, Nusawungu, Kroya, Maos, Jeruklegi, Kawunganten,"},{"type":"note","text":"Gandrungmangu, Sidareja, Karangpucung, Cimanggu, Majenang, Wanareja, Dayeuhluhur, Sampang, Cipari, Patimuan, Bantarsari,"},{"type":"note","text":"Cilacap Selatan, Cilacap Tengah, Cilacap Utara, Kampung Laut."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":81,"raw_title":"915.98262204 Perjalanan Wisata di Cilacap"}]'::jsonb,
            81,
            'Begitu juga tempat wisata/pariwisata Kedungreja, Kesugihan, Adipala, Binangun, Nusawungu, Kroya, Maos, Jeruklegi, Kawunganten,
Gandrungmangu, Sidareja, Karangpucung, Cimanggu, Majenang, Wanareja, Dayeuhluhur, Sampang, Cipari, Patimuan, Bantarsari,
Cilacap Selatan, Cilacap Tengah, Cilacap Utara, Kampung Laut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98262304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98262304',
            'Perjalanan Wisata di Purbalingga',
            NULL,
            '915.98262304 Perjalanan Wisata di Purbalingga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kemangkon, Bukateja, Kejobong, Kaligondang, Purbalingga, Kalimanah,Kutasari, Mrebet,"},{"type":"note","text":"Bobotsari, Karangreja, Karanganyar, Karangmoncol, Rembang, Bojongsari, Padamara, Pengadegan, Karangjambu, Kertanegara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":81,"raw_title":"915.98262304 Perjalanan Wisata di Purbalingga"}]'::jsonb,
            81,
            'Begitu juga tempat wisata/pariwisata Kemangkon, Bukateja, Kejobong, Kaligondang, Purbalingga, Kalimanah,Kutasari, Mrebet,
Bobotsari, Karangreja, Karanganyar, Karangmoncol, Rembang, Bojongsari, Padamara, Pengadegan, Karangjambu, Kertanegara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98263104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98263104',
            'Perjalanan Wisata di Batang',
            NULL,
            '915.98263104 Perjalanan Wisata di Batang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wonotunggal, Bandar, Blado, Reban, Bawang, Tersono, Gringsing, Limpung, Subah, Tulis, Batang,"},{"type":"note","text":"Warungasem, Kandeman, Pencalungan, Banyuputih."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":82,"raw_title":"915.98263104 Perjalanan Wisata di Batang"}]'::jsonb,
            82,
            'Begitu juga tempat wisata/pariwisata Wonotunggal, Bandar, Blado, Reban, Bawang, Tersono, Gringsing, Limpung, Subah, Tulis, Batang,
Warungasem, Kandeman, Pencalungan, Banyuputih.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98263204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98263204',
            'Perjalanan Wisata di Kabupaten Pekalongan',
            NULL,
            '915.98263204 Perjalanan Wisata di Kabupaten Pekalongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kandangserang, Paninggaran, Lebakbarang, Petungkriyono, Talun, Doro, Karanganyar, Kajen,"},{"type":"note","text":"Kesesi, Sragi, Bojong, Wonopringgo, Kedungwuni, Buaran, Tirto, Wiradesa, Siwalan, Karangdadap, Wonokerto."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":82,"raw_title":"915.98263204 Perjalanan Wisata di Kabupaten Pekalongan"}]'::jsonb,
            82,
            'Begitu juga tempat wisata/pariwisata Kandangserang, Paninggaran, Lebakbarang, Petungkriyono, Talun, Doro, Karanganyar, Kajen,
Kesesi, Sragi, Bojong, Wonopringgo, Kedungwuni, Buaran, Tirto, Wiradesa, Siwalan, Karangdadap, Wonokerto.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98263304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98263304',
            'Perjalanan Wisata di Kota Pekalongan',
            NULL,
            '915.98263304 Perjalanan Wisata di Kota Pekalongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pekalongan Barat, Pekalongan Timur, Pekalongan Utara, Pekalongan Selatan."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":82,"raw_title":"915.98263304 Perjalanan Wisata di Kota Pekalongan"}]'::jsonb,
            82,
            'Begitu juga tempat wisata/pariwisata Pekalongan Barat, Pekalongan Timur, Pekalongan Utara, Pekalongan Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98263404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98263404',
            'Perjalanan Wisata di Kendal',
            NULL,
            '915.98263404 Perjalanan Wisata di Kendal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982634' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Plantungan, Pageruyung, Sukorejo, Patean, Singorojo, Limbangan, Boja, Kaliwungu, Brangsong,"},{"type":"note","text":"Pegandon, Gemuh, Weleri, Cepiring, Patebon, Kendal, Rowosari, Kangkung, Ringinarum, Ngampel, Kaliwungu Selatan."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":82,"raw_title":"915.98263404 Perjalanan Wisata di Kendal"}]'::jsonb,
            82,
            'Begitu juga tempat wisata/pariwisata Plantungan, Pageruyung, Sukorejo, Patean, Singorojo, Limbangan, Boja, Kaliwungu, Brangsong,
Pegandon, Gemuh, Weleri, Cepiring, Patebon, Kendal, Rowosari, Kangkung, Ringinarum, Ngampel, Kaliwungu Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98263504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98263504',
            'Perjalanan Wisata di Banjarnegara',
            NULL,
            '915.98263504 Perjalanan Wisata di Banjarnegara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Susukan, Purworejo Klampok, Mandiraja, Purwonegoro, Bawang, Banjarnegara, Sigaluh,"},{"type":"note","text":"Madukara, Banjarmangu, Wanadadi, Rakit, Punggelan, Karangkobar, Pagentan, Pejawaran, Batur, Wanayasa, Kalibening,"},{"type":"note","text":"Pandanarum, Pagedongan."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":82,"raw_title":"915.98263504 Perjalanan Wisata di Banjarnegara"}]'::jsonb,
            82,
            'Begitu juga tempat wisata/pariwisata Susukan, Purworejo Klampok, Mandiraja, Purwonegoro, Bawang, Banjarnegara, Sigaluh,
Madukara, Banjarmangu, Wanadadi, Rakit, Punggelan, Karangkobar, Pagentan, Pejawaran, Batur, Wanayasa, Kalibening,
Pandanarum, Pagedongan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98264104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98264104',
            'Perjalanan Wisata di Purworejo',
            NULL,
            '915.98264104 Perjalanan Wisata di Purworejo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982641' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Grabag, Ngombol, Purwodadi, Bagelen, Kaligesing, Purworejo, Banyu Urip, Bayan, Kutoarjo,"},{"type":"note","text":"Butuh, Pituruh, Kemiri, Bruno, Gebang, Loano, Bener."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":83,"raw_title":"915.98264104 Perjalanan Wisata di Purworejo"}]'::jsonb,
            83,
            'Begitu juga tempat wisata/pariwisata Grabag, Ngombol, Purwodadi, Bagelen, Kaligesing, Purworejo, Banyu Urip, Bayan, Kutoarjo,
Butuh, Pituruh, Kemiri, Bruno, Gebang, Loano, Bener.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98264204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98264204',
            'Perjalanan Wisata di Kebumen',
            NULL,
            '915.98264204 Perjalanan Wisata di Kebumen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982642' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Ayah, Buayan, Puring, Petanahan, Klirong, Buluspesantren, Ambal, Mirit, Prembun, Kutowinangun,"},{"type":"note","text":"Alian, Kebumen, Pejagoan, Sruweng, Adimulyo, Kuwarasan, Rowokele, Sempor, Gombong, Karanganyar, Karanggayam, Sadang,"},{"type":"note","text":"Bonorowo, Padureso, Poncowarno, Karangsambung."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":83,"raw_title":"915.98264204 Perjalanan Wisata di Kebumen"}]'::jsonb,
            83,
            'Begitu juga tempat wisata/pariwisata Ayah, Buayan, Puring, Petanahan, Klirong, Buluspesantren, Ambal, Mirit, Prembun, Kutowinangun,
Alian, Kebumen, Pejagoan, Sruweng, Adimulyo, Kuwarasan, Rowokele, Sempor, Gombong, Karanganyar, Karanggayam, Sadang,
Bonorowo, Padureso, Poncowarno, Karangsambung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98264304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98264304',
            'Perjalanan Wisata di Wonosobo',
            NULL,
            '915.98264304 Perjalanan Wisata di Wonosobo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982643' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Wadaslintang, Kepil, Sapuran, Kaliwiro, Leksono, Selomerto, Kalikajar, Kertek, Wonosobo,"},{"type":"note","text":"Watumalang, Mojotengah, Garung, Kejajar, Sukoharjo, Kalibawang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":83,"raw_title":"915.98264304 Perjalanan Wisata di Wonosobo"}]'::jsonb,
            83,
            'Begitu juga tempat wisata/pariwisata Wadaslintang, Kepil, Sapuran, Kaliwiro, Leksono, Selomerto, Kalikajar, Kertek, Wonosobo,
Watumalang, Mojotengah, Garung, Kejajar, Sukoharjo, Kalibawang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98264404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98264404',
            'Perjalanan Wisata di Kabupaten Magelang',
            NULL,
            '915.98264404 Perjalanan Wisata di Kabupaten Magelang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982644' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Salaman, Borobudur, Ngluwar, Salam, Srumbung, Dukun, Sawangan, Muntilan, Mungkid,"},{"type":"note","text":"Mertoyudan, Tempuran, Kajoran, Kaliangkrik, Bandongan, Candimulyo, Pakis, Ngablak, Grabag, Tegalrejo, Secang, Windusari."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":83,"raw_title":"915.98264404 Perjalanan Wisata di Kabupaten Magelang"}]'::jsonb,
            83,
            'Begitu juga tempat wisata/pariwisata Salaman, Borobudur, Ngluwar, Salam, Srumbung, Dukun, Sawangan, Muntilan, Mungkid,
Mertoyudan, Tempuran, Kajoran, Kaliangkrik, Bandongan, Candimulyo, Pakis, Ngablak, Grabag, Tegalrejo, Secang, Windusari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98264504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98264504',
            'Perjalanan Wisata di Kota Magelang',
            NULL,
            '915.98264504 Perjalanan Wisata di Kota Magelang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982645' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Magelang Selatan, Magelang Utara, Magelang Tengah."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":83,"raw_title":"915.98264504 Perjalanan Wisata di Kota Magelang"}]'::jsonb,
            83,
            'Begitu juga tempat wisata/pariwisata Magelang Selatan, Magelang Utara, Magelang Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98265104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98265104',
            'Perjalanan Wisata di Kabupaten Semarang',
            NULL,
            '915.98265104 Perjalanan Wisata di Kabupaten Semarang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Getasan, Tengaran, Susukan, Suruh, Pabelan, Tuntang, Banyubiru, Jambu, Sumowono,"},{"type":"note","text":"Ambarawa, Bawen, Bringin, Bergas, Pringapus, Bancak, aliwungu,Ungaran Barat, Ungaran Timur, Bandungan."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":83,"raw_title":"915.98265104 Perjalanan Wisata di Kabupaten Semarang"}]'::jsonb,
            83,
            'Begitu juga tempat wisata/pariwisata Getasan, Tengaran, Susukan, Suruh, Pabelan, Tuntang, Banyubiru, Jambu, Sumowono,
Ambarawa, Bawen, Bringin, Bergas, Pringapus, Bancak, aliwungu,Ungaran Barat, Ungaran Timur, Bandungan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98265204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98265204',
            'Perjalanan Wisata di Kota Semarang',
            NULL,
            '915.98265204 Perjalanan Wisata di Kota Semarang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982652' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Semarang Tengah, Semarang Utara, Semarang Timur, Gayam Sari, Genuk, Pedurungan,"},{"type":"note","text":"Semarang Selatan, Candisari, Gajah Mungkur, Tembalang, Banyumanik, Gunungpati, Semarang Barat, Mijen, Ngaliyan, Tugu."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":84,"raw_title":"915.98265204 Perjalanan Wisata di Kota Semarang"}]'::jsonb,
            84,
            'Begitu juga tempat wisata/pariwisata Semarang Tengah, Semarang Utara, Semarang Timur, Gayam Sari, Genuk, Pedurungan,
Semarang Selatan, Candisari, Gajah Mungkur, Tembalang, Banyumanik, Gunungpati, Semarang Barat, Mijen, Ngaliyan, Tugu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98265304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98265304',
            'Perjalanan Wisata di Salatiga',
            NULL,
            '915.98265304 Perjalanan Wisata di Salatiga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982653' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sidorejo, Tingkir, Argomulyo, Sidomukti."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":84,"raw_title":"915.98265304 Perjalanan Wisata di Salatiga"}]'::jsonb,
            84,
            'Begitu juga tempat wisata/pariwisata Sidorejo, Tingkir, Argomulyo, Sidomukti.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98265404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98265404',
            'Perjalanan Wisata di Temanggung',
            NULL,
            '915.98265404 Perjalanan Wisata di Temanggung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982654' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Bulu, Tembarak, Temanggung, Pringsurat, Kaloran, Kandangan, Kedu, Parakan, Ngadirejo, Jumo,"},{"type":"note","text":"Tretep, Candiroto, Kranggan, Tlogomulyo, Selopampang, Bansari, Kledung, Bejen, Wonoboyo, Gemawang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":84,"raw_title":"915.98265404 Perjalanan Wisata di Temanggung"}]'::jsonb,
            84,
            'Begitu juga tempat wisata/pariwisata Bulu, Tembarak, Temanggung, Pringsurat, Kaloran, Kandangan, Kedu, Parakan, Ngadirejo, Jumo,
Tretep, Candiroto, Kranggan, Tlogomulyo, Selopampang, Bansari, Kledung, Bejen, Wonoboyo, Gemawang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98266104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98266104',
            'Perjalanan Wisata di Kudus',
            NULL,
            '915.98266104 Perjalanan Wisata di Kudus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982661' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kaliwungu, Kudus, Jati, Undaan, Mejobo, Jekulo, Bae, Gebog, Dawe."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":84,"raw_title":"915.98266104 Perjalanan Wisata di Kudus"}]'::jsonb,
            84,
            'Begitu juga tempat wisata/pariwisata Kaliwungu, Kudus, Jati, Undaan, Mejobo, Jekulo, Bae, Gebog, Dawe.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98266204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98266204',
            'Perjalanan Wisata di Demak',
            NULL,
            '915.98266204 Perjalanan Wisata di Demak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982662' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Mranggen, Karangawen, Guntur, Sayung, Karangtengah, Wonosalam, Dempet, Gajah,"},{"type":"note","text":"Karanganyar, Mijen, Demak, Bonang, Wedung, Kebonagung."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":84,"raw_title":"915.98266204 Perjalanan Wisata di Demak"}]'::jsonb,
            84,
            'Begitu juga tempat wisata/pariwisata Mranggen, Karangawen, Guntur, Sayung, Karangtengah, Wonosalam, Dempet, Gajah,
Karanganyar, Mijen, Demak, Bonang, Wedung, Kebonagung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98266304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98266304',
            'Perjalanan Wisata di Jepara',
            NULL,
            '915.98266304 Perjalanan Wisata di Jepara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982663' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kedung, Pecangaan, Welahan, Mayong, Batealit, Jepara, Mlonggo, Bangsri, Keling, Karimun"},{"type":"note","text":"Jawa, Tahunan, Nalumsari, Kalinyamatan, Kembang, Pakis Aji, Donorojo."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":84,"raw_title":"915.98266304 Perjalanan Wisata di Jepara"}]'::jsonb,
            84,
            'Begitu juga tempat wisata/pariwisata Kedung, Pecangaan, Welahan, Mayong, Batealit, Jepara, Mlonggo, Bangsri, Keling, Karimun
Jawa, Tahunan, Nalumsari, Kalinyamatan, Kembang, Pakis Aji, Donorojo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98266404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98266404',
            'Perjalanan Wisata di Pati',
            NULL,
            '915.98266404 Perjalanan Wisata di Pati',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982664' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sukolilo, Kayen, Tambakromo, Winong, Pucakwangi, Jaken, Batangan, Juwana, Jakenan, Pati,"},{"type":"note","text":"Gabus, Margorejo, Gembong, Tlogowungu, Wedarijaksa, Margoyoso, Gunungwungkal, Cluwak, Tayu, Dukuhseti, Trangkil."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":84,"raw_title":"915.98266404 Perjalanan Wisata di Pati"}]'::jsonb,
            84,
            'Begitu juga tempat wisata/pariwisata Sukolilo, Kayen, Tambakromo, Winong, Pucakwangi, Jaken, Batangan, Juwana, Jakenan, Pati,
Gabus, Margorejo, Gembong, Tlogowungu, Wedarijaksa, Margoyoso, Gunungwungkal, Cluwak, Tayu, Dukuhseti, Trangkil.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98267104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98267104',
            'Perjalanan Wisata di Blora',
            NULL,
            '915.98267104 Perjalanan Wisata di Blora',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982671' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Jati, Randublatung, Kradenan, KedungTuban, Cepu, Sambong, Jiken, Jepon, Blora, Tunjungan,"},{"type":"note","text":"Banjarejo, Ngawen, Kunduran, Todanan, Bogorejo, Japah."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":85,"raw_title":"915.98267104 Perjalanan Wisata di Blora"}]'::jsonb,
            85,
            'Begitu juga tempat wisata/pariwisata Jati, Randublatung, Kradenan, KedungTuban, Cepu, Sambong, Jiken, Jepon, Blora, Tunjungan,
Banjarejo, Ngawen, Kunduran, Todanan, Bogorejo, Japah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98267204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98267204',
            'Perjalanan Wisata di Grobogan',
            NULL,
            '915.98267204 Perjalanan Wisata di Grobogan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982672' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kedungjati, Karangrayung, Penawangan, Toroh, Geyer, Pulokulon, Kradenan, Gabus, Ngaringan,"},{"type":"note","text":"Wirosari, Tawangharjo, Grobogan, Purwodadi, Brati, Klambu, Godong, Gubug, Tegowanu, Tanggungharjo."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":85,"raw_title":"915.98267204 Perjalanan Wisata di Grobogan"}]'::jsonb,
            85,
            'Begitu juga tempat wisata/pariwisata Kedungjati, Karangrayung, Penawangan, Toroh, Geyer, Pulokulon, Kradenan, Gabus, Ngaringan,
Wirosari, Tawangharjo, Grobogan, Purwodadi, Brati, Klambu, Godong, Gubug, Tegowanu, Tanggungharjo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98267304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98267304',
            'Perjalanan Wisata di Rembang',
            NULL,
            '915.98267304 Perjalanan Wisata di Rembang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982673' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Sumber, Bulu, Gunem, Sale, Sarang, Sedan, Pamotan, Sulang, Kaliori, Rembang, Pancur, Kragan,"},{"type":"note","text":"Sluke, Lasem."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":85,"raw_title":"915.98267304 Perjalanan Wisata di Rembang"}]'::jsonb,
            85,
            'Begitu juga tempat wisata/pariwisata Sumber, Bulu, Gunem, Sale, Sarang, Sedan, Pamotan, Sulang, Kaliori, Rembang, Pancur, Kragan,
Sluke, Lasem.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98268104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98268104',
            'Perjalanan Wisata di Sragen',
            NULL,
            '915.98268104 Perjalanan Wisata di Sragen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kalijambe, Plupuh, Masaran, Kedawung, Sambirejo, Gondang, Sambungmacan, Ngrampal,"},{"type":"note","text":"Karangmalang, Sragen, Sidoharjo, Tanon, Gemolong, Miri, Sumberlawang, Mondokan, Sukodono, Gesi, Tangen, Jenar."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":85,"raw_title":"915.98268104 Perjalanan Wisata di Sragen"}]'::jsonb,
            85,
            'Begitu juga tempat wisata/pariwisata Kalijambe, Plupuh, Masaran, Kedawung, Sambirejo, Gondang, Sambungmacan, Ngrampal,
Karangmalang, Sragen, Sidoharjo, Tanon, Gemolong, Miri, Sumberlawang, Mondokan, Sukodono, Gesi, Tangen, Jenar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98268204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98268204',
            'Perjalanan Wisata di Karanganyar',
            NULL,
            '915.98268204 Perjalanan Wisata di Karanganyar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982682' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Jatipuro, Jatiyoso, Jumapolo, Jumantono, Matesih, Tawangmangu, Ngargoyoso, Karangpandan,"},{"type":"note","text":"Karanganyar, Tasikmadu, Jaten, Colomadu, Gondangrejo, Kebakkramat, Mojogedang, Kerjo, Jenawi."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":85,"raw_title":"915.98268204 Perjalanan Wisata di Karanganyar"}]'::jsonb,
            85,
            'Begitu juga tempat wisata/pariwisata Jatipuro, Jatiyoso, Jumapolo, Jumantono, Matesih, Tawangmangu, Ngargoyoso, Karangpandan,
Karanganyar, Tasikmadu, Jaten, Colomadu, Gondangrejo, Kebakkramat, Mojogedang, Kerjo, Jenawi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98268304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98268304',
            'Perjalanan Wisata di Boyolali',
            NULL,
            '915.98268304 Perjalanan Wisata di Boyolali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982683' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Selo, Ampel, Cepogo, Musuk, Boyolali, Mojosongo, Teras, Sawit, Banyudono, Sambi, Ngemplak,"},{"type":"note","text":"Nogosari, Simo, Karanggede, Klego, Andong, Kemusu, Wonosegoro, Juwangi."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":85,"raw_title":"915.98268304 Perjalanan Wisata di Boyolali"}]'::jsonb,
            85,
            'Begitu juga tempat wisata/pariwisata Selo, Ampel, Cepogo, Musuk, Boyolali, Mojosongo, Teras, Sawit, Banyudono, Sambi, Ngemplak,
Nogosari, Simo, Karanggede, Klego, Andong, Kemusu, Wonosegoro, Juwangi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98269104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98269104',
            'Perjalanan Wisata di Surakarta, Perjalanan Wisata di Solo',
            NULL,
            '915.98269104 Perjalanan Wisata di Surakarta, Perjalanan Wisata di Solo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982691' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Laweyan, Serengan, Pasar Kliwon, Jebres, Banjarsari."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":86,"raw_title":"915.98269104 Perjalanan Wisata di Surakarta, Perjalanan Wisata di Solo"}]'::jsonb,
            86,
            'Begitu juga tempat wisata/pariwisata Laweyan, Serengan, Pasar Kliwon, Jebres, Banjarsari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98269204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98269204',
            'Perjalanan Wisata di Klaten',
            NULL,
            '915.98269204 Perjalanan Wisata di Klaten',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982692' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Prambanan, Gantiwarno, Wedi, Bayat, Cawas, Trucuk, Kebonarum, Jogonalan, Manisrenggo,"},{"type":"note","text":"Karangnongko, Ceper, Pedan, Karangdowo, Juwiring, Wonosari, Delanggu, Polanharjo, Karanganom, Tulung, Jatinom, Kemalang,"},{"type":"note","text":"Ngawen, Kalikotes, Klaten Utara, Klaten Tengah, Klaten Selatan."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":86,"raw_title":"915.98269204 Perjalanan Wisata di Klaten"}]'::jsonb,
            86,
            'Begitu juga tempat wisata/pariwisata Prambanan, Gantiwarno, Wedi, Bayat, Cawas, Trucuk, Kebonarum, Jogonalan, Manisrenggo,
Karangnongko, Ceper, Pedan, Karangdowo, Juwiring, Wonosari, Delanggu, Polanharjo, Karanganom, Tulung, Jatinom, Kemalang,
Ngawen, Kalikotes, Klaten Utara, Klaten Tengah, Klaten Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98269304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98269304',
            'Perjalanan Wisata di Wonogiri',
            NULL,
            '915.98269304 Perjalanan Wisata di Wonogiri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982693' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Pracimantoro, Giritontro, Giriwoyo, Batuwarno, Tirtomoyo, Nguntoronadi, Baturetno, Eromoko,"},{"type":"note","text":"Wuryantoro, Manyaran, Selogiri, Wonogiri, Ngadirojo, Sidoarjo, Jatiroto, Kismantoro, Purwantoro, Bulukerto, Slogohimo, Jatisrono,"},{"type":"note","text":"Jatipurno, Girimarto, Karangtengah, Paranggupito, Puhpelem, Pracimantoro."},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tlanakan, Pademawu, Galis, Pamekasan, Proppo, Palenga\"an, Pegantenan, Larangan, Pakong,"},{"type":"note","text":"Waru, Batumarmar, Kadur, Pasean"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":86,"raw_title":"915.98269304 Perjalanan Wisata di Wonogiri"},{"file":"Kelas 915.98.pdf","page":102,"raw_title":"915.98269304 Perjalanan Wisata di Pamekasan"}]'::jsonb,
            86,
            'Begitu juga tempat wisata/pariwisata Pracimantoro, Giritontro, Giriwoyo, Batuwarno, Tirtomoyo, Nguntoronadi, Baturetno, Eromoko,
Wuryantoro, Manyaran, Selogiri, Wonogiri, Ngadirojo, Sidoarjo, Jatiroto, Kismantoro, Purwantoro, Bulukerto, Slogohimo, Jatisrono,
Jatipurno, Girimarto, Karangtengah, Paranggupito, Puhpelem, Pracimantoro.
Begitu juga tempat wisata/pariwisata Tlanakan, Pademawu, Galis, Pamekasan, Proppo, Palenga"an, Pegantenan, Larangan, Pakong,
Waru, Batumarmar, Kadur, Pasean'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98269404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98269404',
            'Perjalanan Wisata di Sukoharjo',
            NULL,
            '915.98269404 Perjalanan Wisata di Sukoharjo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982694' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Weru, Bulu, Tawangsari, Sukoharjo, Nguter, Bendosari, Polokarto, Mojolaban, Grogol, Baki, Gatak,"},{"type":"note","text":"Kartasura."},{"type":"note","text":"Geografi Yogyakarta"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Kota Sumenep, Kalianget, Manding, Talango, Bluto, Saronggi, Lenteng, Gili Ginting, Guluk- Guluk,"},{"type":"note","text":"Ganding, Pragaan, Ambunten, Pasongsongan, Dasuk, Rubaru, Batang Batang, Batu Putih, Dungkek, Gapura, Gayam, Nonggunong,"},{"type":"note","text":"Ra\"as, Masalembu, Arjasa, Sapeken, Batuan, Kangayan"},{"type":"note","text":"Geografi dan Perjalanan Wisata di Kalimantan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":86,"raw_title":"915.98269404 Perjalanan Wisata di Sukoharjo"},{"file":"Kelas 915.98.pdf","page":102,"raw_title":"915.98269404 Perjalanan Wisata di Sumenep"}]'::jsonb,
            86,
            'Begitu juga tempat wisata/pariwisata Weru, Bulu, Tawangsari, Sukoharjo, Nguter, Bendosari, Polokarto, Mojolaban, Grogol, Baki, Gatak,
Kartasura.
Geografi Yogyakarta
Begitu juga tempat wisata/pariwisata Kota Sumenep, Kalianget, Manding, Talango, Bluto, Saronggi, Lenteng, Gili Ginting, Guluk- Guluk,
Ganding, Pragaan, Ambunten, Pasongsongan, Dasuk, Rubaru, Batang Batang, Batu Putih, Dungkek, Gapura, Gayam, Nonggunong,
Ra"as, Masalembu, Arjasa, Sapeken, Batuan, Kangayan
Geografi dan Perjalanan Wisata di Kalimantan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98281104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98281104',
            'Perjalanan Wisata di Ponorogo',
            NULL,
            '915.98281104 Perjalanan Wisata di Ponorogo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Slahung, Ngrayun, Bungkal, Sambit, Sawoo, Sooko, Pulung, Mlarak, Jetis, Siman, Balong,"},{"type":"note","text":"Kauman, Badegan, Sampung, Sukorejo, Babadan, Ponorogo, Jenangan, Ngebel, Jambon, Pudak"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":95,"raw_title":"915.98281104 Perjalanan Wisata di Ponorogo"}]'::jsonb,
            95,
            'Begitu juga tempat wisata/pariwisata Slahung, Ngrayun, Bungkal, Sambit, Sawoo, Sooko, Pulung, Mlarak, Jetis, Siman, Balong,
Kauman, Badegan, Sampung, Sukorejo, Babadan, Ponorogo, Jenangan, Ngebel, Jambon, Pudak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98281204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98281204',
            'Perjalanan Wisata di Pacitan',
            NULL,
            '915.98281204 Perjalanan Wisata di Pacitan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Donorojo, Pringkuku, Punung, Pacitan, Kebonagung, Arjosari, Nawangan, Bandar, Tegalombo,"},{"type":"note","text":"Tulakan, Ngadirojo, Sudimoro"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":95,"raw_title":"915.98281204 Perjalanan Wisata di Pacitan"}]'::jsonb,
            95,
            'Begitu juga tempat wisata/pariwisata Donorojo, Pringkuku, Punung, Pacitan, Kebonagung, Arjosari, Nawangan, Bandar, Tegalombo,
Tulakan, Ngadirojo, Sudimoro'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98281304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98281304',
            'Perjalanan Wisata di Trenggalek',
            NULL,
            '915.98281304 Perjalanan Wisata di Trenggalek',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Panggul, Munjungan, Pule, Dongko, Tugu, Karangan, Kampak, Watulimo, Bendungan, Gandusari,"},{"type":"note","text":"Trenggalek, Pogalan, Durenan, Suruh"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":96,"raw_title":"915.98281304 Perjalanan Wisata di Trenggalek"}]'::jsonb,
            96,
            'Begitu juga tempat wisata/pariwisata Panggul, Munjungan, Pule, Dongko, Tugu, Karangan, Kampak, Watulimo, Bendungan, Gandusari,
Trenggalek, Pogalan, Durenan, Suruh'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98281404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98281404',
            'Perjalanan Wisata di Tulungagung',
            NULL,
            '915.98281404 Perjalanan Wisata di Tulungagung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Tulungagung, Boyolangu, Kedungwaru, Ngantru, Kauman, Pagerwojo, Sendang, Karangrejo,"},{"type":"note","text":"Gondang, Sumbergempol, Ngunut, Pucanglaban, Rejotangan, Kalidawir, Besuki, Campurdarat, Bandung, Pakel, Tanggunggunung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":96,"raw_title":"915.98281404 Perjalanan Wisata di Tulungagung"}]'::jsonb,
            96,
            'Begitu juga tempat wisata/pariwisata Tulungagung, Boyolangu, Kedungwaru, Ngantru, Kauman, Pagerwojo, Sendang, Karangrejo,
Gondang, Sumbergempol, Ngunut, Pucanglaban, Rejotangan, Kalidawir, Besuki, Campurdarat, Bandung, Pakel, Tanggunggunung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98282104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98282104',
            'Perjalanan Wisata di Kabupaten Malang',
            NULL,
            '915.98282104 Perjalanan Wisata di Kabupaten Malang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982821' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Donomulyo, Pagak, Bantur, Sumbermanjing Wetan, Dampit, Ampelgading, Poncokusumo, Wajak,"},{"type":"note","text":"Turen, Gondanglegi, Kalipare, Sumberpucung, Kepanjen, Bululawang, Tajinan, Tumpang, Jabung, Pakis, Pakisaji, Ngajung, Wagir, Dau,"},{"type":"note","text":"Karang Ploso, Singosari, Lawang, Pujon, Ngantang, Kasembon, Gedangan, Tirtoyudo, Kromengan, Wonosari, Pagelaran"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":96,"raw_title":"915.98282104 Perjalanan Wisata di Kabupaten Malang"}]'::jsonb,
            96,
            'Begitu juga tempat wisata/pariwisata Donomulyo, Pagak, Bantur, Sumbermanjing Wetan, Dampit, Ampelgading, Poncokusumo, Wajak,
Turen, Gondanglegi, Kalipare, Sumberpucung, Kepanjen, Bululawang, Tajinan, Tumpang, Jabung, Pakis, Pakisaji, Ngajung, Wagir, Dau,
Karang Ploso, Singosari, Lawang, Pujon, Ngantang, Kasembon, Gedangan, Tirtoyudo, Kromengan, Wonosari, Pagelaran'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98282204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98282204',
            'Perjalanan Wisata di Kota Malang',
            NULL,
            '915.98282204 Perjalanan Wisata di Kota Malang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga tempat wisata/pariwisata Blimbing, Klojen, Kedungkandang, Sukun, Lowokwaru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":96,"raw_title":"915.98282204 Perjalanan Wisata di Kota Malang"}]'::jsonb,
            96,
            'Begitu juga tempat wisata/pariwisata Blimbing, Klojen, Kedungkandang, Sukun, Lowokwaru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [915.98128104 … 915.98282204] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
