-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [912.5981236 … 912.5982671] (Bagian 08 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981236'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981236',
            'Peta Batu Bara, Atlas Batu Bara',
            NULL,
            '912.5981236 Peta Batu Bara, Atlas Batu Bara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Medang Deras, Sei Suka, Air Putih, Lima Puluh, Talawi, Tanjung Tiram, Sei Balai."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":7,"raw_title":"912.5981236 Peta Batu Bara, Atlas Batu Bara"}]'::jsonb,
            7,
            'Begitu juga peta/atlas Medang Deras, Sei Suka, Air Putih, Lima Puluh, Talawi, Tanjung Tiram, Sei Balai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981241',
            'Peta Tapanuli Tengah, Atlas Tapanuli Tengah',
            NULL,
            '912.5981241 Peta Tapanuli Tengah, Atlas Tapanuli Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Barus, Sorkam, Pandan, Pinangsori, Manduamas, Kolang, Tapian Nauli, Sibabangun, Sosor Gadong, Sorkam"},{"type":"note","text":"Barat, Sirandorung, Andam Dewi, Sitahuis, Tukka, Badiri, Pasaribu Tobing, Barus Utara, Suka Bangun, Lumut, Sarudik."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":7,"raw_title":"912.5981241 Peta Tapanuli Tengah, Atlas Tapanuli Tengah"}]'::jsonb,
            7,
            'Begitu juga peta/atlas Barus, Sorkam, Pandan, Pinangsori, Manduamas, Kolang, Tapian Nauli, Sibabangun, Sosor Gadong, Sorkam
Barat, Sirandorung, Andam Dewi, Sitahuis, Tukka, Badiri, Pasaribu Tobing, Barus Utara, Suka Bangun, Lumut, Sarudik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981242',
            'Peta Tapanuli Utara, Atlas Tapanuli Utara',
            NULL,
            '912.5981242 Peta Tapanuli Utara, Atlas Tapanuli Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tarutung, Siatas Barita, Adian Koting, Sipoholon, Pahae Julu, Pahae Jae, Simangumban, Purba Tua, Siborong-"},{"type":"note","text":"Borong, Pagaran, Parmonangan, Sipahutar, Pangaribuan, Garoga, Muara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":7,"raw_title":"912.5981242 Peta Tapanuli Utara, Atlas Tapanuli Utara"}]'::jsonb,
            7,
            'Begitu juga peta/atlas Tarutung, Siatas Barita, Adian Koting, Sipoholon, Pahae Julu, Pahae Jae, Simangumban, Purba Tua, Siborong-
Borong, Pagaran, Parmonangan, Sipahutar, Pangaribuan, Garoga, Muara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981243',
            'Peta Tapanuli Selatan, Atlas Tapanuli Selatan',
            NULL,
            '912.5981243 Peta Tapanuli Selatan, Atlas Tapanuli Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Angkola Barat, Batang Toru, Angkola Timur, Sipirok, Saipar Dolok Hole, Angkola Selatan, Batang Angkola,"},{"type":"note","text":"Arse,Marancar, Sayur Matinggi, Aek Bilah, Muara Batang Toru, Tano Tombangan Angkola, Angkola Sangkunur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":8,"raw_title":"912.5981243 Peta Tapanuli Selatan, Atlas Tapanuli Selatan"}]'::jsonb,
            8,
            'Begitu juga peta/atlas Angkola Barat, Batang Toru, Angkola Timur, Sipirok, Saipar Dolok Hole, Angkola Selatan, Batang Angkola,
Arse,Marancar, Sayur Matinggi, Aek Bilah, Muara Batang Toru, Tano Tombangan Angkola, Angkola Sangkunur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981244'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981244',
            'Peta Mandailing Natal, Atlas Mandailing Natal',
            NULL,
            '912.5981244 Peta Mandailing Natal, Atlas Mandailing Natal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Panyabungan Kota, Panyabungan Utara, Panyabungan Timur, Panyabungan Selatan, Panyabungan Barat,"},{"type":"note","text":"Siabu, Bukit Malintang, Kotanopan, Lembah Sorik Marapi, Tambangan, Ulu Pungkut, Muara Sipongi, Batang Natal, Lingga Bayu,"},{"type":"note","text":"Batahan, Natal, Muara Batang Gadis, Ranto Baek, Huta Bargot, Puncak Sorik Marapi, Pakantan, Sinunukan, Naga Juang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":8,"raw_title":"912.5981244 Peta Mandailing Natal, Atlas Mandailing Natal"}]'::jsonb,
            8,
            'Begitu juga peta/atlas Panyabungan Kota, Panyabungan Utara, Panyabungan Timur, Panyabungan Selatan, Panyabungan Barat,
Siabu, Bukit Malintang, Kotanopan, Lembah Sorik Marapi, Tambangan, Ulu Pungkut, Muara Sipongi, Batang Natal, Lingga Bayu,
Batahan, Natal, Muara Batang Gadis, Ranto Baek, Huta Bargot, Puncak Sorik Marapi, Pakantan, Sinunukan, Naga Juang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981245'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981245',
            'Peta Sibolga, Atlas Sibolga',
            NULL,
            '912.5981245 Peta Sibolga, Atlas Sibolga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sibolga Utara, Sibolga Kota, Sibolga Selatan, Sibolga Sambas."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":8,"raw_title":"912.5981245 Peta Sibolga, Atlas Sibolga"}]'::jsonb,
            8,
            'Begitu juga peta/atlas Sibolga Utara, Sibolga Kota, Sibolga Selatan, Sibolga Sambas.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981246'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981246',
            'Peta Humbang Hasundutan, Atlas Humbang Hasundutan',
            NULL,
            '912.5981246 Peta Humbang Hasundutan, Atlas Humbang Hasundutan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Parlilitan, Pollung, Baktiraja, Paranginan, Lintong Nihuta, Dolok Sanggul, Sijamapolang, Onan Ganjang, Pakkat,"},{"type":"note","text":"Tarabintang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":8,"raw_title":"912.5981246 Peta Humbang Hasundutan, Atlas Humbang Hasundutan"}]'::jsonb,
            8,
            'Begitu juga peta/atlas Parlilitan, Pollung, Baktiraja, Paranginan, Lintong Nihuta, Dolok Sanggul, Sijamapolang, Onan Ganjang, Pakkat,
Tarabintang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981251'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981251',
            'Peta Samosir, Atlas Samosir',
            NULL,
            '912.5981251 Peta Samosir, Atlas Samosir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598125' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Simanindo, Onan Runggu, Nainggolan, Palipi, Harian, Sianjar Mula Mula, Ronggur Nihuta, Pangururan, Sitio-tio."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":8,"raw_title":"912.5981251 Peta Samosir, Atlas Samosir"}]'::jsonb,
            8,
            'Begitu juga peta/atlas Simanindo, Onan Runggu, Nainggolan, Palipi, Harian, Sianjar Mula Mula, Ronggur Nihuta, Pangururan, Sitio-tio.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981252',
            'Peta Toba Samosir, Atlas Toba Samosir',
            NULL,
            '912.5981252 Peta Toba Samosir, Atlas Toba Samosir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598125' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Balige, Laguboti, Silaen, Habinsaran, Pintu Pohan Meranti, Borbor, Porsea, Ajibata, Lumban Julu, Uluan,"},{"type":"note","text":"Sigumpar, Siantar Narumonda, Nassau, Tampahan, Bonatua Lunasi, Parmaksian."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":8,"raw_title":"912.5981252 Peta Toba Samosir, Atlas Toba Samosir"}]'::jsonb,
            8,
            'Begitu juga peta/atlas Balige, Laguboti, Silaen, Habinsaran, Pintu Pohan Meranti, Borbor, Porsea, Ajibata, Lumban Julu, Uluan,
Sigumpar, Siantar Narumonda, Nassau, Tampahan, Bonatua Lunasi, Parmaksian.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981261'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981261',
            'Peta Labuhanbatu, Atlas Labuhanbatu',
            NULL,
            '912.5981261 Peta Labuhanbatu, Atlas Labuhanbatu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598126' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Rantau Utara, Rantau Selatan, Bilah Barat, Bilah Hilir, Bilah Hulu, Pangkatan, Panai Tengah, Panai Hilir, Panai"},{"type":"note","text":"Hulu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":9,"raw_title":"912.5981261 Peta Labuhanbatu, Atlas Labuhanbatu"}]'::jsonb,
            9,
            'Begitu juga peta/atlas Rantau Utara, Rantau Selatan, Bilah Barat, Bilah Hilir, Bilah Hulu, Pangkatan, Panai Tengah, Panai Hilir, Panai
Hulu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981262',
            'Peta Labuhanbatu Selatan, Atlas Labuhanbatu Selatan',
            NULL,
            '912.5981262 Peta Labuhanbatu Selatan, Atlas Labuhanbatu Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598126' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kotapinang, Kampung Rakyat, Torgamba, Sungai Kanan, Silangkitang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":9,"raw_title":"912.5981262 Peta Labuhanbatu Selatan, Atlas Labuhanbatu Selatan"}]'::jsonb,
            9,
            'Begitu juga peta/atlas Kotapinang, Kampung Rakyat, Torgamba, Sungai Kanan, Silangkitang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981263'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981263',
            'Peta Labuhanbatu Utara, Atlas Labuhanbatu Utara',
            NULL,
            '912.5981263 Peta Labuhanbatu Utara, Atlas Labuhanbatu Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598126' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kualuh Hulu, Kualuh Leidong, Kualuh Hilir, Aek Kuo, Marbau, Na IX - X, Aek Natas, Kualuh Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":9,"raw_title":"912.5981263 Peta Labuhanbatu Utara, Atlas Labuhanbatu Utara"}]'::jsonb,
            9,
            'Begitu juga peta/atlas Kualuh Hulu, Kualuh Leidong, Kualuh Hilir, Aek Kuo, Marbau, Na IX - X, Aek Natas, Kualuh Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981271'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981271',
            'Peta Padangsidempuan, Atlas Padangsidempuan',
            NULL,
            '912.5981271 Peta Padangsidempuan, Atlas Padangsidempuan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598127' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Padangsidempuan Utara, Padangsidempuan Selatan, Padangsidempuan Batunadua, Padangsidempuan"},{"type":"note","text":"Hutaimbaru, Padangsidempuan Tenggara, Padangsidempuan Angkola Julu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":9,"raw_title":"912.5981271 Peta Padangsidempuan, Atlas Padangsidempuan"}]'::jsonb,
            9,
            'Begitu juga peta/atlas Padangsidempuan Utara, Padangsidempuan Selatan, Padangsidempuan Batunadua, Padangsidempuan
Hutaimbaru, Padangsidempuan Tenggara, Padangsidempuan Angkola Julu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981272'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981272',
            'Peta Padang Lawas, Atlas Padang Lawas',
            NULL,
            '912.5981272 Peta Padang Lawas, Atlas Padang Lawas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598127' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sosopan, Barumun Tengah, Huristak, Lubuk Barumun, Huta Raja Tinggi, Ulu Barumun, Barumun, Sosa, Batang"},{"type":"note","text":"Lubu Sutam, Barumun Selatan, Aek Nabara Barumun, Sihapas Barumun."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":9,"raw_title":"912.5981272 Peta Padang Lawas, Atlas Padang Lawas"}]'::jsonb,
            9,
            'Begitu juga peta/atlas Sosopan, Barumun Tengah, Huristak, Lubuk Barumun, Huta Raja Tinggi, Ulu Barumun, Barumun, Sosa, Batang
Lubu Sutam, Barumun Selatan, Aek Nabara Barumun, Sihapas Barumun.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981273'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981273',
            'Peta Padang Lawas Utara, Atlas Padang Lawas Utara',
            NULL,
            '912.5981273 Peta Padang Lawas Utara, Atlas Padang Lawas Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598127' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Dolok Sigompulon, Dolok, Halongonan, Padang Bolak, Padang Bolak Julu, Portibi, Batang Onang, Simangambat,"},{"type":"note","text":"Hulu Sihapas."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":9,"raw_title":"912.5981273 Peta Padang Lawas Utara, Atlas Padang Lawas Utara"}]'::jsonb,
            9,
            'Begitu juga peta/atlas Dolok Sigompulon, Dolok, Halongonan, Padang Bolak, Padang Bolak Julu, Portibi, Batang Onang, Simangambat,
Hulu Sihapas.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981281'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981281',
            'Peta Dairi, Atlas Dairi',
            NULL,
            '912.5981281 Peta Dairi, Atlas Dairi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sidikalang, Sumbul, Tigalingga, Siempat Nempu, Silima Pungga Punga, Tanah Pinem, Siempat Nempu Hulu,"},{"type":"note","text":"Siempat Nempu Hilir, Pegagan Hilir, Parbuluan, Lae Parira, Gunung Sitember, Brampu, Silahisabungan, Sitinjo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":10,"raw_title":"912.5981281 Peta Dairi, Atlas Dairi"}]'::jsonb,
            10,
            'Begitu juga peta/atlas Sidikalang, Sumbul, Tigalingga, Siempat Nempu, Silima Pungga Punga, Tanah Pinem, Siempat Nempu Hulu,
Siempat Nempu Hilir, Pegagan Hilir, Parbuluan, Lae Parira, Gunung Sitember, Brampu, Silahisabungan, Sitinjo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981282'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981282',
            'Peta Pakpak Barat, Atlas Pakpak Barat',
            NULL,
            '912.5981282 Peta Pakpak Barat, Atlas Pakpak Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sitelu Tali Urang Jehe, Kerajaan, Salak, Sitelu Tali Urang Julu, Pergetteng Getteng Sengkut, Pagindar, Tinada,"},{"type":"note","text":"Siempat Rube."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":10,"raw_title":"912.5981282 Peta Pakpak Barat, Atlas Pakpak Barat"}]'::jsonb,
            10,
            'Begitu juga peta/atlas Sitelu Tali Urang Jehe, Kerajaan, Salak, Sitelu Tali Urang Julu, Pergetteng Getteng Sengkut, Pagindar, Tinada,
Siempat Rube.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981283'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981283',
            'Peta Karo, Atlas Karo',
            NULL,
            '912.5981283 Peta Karo, Atlas Karo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kabanjahe, Berastagi, Barusjahe, Tigapanah, Merek, Munte, Juhar, Tigabinanga, Laubaleng, Mardingding,"},{"type":"note","text":"Payung, Simpang Empat, Kutabuluh, Dolat Rayat, Merdeka, Naman Teran, Tiganderket."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":10,"raw_title":"912.5981283 Peta Karo, Atlas Karo"}]'::jsonb,
            10,
            'Begitu juga peta/atlas Kabanjahe, Berastagi, Barusjahe, Tigapanah, Merek, Munte, Juhar, Tigabinanga, Laubaleng, Mardingding,
Payung, Simpang Empat, Kutabuluh, Dolat Rayat, Merdeka, Naman Teran, Tiganderket.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981291'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981291',
            'Peta Nias, Atlas Nias',
            NULL,
            '912.5981291 Peta Nias, Atlas Nias',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Hiliduho, Gido, Idano Gawo, Bawolato, Hiliserangkai, Botomuzoi, Ulugawo, Ma''u, Somolo-Molo, Sogae''adu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":10,"raw_title":"912.5981291 Peta Nias, Atlas Nias"}]'::jsonb,
            10,
            'Begitu juga peta/atlas Hiliduho, Gido, Idano Gawo, Bawolato, Hiliserangkai, Botomuzoi, Ulugawo, Ma''u, Somolo-Molo, Sogae''adu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981292'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981292',
            'Peta Nias Utara, Atlas Nias Utara',
            NULL,
            '912.5981292 Peta Nias Utara, Atlas Nias Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lotu, Sawo, Tuhemberua, Sitolu Ori, Namohalu Esiwa, Alasa Talumuzoi, Alasa, Tugala Oyo, Afulu, Lahewa,"},{"type":"note","text":"Lahewa Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":10,"raw_title":"912.5981292 Peta Nias Utara, Atlas Nias Utara"}]'::jsonb,
            10,
            'Begitu juga peta/atlas Lotu, Sawo, Tuhemberua, Sitolu Ori, Namohalu Esiwa, Alasa Talumuzoi, Alasa, Tugala Oyo, Afulu, Lahewa,
Lahewa Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981293'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981293',
            'Peta Nias Selatan, Atlas Nias Selatan',
            NULL,
            '912.5981293 Peta Nias Selatan, Atlas Nias Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lolomatua, Gomo, Lahusa, Hibala, Pulau-Pulau Batu, Teluk Dalam, Amandraya, Lalowa''u, Susua, Maniamolo,"},{"type":"note","text":"Hilimegai, Toma, Mazino, Umbunasi, Aramo, Pulau-Pulau Batu Timur, Mazo, Fanayama, Ulunoyo, Huruna, O''o''u, Onohazumba,"},{"type":"note","text":"Hilisalawa''ahe, Ulususua, Sidua''ori, Somambawa, Boronadu, Simuk, Pulau-Pulau Batu Barat, Pulau-Pulau Batu Utara, Tanah Masa."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":10,"raw_title":"912.5981293 Peta Nias Selatan, Atlas Nias Selatan"}]'::jsonb,
            10,
            'Begitu juga peta/atlas Lolomatua, Gomo, Lahusa, Hibala, Pulau-Pulau Batu, Teluk Dalam, Amandraya, Lalowa''u, Susua, Maniamolo,
Hilimegai, Toma, Mazino, Umbunasi, Aramo, Pulau-Pulau Batu Timur, Mazo, Fanayama, Ulunoyo, Huruna, O''o''u, Onohazumba,
Hilisalawa''ahe, Ulususua, Sidua''ori, Somambawa, Boronadu, Simuk, Pulau-Pulau Batu Barat, Pulau-Pulau Batu Utara, Tanah Masa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981294'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981294',
            'Peta Nias Barat, Atlas Nias Barat',
            NULL,
            '912.5981294 Peta Nias Barat, Atlas Nias Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lahomi, Sirombu, Mandrehe Barat, Moro''o, Mandrehe, Mandrehe Utara, Lolofitu Moi, Ulu Moro''o."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":11,"raw_title":"912.5981294 Peta Nias Barat, Atlas Nias Barat"}]'::jsonb,
            11,
            'Begitu juga peta/atlas Lahomi, Sirombu, Mandrehe Barat, Moro''o, Mandrehe, Mandrehe Utara, Lolofitu Moi, Ulu Moro''o.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981295'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981295',
            'Peta Gunung Sitoli, Atlas Gunung Sitoli',
            NULL,
            '912.5981295 Peta Gunung Sitoli, Atlas Gunung Sitoli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Gunungsitoli, Gunungsitoli Selatan, Gunungsitoli Utara, Gunungsitoli Idanoi, Gunungsitoli Alo''oa, Gunungsitoli"},{"type":"note","text":"Barat."},{"type":"note","text":"Peta Sumatera Barat"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":11,"raw_title":"912.5981295 Peta Gunung Sitoli, Atlas Gunung Sitoli"}]'::jsonb,
            11,
            'Begitu juga peta/atlas Gunungsitoli, Gunungsitoli Selatan, Gunungsitoli Utara, Gunungsitoli Idanoi, Gunungsitoli Alo''oa, Gunungsitoli
Barat.
Peta Sumatera Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981321',
            'Peta Kabupaten Solok, Atlas Kabupaten Solok',
            NULL,
            '912.5981321 Peta Kabupaten Solok, Atlas Kabupaten Solok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pantai Cermin, Lembah Gumanti, Payung Sekaki, Sembang Jaya, Gunung Talang, Bukit Sundi, IX Koto Sei Lasi,"},{"type":"note","text":"Kubung, X Koto Singkarak, X Koto Diatas, Junjung Siri, Hiliran Gumanti, Tigo Lurah, Danau Kembar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":11,"raw_title":"912.5981321 Peta Kabupaten Solok, Atlas Kabupaten Solok"}]'::jsonb,
            11,
            'Begitu juga peta/atlas Pantai Cermin, Lembah Gumanti, Payung Sekaki, Sembang Jaya, Gunung Talang, Bukit Sundi, IX Koto Sei Lasi,
Kubung, X Koto Singkarak, X Koto Diatas, Junjung Siri, Hiliran Gumanti, Tigo Lurah, Danau Kembar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981322',
            'Peta Kota Solok, Atlas Kota Solok',
            NULL,
            '912.5981322 Peta Kota Solok, Atlas Kota Solok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lubuk Sikarah, Tanjung Harapan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":11,"raw_title":"912.5981322 Peta Kota Solok, Atlas Kota Solok"}]'::jsonb,
            11,
            'Begitu juga peta/atlas Lubuk Sikarah, Tanjung Harapan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981323',
            'Peta Solok Selatan, Atlas Solok Selatan',
            NULL,
            '912.5981323 Peta Solok Selatan, Atlas Solok Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sangir, Sungai Pagu, Koto Parik Gadang Diateh, Sangir Jujuan, Sangir Batang Hari, Pauh Duo, Sangir Balai"},{"type":"note","text":"Janggo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":11,"raw_title":"912.5981323 Peta Solok Selatan, Atlas Solok Selatan"}]'::jsonb,
            11,
            'Begitu juga peta/atlas Sangir, Sungai Pagu, Koto Parik Gadang Diateh, Sangir Jujuan, Sangir Batang Hari, Pauh Duo, Sangir Balai
Janggo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981331',
            'Peta Sijunjung, Atlas Sijunjung',
            NULL,
            '912.5981331 Peta Sijunjung, Atlas Sijunjung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Koto Baru, Pulau Punjung,Tanjung Gadang, Sijunjung, IV Nagari, Kamang Baru, Lubuak Tarok, Koto VII, Sumpur"},{"type":"note","text":"Kudus, Kupitan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":12,"raw_title":"912.5981331 Peta Sijunjung, Atlas Sijunjung"}]'::jsonb,
            12,
            'Begitu juga peta/atlas Koto Baru, Pulau Punjung,Tanjung Gadang, Sijunjung, IV Nagari, Kamang Baru, Lubuak Tarok, Koto VII, Sumpur
Kudus, Kupitan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981332',
            'Peta Dharmasraya, Atlas Dharmasraya',
            NULL,
            '912.5981332 Peta Dharmasraya, Atlas Dharmasraya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Koto Baru, Pulau Punjung, Sungai Rumbai, Sitiung, Sembilan Koto, Timpeh, Koto Salak, Tiumang, Padang"},{"type":"note","text":"Laweh, Asam Jujuhan, Koto Besar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":12,"raw_title":"912.5981332 Peta Dharmasraya, Atlas Dharmasraya"}]'::jsonb,
            12,
            'Begitu juga peta/atlas Koto Baru, Pulau Punjung, Sungai Rumbai, Sitiung, Sembilan Koto, Timpeh, Koto Salak, Tiumang, Padang
Laweh, Asam Jujuhan, Koto Besar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981333'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981333',
            'Peta Sawah Lunto, Atlas Sawah Lunto',
            NULL,
            '912.5981333 Peta Sawah Lunto, Atlas Sawah Lunto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lembah Segar, Barangin, Silungkang, Talawi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":12,"raw_title":"912.5981333 Peta Sawah Lunto, Atlas Sawah Lunto"}]'::jsonb,
            12,
            'Begitu juga peta/atlas Lembah Segar, Barangin, Silungkang, Talawi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981341'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981341',
            'Peta Tanah Datar, Atlas Tanah Datar',
            NULL,
            '912.5981341 Peta Tanah Datar, Atlas Tanah Datar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598134' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas X Koto, Batipuh, Rambatan, Lima Kaum, Tanjung Emas, Lintau Buo, Sungayang, Sungai Tarab, Pariangan,"},{"type":"note","text":"Salimpauang, Padang Ganting, Tanjuang Baru, Lintau Buo Utara, Batipuah Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":12,"raw_title":"912.5981341 Peta Tanah Datar, Atlas Tanah Datar"}]'::jsonb,
            12,
            'Begitu juga peta/atlas X Koto, Batipuh, Rambatan, Lima Kaum, Tanjung Emas, Lintau Buo, Sungayang, Sungai Tarab, Pariangan,
Salimpauang, Padang Ganting, Tanjuang Baru, Lintau Buo Utara, Batipuah Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981342',
            'Peta Padang Panjang, Atlas Padang Panjang',
            NULL,
            '912.5981342 Peta Padang Panjang, Atlas Padang Panjang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598134' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Padang Panjang Timur, Padang Panjang Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":12,"raw_title":"912.5981342 Peta Padang Panjang, Atlas Padang Panjang"}]'::jsonb,
            12,
            'Begitu juga peta/atlas Padang Panjang Timur, Padang Panjang Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981351'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981351',
            'Peta Padang Pariaman, Atlas Padang Pariaman',
            NULL,
            '912.5981351 Peta Padang Pariaman, Atlas Padang Pariaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598135' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lubuk Alung, Batang Anai, Nan Sabaris, 2 x 11 Enam Lingkuang, VII Koto Sungai Sarik, V Koto Kampung Dalam,"},{"type":"note","text":"Sungai Garingging, Sungai Limau, IV Koto Aur Malintang, Ulakan Tapakih, Sintuak Toboh Gadang, Padang Sago, Batang Gasan, V"},{"type":"note","text":"Koto Timur, 2 x 11 Kayu Tanam, Patamuan, Enam Lingkung."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":13,"raw_title":"912.5981351 Peta Padang Pariaman, Atlas Padang Pariaman"}]'::jsonb,
            13,
            'Begitu juga peta/atlas Lubuk Alung, Batang Anai, Nan Sabaris, 2 x 11 Enam Lingkuang, VII Koto Sungai Sarik, V Koto Kampung Dalam,
Sungai Garingging, Sungai Limau, IV Koto Aur Malintang, Ulakan Tapakih, Sintuak Toboh Gadang, Padang Sago, Batang Gasan, V
Koto Timur, 2 x 11 Kayu Tanam, Patamuan, Enam Lingkung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981352'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981352',
            'Peta Kepulauan Mentawai, Atlas Kepulauan Mentawai',
            NULL,
            '912.5981352 Peta Kepulauan Mentawai, Atlas Kepulauan Mentawai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598135' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pagai Utara, Sipora Selatan, Siberut Selatan, Siberut Utara, Siberut Barat, Siberut Barat Daya, Siberut Tengah,"},{"type":"note","text":"Sipora Utara, Sikakap, Pagai Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":13,"raw_title":"912.5981352 Peta Kepulauan Mentawai, Atlas Kepulauan Mentawai"}]'::jsonb,
            13,
            'Begitu juga peta/atlas Pagai Utara, Sipora Selatan, Siberut Selatan, Siberut Utara, Siberut Barat, Siberut Barat Daya, Siberut Tengah,
Sipora Utara, Sikakap, Pagai Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981353'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981353',
            'Peta Pariaman, Atlas Pariaman',
            NULL,
            '912.5981353 Peta Pariaman, Atlas Pariaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598135' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pariaman Tengah, Pariaman Utara, Pariaman Selatan, Pariaman Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":13,"raw_title":"912.5981353 Peta Pariaman, Atlas Pariaman"}]'::jsonb,
            13,
            'Begitu juga peta/atlas Pariaman Tengah, Pariaman Utara, Pariaman Selatan, Pariaman Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981361'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981361',
            'Peta Pasaman, Atlas Pasaman',
            NULL,
            '912.5981361 Peta Pasaman, Atlas Pasaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598136' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sungai Beremas, Lembah Melintang, Pasaman, Bonjol, Lubuk Sikaping, Talamau, Panti, Mapat Tunggul, Kinali,"},{"type":"note","text":"Gunung Tuleh, Ranah Batahan, Duo Koto, Tigo Nagari, Rao, Mapat Tunggul Selatan, Simpang Alahan Mati, PadangGelugur, Rao"},{"type":"note","text":"Utara, Rao Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":13,"raw_title":"912.5981361 Peta Pasaman, Atlas Pasaman"}]'::jsonb,
            13,
            'Begitu juga peta/atlas Sungai Beremas, Lembah Melintang, Pasaman, Bonjol, Lubuk Sikaping, Talamau, Panti, Mapat Tunggul, Kinali,
Gunung Tuleh, Ranah Batahan, Duo Koto, Tigo Nagari, Rao, Mapat Tunggul Selatan, Simpang Alahan Mati, PadangGelugur, Rao
Utara, Rao Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981362',
            'Peta Pasaman Barat, Atlas Pasaman Barat',
            NULL,
            '912.5981362 Peta Pasaman Barat, Atlas Pasaman Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598136' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sungaiberemas, Lembah Melintang, Pasaman, Talamau, Kinali, Gunungtuleh, Ranah Batahan, Koto Balingka,"},{"type":"note","text":"Sungaiaur, Luhak Nan Duo, Sasak Ranah Pesisir."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":13,"raw_title":"912.5981362 Peta Pasaman Barat, Atlas Pasaman Barat"}]'::jsonb,
            13,
            'Begitu juga peta/atlas Sungaiberemas, Lembah Melintang, Pasaman, Talamau, Kinali, Gunungtuleh, Ranah Batahan, Koto Balingka,
Sungaiaur, Luhak Nan Duo, Sasak Ranah Pesisir.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981381'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981381',
            'Peta Bukittinggi, Atlas Bukittinggi',
            NULL,
            '912.5981381 Peta Bukittinggi, Atlas Bukittinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598138' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Guguak Panjang, Mandiangin K. Selayan, Aur Birugo Tigo Baleh."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":14,"raw_title":"912.5981381 Peta Bukittinggi, Atlas Bukittinggi"}]'::jsonb,
            14,
            'Begitu juga peta/atlas Guguak Panjang, Mandiangin K. Selayan, Aur Birugo Tigo Baleh.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981382'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981382',
            'Peta Agam, Atlas Agam',
            NULL,
            '912.5981382 Peta Agam, Atlas Agam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598138' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tanjung Mutiara, Lubuk Basung, Tanjung Raya, Matur, IV Koto, Banuhampu, IV Angkat Candung, Baso, Tilatang"},{"type":"note","text":"Kamang, Palupuh, Pelembayan, Sungai Pua, Ampek Nagari, Candung, Kamang Magek. Malalak."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":14,"raw_title":"912.5981382 Peta Agam, Atlas Agam"}]'::jsonb,
            14,
            'Begitu juga peta/atlas Tanjung Mutiara, Lubuk Basung, Tanjung Raya, Matur, IV Koto, Banuhampu, IV Angkat Candung, Baso, Tilatang
Kamang, Palupuh, Pelembayan, Sungai Pua, Ampek Nagari, Candung, Kamang Magek. Malalak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981391'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981391',
            'Peta Payakumbuh, Atlas Payakumbuh',
            NULL,
            '912.5981391 Peta Payakumbuh, Atlas Payakumbuh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598139' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Payakumbuh Barat, Payakumbuh Utara, Payakumbuh Timur, Lamposi Tigo Nagori, Payakumbuh Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":14,"raw_title":"912.5981391 Peta Payakumbuh, Atlas Payakumbuh"}]'::jsonb,
            14,
            'Begitu juga peta/atlas Payakumbuh Barat, Payakumbuh Utara, Payakumbuh Timur, Lamposi Tigo Nagori, Payakumbuh Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981392'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981392',
            'Peta Lima Puluh Kota, Atlas Lima Puluh Kota',
            NULL,
            '912.5981392 Peta Lima Puluh Kota, Atlas Lima Puluh Kota',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598139' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Suliki, Guguak, Payakumbuh, Luak, Harau, Pangkalan Koto Baru, Kapur IX, Gunuang Omeh, Lareh Sago"},{"type":"note","text":"Halaban, Situjuah Limo Nagari, Mungka, Bukik Barisan, Akabiluru."},{"type":"note","text":"Peta Riau dan Kepulauan Riau"},{"type":"note","text":"Peta Riau"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":14,"raw_title":"912.5981392 Peta Lima Puluh Kota, Atlas Lima Puluh Kota"}]'::jsonb,
            14,
            'Begitu juga peta/atlas Suliki, Guguak, Payakumbuh, Luak, Harau, Pangkalan Koto Baru, Kapur IX, Gunuang Omeh, Lareh Sago
Halaban, Situjuah Limo Nagari, Mungka, Bukik Barisan, Akabiluru.
Peta Riau dan Kepulauan Riau
Peta Riau'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981411',
            'Peta Pekanbaru dan Kampar, Atlas Pekanbaru dan Kampar',
            NULL,
            '912.5981411 Peta Pekanbaru dan Kampar, Atlas Pekanbaru dan Kampar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":15,"raw_title":"912.5981411 Peta Pekanbaru dan Kampar, Atlas Pekanbaru dan Kampar"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981412',
            'Peta Pelalawan dan Siak, Atlas Pelalawan dan Siak',
            NULL,
            '912.5981412 Peta Pelalawan dan Siak, Atlas Pelalawan dan Siak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":15,"raw_title":"912.5981412 Peta Pelalawan dan Siak, Atlas Pelalawan dan Siak"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981413'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981413',
            'Peta Bengkalis dan Kepulauan Meranti, Atlas Bengkalis dan Kepulauan Meranti',
            NULL,
            '912.5981413 Peta Bengkalis dan Kepulauan Meranti, Atlas Bengkalis dan Kepulauan Meranti',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":15,"raw_title":"912.5981413 Peta Bengkalis dan Kepulauan Meranti, Atlas Bengkalis dan Kepulauan Meranti"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981414'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981414',
            'Peta Dumai, Atlas Dumai',
            NULL,
            '912.5981414 Peta Dumai, Atlas Dumai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Dumai Barat, Dumai Timur, Bukit Kapur, Sungai Sembilan, Medang Kampai, Dumai Kota, Dumai Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":16,"raw_title":"912.5981414 Peta Dumai, Atlas Dumai"}]'::jsonb,
            16,
            'Begitu juga peta/atlas Dumai Barat, Dumai Timur, Bukit Kapur, Sungai Sembilan, Medang Kampai, Dumai Kota, Dumai Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981415'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981415',
            'Peta Indragiri Hulu dan Indragiri Hilir, Atlas Indragiri Hulu dan Indragiri Hilir',
            NULL,
            '912.5981415 Peta Indragiri Hulu dan Indragiri Hilir, Atlas Indragiri Hulu dan Indragiri Hilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":16,"raw_title":"912.5981415 Peta Indragiri Hulu dan Indragiri Hilir, Atlas Indragiri Hulu dan Indragiri Hilir"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981416'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981416',
            'Peta Rokan Hilir dan Rokan Hulu, Atlas Rokan Hilir dan Rokan Hulu',
            NULL,
            '912.5981416 Peta Rokan Hilir dan Rokan Hulu, Atlas Rokan Hilir dan Rokan Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":16,"raw_title":"912.5981416 Peta Rokan Hilir dan Rokan Hulu, Atlas Rokan Hilir dan Rokan Hulu"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981417'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981417',
            'Peta Kuantan Singingi, Atlas Kuantan Singingi',
            NULL,
            '912.5981417 Peta Kuantan Singingi, Atlas Kuantan Singingi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kuantan Mudik, Kuantan Tengah, Singingi, Kuantan Hilir, Cerenti, Benai, Gunungtoar, Singingi Hilir, Pangean,"},{"type":"note","text":"Logas Tanah Darat, Inuman, Hulu Kuantan, Kuantan Hilir Seberang, Sentajo Raya, Pucuk Rantau."},{"type":"note","text":"Peta Kepulauan Riau"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":17,"raw_title":"912.5981417 Peta Kuantan Singingi, Atlas Kuantan Singingi"}]'::jsonb,
            17,
            'Begitu juga peta/atlas Kuantan Mudik, Kuantan Tengah, Singingi, Kuantan Hilir, Cerenti, Benai, Gunungtoar, Singingi Hilir, Pangean,
Logas Tanah Darat, Inuman, Hulu Kuantan, Kuantan Hilir Seberang, Sentajo Raya, Pucuk Rantau.
Peta Kepulauan Riau'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981431',
            'Peta Bintan, Atlas Bintan',
            NULL,
            '912.5981431 Peta Bintan, Atlas Bintan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Singkep, Lingga, Senayang, Gunung Kijang, Singkep Barat, Bintan Timur, Bintan Utara, Teluk Bintan, Tambelan,"},{"type":"note","text":"Telok Sebong, Lingga Utara, Toapaya, Mantang, Bintan Pesisir, Seri Kuala Lobam."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":17,"raw_title":"912.5981431 Peta Bintan, Atlas Bintan"}]'::jsonb,
            17,
            'Begitu juga peta/atlas Singkep, Lingga, Senayang, Gunung Kijang, Singkep Barat, Bintan Timur, Bintan Utara, Teluk Bintan, Tambelan,
Telok Sebong, Lingga Utara, Toapaya, Mantang, Bintan Pesisir, Seri Kuala Lobam.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981432',
            'Peta Karimun, Atlas Karimun',
            NULL,
            '912.5981432 Peta Karimun, Atlas Karimun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Moro, Kundur, Karimun, Meral, Tebing, Buru, Kundur Utara, Kundur Barat, Durai, Meral Barat, Ungar, Belat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":17,"raw_title":"912.5981432 Peta Karimun, Atlas Karimun"}]'::jsonb,
            17,
            'Begitu juga peta/atlas Moro, Kundur, Karimun, Meral, Tebing, Buru, Kundur Utara, Kundur Barat, Durai, Meral Barat, Ungar, Belat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981433',
            'Peta Natuna, Atlas Natuna',
            NULL,
            '912.5981433 Peta Natuna, Atlas Natuna',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Jemaja, Palmatak, Siantan, Midai, Bunguran Barat, Serasan, Bunguran Timur, Bunguran Utara, Subi, Pulau Laut,"},{"type":"note","text":"Pulau Tiga, Jemaja Timur, Siantan Selatan, Siantan Timur, Bunguran Timur Laut, Bunguran Tengah, Siantan Tengah, Bunguran Selatan,"},{"type":"note","text":"Serasan Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":17,"raw_title":"912.5981433 Peta Natuna, Atlas Natuna"}]'::jsonb,
            17,
            'Begitu juga peta/atlas Jemaja, Palmatak, Siantan, Midai, Bunguran Barat, Serasan, Bunguran Timur, Bunguran Utara, Subi, Pulau Laut,
Pulau Tiga, Jemaja Timur, Siantan Selatan, Siantan Timur, Bunguran Timur Laut, Bunguran Tengah, Siantan Tengah, Bunguran Selatan,
Serasan Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981434'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981434',
            'Peta Lingga, Atlas Lingga',
            NULL,
            '912.5981434 Peta Lingga, Atlas Lingga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Singkep, Lingga, Senayang, Singkep Barat, Lingga Utara, Singkep Pesisir, Lingga Timur, Selayar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":17,"raw_title":"912.5981434 Peta Lingga, Atlas Lingga"}]'::jsonb,
            17,
            'Begitu juga peta/atlas Singkep, Lingga, Senayang, Singkep Barat, Lingga Utara, Singkep Pesisir, Lingga Timur, Selayar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981435'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981435',
            'Peta Kepulauan Anambas, Atlas Kepulauan Anambas',
            NULL,
            '912.5981435 Peta Kepulauan Anambas, Atlas Kepulauan Anambas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Siantan, Palmatak, Siantan Timur, Siantan Selatan, Jemaja Timur, Jemaja, Siantan Tengah."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":17,"raw_title":"912.5981435 Peta Kepulauan Anambas, Atlas Kepulauan Anambas"}]'::jsonb,
            17,
            'Begitu juga peta/atlas Siantan, Palmatak, Siantan Timur, Siantan Selatan, Jemaja Timur, Jemaja, Siantan Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981436'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981436',
            'Peta Batam, Atlas Batam',
            NULL,
            '912.5981436 Peta Batam, Atlas Batam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Belakang Padang, Batu Ampar, Sekupang, Nongsa, Bulang, Lubuk Baja, Sei Beduk, Galang, Bengkong, Batam"},{"type":"note","text":"Kota, Sagulung, Batu Aji."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":17,"raw_title":"912.5981436 Peta Batam, Atlas Batam"}]'::jsonb,
            17,
            'Begitu juga peta/atlas Belakang Padang, Batu Ampar, Sekupang, Nongsa, Bulang, Lubuk Baja, Sei Beduk, Galang, Bengkong, Batam
Kota, Sagulung, Batu Aji.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981437'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981437',
            'Peta Tanjungpinang, Atlas Tanjungpinang',
            NULL,
            '912.5981437 Peta Tanjungpinang, Atlas Tanjungpinang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tanjungpinang Barat, Tanjungpinang Timur, Tanjungpinang Kota, Bukit Bestari."},{"type":"note","text":"Peta Jambi"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":18,"raw_title":"912.5981437 Peta Tanjungpinang, Atlas Tanjungpinang"}]'::jsonb,
            18,
            'Begitu juga peta/atlas Tanjungpinang Barat, Tanjungpinang Timur, Tanjungpinang Kota, Bukit Bestari.
Peta Jambi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981511'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981511',
            'Peta Kerinci, Atlas Kerinci',
            NULL,
            '912.5981511 Peta Kerinci, Atlas Kerinci',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Gunung Raya, Danau Kerinci, Sitinjau Laut, Air Hangat, Gunung Kerinci, Batang Merangin, Keliling Danau, Kayu"},{"type":"note","text":"Aro, Air Hangat Timur, Gunung Tujuh, Siulak, Depati Tujuh, Siulak Mukai, Kayu Aro Barat, Bukitkerman, Air Hangat Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":18,"raw_title":"912.5981511 Peta Kerinci, Atlas Kerinci"}]'::jsonb,
            18,
            'Begitu juga peta/atlas Gunung Raya, Danau Kerinci, Sitinjau Laut, Air Hangat, Gunung Kerinci, Batang Merangin, Keliling Danau, Kayu
Aro, Air Hangat Timur, Gunung Tujuh, Siulak, Depati Tujuh, Siulak Mukai, Kayu Aro Barat, Bukitkerman, Air Hangat Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981512'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981512',
            'Peta Sungai Penuh, Atlas Sungai Penuh',
            NULL,
            '912.5981512 Peta Sungai Penuh, Atlas Sungai Penuh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sungaipenuh, Pesisir Bukit, Hamparan Rawang, Tanah Kampung, Kumun Debai, Pondok Tinggi, Koto Baru,"},{"type":"note","text":"Sungaibungkal."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":18,"raw_title":"912.5981512 Peta Sungai Penuh, Atlas Sungai Penuh"}]'::jsonb,
            18,
            'Begitu juga peta/atlas Sungaipenuh, Pesisir Bukit, Hamparan Rawang, Tanah Kampung, Kumun Debai, Pondok Tinggi, Koto Baru,
Sungaibungkal.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981513'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981513',
            'Peta Merangin, Atlas Merangin',
            NULL,
            '912.5981513 Peta Merangin, Atlas Merangin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Jangkat, Bangko, Muara Siau, Sungai Manau, Tabir, Pamenang, Tabir Ulu, Tabir Selatan, Lembah Masurai,"},{"type":"note","text":"Bangko Barat, Nalo Tatan, Batang Masumai, Pamenang Barat, Tabir Ilir, Tabir Timur, Renah Pembarap, Pangkalan Jambu, Sungai"},{"type":"note","text":"Tenang, Renah Pamenang, Pamenang Selatan, Margo Tabir, Tabir Lintas, Tabir Barat, Tiang Pumpung."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":18,"raw_title":"912.5981513 Peta Merangin, Atlas Merangin"}]'::jsonb,
            18,
            'Begitu juga peta/atlas Jangkat, Bangko, Muara Siau, Sungai Manau, Tabir, Pamenang, Tabir Ulu, Tabir Selatan, Lembah Masurai,
Bangko Barat, Nalo Tatan, Batang Masumai, Pamenang Barat, Tabir Ilir, Tabir Timur, Renah Pembarap, Pangkalan Jambu, Sungai
Tenang, Renah Pamenang, Pamenang Selatan, Margo Tabir, Tabir Lintas, Tabir Barat, Tiang Pumpung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981521'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981521',
            'Peta Sarolangun, Atlas Sarolangun',
            NULL,
            '912.5981521 Peta Sarolangun, Atlas Sarolangun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598152' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Batang Asai, Limun, Sarolangun, Pauh, Pelawan, Mandiangin, Air Hitam, Bathin VIII, Singkut, Cermin Nan"},{"type":"note","text":"Gedang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":18,"raw_title":"912.5981521 Peta Sarolangun, Atlas Sarolangun"}]'::jsonb,
            18,
            'Begitu juga peta/atlas Batang Asai, Limun, Sarolangun, Pauh, Pelawan, Mandiangin, Air Hitam, Bathin VIII, Singkut, Cermin Nan
Gedang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981522'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981522',
            'Peta Batanghari, Atlas Batanghari',
            NULL,
            '912.5981522 Peta Batanghari, Atlas Batanghari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598152' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mersam, Muara Tembesi, Muara Bulian, Batin XXIV, Pemayung, Maro Sebo Ulu, Bajubang, Maro Sebo Ilir."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":19,"raw_title":"912.5981522 Peta Batanghari, Atlas Batanghari"}]'::jsonb,
            19,
            'Begitu juga peta/atlas Mersam, Muara Tembesi, Muara Bulian, Batin XXIV, Pemayung, Maro Sebo Ulu, Bajubang, Maro Sebo Ilir.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981531'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981531',
            'Peta Bungo, Atlas Bungo',
            NULL,
            '912.5981531 Peta Bungo, Atlas Bungo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598153' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tanah Tumbuh, Rantau Pandan, Pasar Muaro Bungo, Jujuhan, Tanah Sepenggal, Pelepat, Limbur Lubuk"},{"type":"note","text":"Mengkuang, Muko-muko Bathin VII, Pelepat Ilir, Batin II Babeko, Bathin III, Bungo Dani, Rimbo Tengah, Bathin III Ulu, Bathin II"},{"type":"note","text":"Pelayang, Jujuhan Ilir, Tanah Sepenggal Lintas."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":19,"raw_title":"912.5981531 Peta Bungo, Atlas Bungo"}]'::jsonb,
            19,
            'Begitu juga peta/atlas Tanah Tumbuh, Rantau Pandan, Pasar Muaro Bungo, Jujuhan, Tanah Sepenggal, Pelepat, Limbur Lubuk
Mengkuang, Muko-muko Bathin VII, Pelepat Ilir, Batin II Babeko, Bathin III, Bungo Dani, Rimbo Tengah, Bathin III Ulu, Bathin II
Pelayang, Jujuhan Ilir, Tanah Sepenggal Lintas.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981532'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981532',
            'Peta Tebo, Atlas Tebo',
            NULL,
            '912.5981532 Peta Tebo, Atlas Tebo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598153' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tebo Tengah, Tebo Ilir, Tebo Ulu, Rimbo Bujang, Sumay, VII Koto, Rimbo Ulu, Rimbo Ilir, Tengah Ilir, Serai"},{"type":"note","text":"Serumpun. VII Koto Ilir, Muara Tabir."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":19,"raw_title":"912.5981532 Peta Tebo, Atlas Tebo"}]'::jsonb,
            19,
            'Begitu juga peta/atlas Tebo Tengah, Tebo Ilir, Tebo Ulu, Rimbo Bujang, Sumay, VII Koto, Rimbo Ulu, Rimbo Ilir, Tengah Ilir, Serai
Serumpun. VII Koto Ilir, Muara Tabir.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981541'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981541',
            'Peta Kota Jambi, Atlas Kota Jambi',
            NULL,
            '912.5981541 Peta Kota Jambi, Atlas Kota Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598154' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Telanaipura, Jambi Selatan, Jambi Timur, Pasar Jambi, Pelayangan, Danau Teluk, Kota Baru, Jelutung."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":19,"raw_title":"912.5981541 Peta Kota Jambi, Atlas Kota Jambi"}]'::jsonb,
            19,
            'Begitu juga peta/atlas Telanaipura, Jambi Selatan, Jambi Timur, Pasar Jambi, Pelayangan, Danau Teluk, Kota Baru, Jelutung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981542'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981542',
            'Peta Muaro Jambi, Atlas Muaro Jambi',
            NULL,
            '912.5981542 Peta Muaro Jambi, Atlas Muaro Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598154' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Jambi Luar Kota, Sekernan, Kumpeh, Maro Sebo, Mestong, Kumpeh Ulu, Sungai Bahar, Sungai Gelam, Bahar"},{"type":"note","text":"Utara, Bahar Selatan, Taman Rajo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":19,"raw_title":"912.5981542 Peta Muaro Jambi, Atlas Muaro Jambi"}]'::jsonb,
            19,
            'Begitu juga peta/atlas Jambi Luar Kota, Sekernan, Kumpeh, Maro Sebo, Mestong, Kumpeh Ulu, Sungai Bahar, Sungai Gelam, Bahar
Utara, Bahar Selatan, Taman Rajo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981551'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981551',
            'Peta Tanjung Jabung Barat, Atlas Tanjung Jabung Barat',
            NULL,
            '912.5981551 Peta Tanjung Jabung Barat, Atlas Tanjung Jabung Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598155' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tungkal Ulu, Tungkal Ilir, Pengabuan, Betara, Merlung, Tebing Tinggi, Batang Asam, Renah Mendaluh, Muara"},{"type":"note","text":"Papalik, Seberang Kota, Bram Itam, Kuala Betara, Senyerang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":20,"raw_title":"912.5981551 Peta Tanjung Jabung Barat, Atlas Tanjung Jabung Barat"}]'::jsonb,
            20,
            'Begitu juga peta/atlas Tungkal Ulu, Tungkal Ilir, Pengabuan, Betara, Merlung, Tebing Tinggi, Batang Asam, Renah Mendaluh, Muara
Papalik, Seberang Kota, Bram Itam, Kuala Betara, Senyerang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981552'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981552',
            'Peta Tanjung Jabung Timur, Atlas Tanjung Jabung Timur',
            NULL,
            '912.5981552 Peta Tanjung Jabung Timur, Atlas Tanjung Jabung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598155' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Muara Sabak Timur, Nipah Panjang, Mendahara, Rantau Rasau, Sadu, Dendang, Muara Sabak Barat, Kuala"},{"type":"note","text":"Jambi, Mendahara Ulu, Geragai, Berbak."},{"type":"note","text":"Peta Sumatera Selatan dan Bangka Belitung"},{"type":"note","text":"Peta Sumatera Selatan"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":20,"raw_title":"912.5981552 Peta Tanjung Jabung Timur, Atlas Tanjung Jabung Timur"}]'::jsonb,
            20,
            'Begitu juga peta/atlas Muara Sabak Timur, Nipah Panjang, Mendahara, Rantau Rasau, Sadu, Dendang, Muara Sabak Barat, Kuala
Jambi, Mendahara Ulu, Geragai, Berbak.
Peta Sumatera Selatan dan Bangka Belitung
Peta Sumatera Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981611'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981611',
            'Peta Ogan Komering Ulu dan sekitarnya, Atlas Ogan Komering Ulu dan sekitarnya',
            NULL,
            '912.5981611 Peta Ogan Komering Ulu dan sekitarnya, Atlas Ogan Komering Ulu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Ogan Komering Ulu Timur dan Ogan Komering Ulu Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":20,"raw_title":"912.5981611 Peta Ogan Komering Ulu dan sekitarnya, Atlas Ogan Komering Ulu dan sekitarnya"}]'::jsonb,
            20,
            'Begitu juga peta/atlas Ogan Komering Ulu Timur dan Ogan Komering Ulu Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981612'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981612',
            'Peta Pagar Alam dan sekitarnya, Atlas Pagar Alam dan sekitarnya',
            NULL,
            '912.5981612 Peta Pagar Alam dan sekitarnya, Atlas Pagar Alam dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lahat dan Empat Lawang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":21,"raw_title":"912.5981612 Peta Pagar Alam dan sekitarnya, Atlas Pagar Alam dan sekitarnya"}]'::jsonb,
            21,
            'Begitu juga peta/atlas Lahat dan Empat Lawang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981613'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981613',
            'Peta Lubuk Linggau dan sekitarnya, Atlas Lubuk Linggau dan sekitarnya.',
            NULL,
            '912.5981613 Peta Lubuk Linggau dan sekitarnya, Atlas Lubuk Linggau dan sekitarnya.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Musi Rawas dan Musi Rawas Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":21,"raw_title":"912.5981613 Peta Lubuk Linggau dan sekitarnya, Atlas Lubuk Linggau dan sekitarnya."}]'::jsonb,
            21,
            'Begitu juga peta/atlas Musi Rawas dan Musi Rawas Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981614'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981614',
            'Peta Prabumulih dan sekitarnya, Atlas Prabumulih dan sekitarnya',
            NULL,
            '912.5981614 Peta Prabumulih dan sekitarnya, Atlas Prabumulih dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Muara Enim, Penukal Abab Lematang Ilir."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":22,"raw_title":"912.5981614 Peta Prabumulih dan sekitarnya, Atlas Prabumulih dan sekitarnya"}]'::jsonb,
            22,
            'Begitu juga peta/atlas Muara Enim, Penukal Abab Lematang Ilir.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981615'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981615',
            'Peta Musi Banyuasin, Atlas Musi Banyuasin',
            NULL,
            '912.5981615 Peta Musi Banyuasin, Atlas Musi Banyuasin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sekayu, Lais, Sungai Keruh, Batang Hari Leko, Sanga Desa, Babat Toman, Sungai Lilin, Keluang, Bayung Lencir,"},{"type":"note","text":"Plakat Tinggi, Lalan, Tungkal Jaya, Lawang Wetan, Babat Supat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":22,"raw_title":"912.5981615 Peta Musi Banyuasin, Atlas Musi Banyuasin"}]'::jsonb,
            22,
            'Begitu juga peta/atlas Sekayu, Lais, Sungai Keruh, Batang Hari Leko, Sanga Desa, Babat Toman, Sungai Lilin, Keluang, Bayung Lencir,
Plakat Tinggi, Lalan, Tungkal Jaya, Lawang Wetan, Babat Supat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981616'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981616',
            'Peta Ogan Ilir dan Palembang, Atlas Ogan Ilir dan Palembang',
            NULL,
            '912.5981616 Peta Ogan Ilir dan Palembang, Atlas Ogan Ilir dan Palembang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":23,"raw_title":"912.5981616 Peta Ogan Ilir dan Palembang, Atlas Ogan Ilir dan Palembang"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981617'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981617',
            'Peta Banyuasin, Atlas Banyuasin',
            NULL,
            '912.5981617 Peta Banyuasin, Atlas Banyuasin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Banyuasin I, Banyuasin II, Banyuasin III, Pulau Rimau, Betung, Rambutan, Muara Padang, Muara Telang, Makarti"},{"type":"note","text":"Jaya, Talang Kelapa, Rantau Bayur, Tanjung Lago, Muara Sugihan, Air Salek, Tungkal Ilir, Suak Tapeh, Sembawa, Sumber Marga"},{"type":"note","text":"Telang, Air Kumbang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":23,"raw_title":"912.5981617 Peta Banyuasin, Atlas Banyuasin"}]'::jsonb,
            23,
            'Begitu juga peta/atlas Banyuasin I, Banyuasin II, Banyuasin III, Pulau Rimau, Betung, Rambutan, Muara Padang, Muara Telang, Makarti
Jaya, Talang Kelapa, Rantau Bayur, Tanjung Lago, Muara Sugihan, Air Salek, Tungkal Ilir, Suak Tapeh, Sembawa, Sumber Marga
Telang, Air Kumbang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981618'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981618',
            'Peta Ogan Komering Ilir, Atlas Ogan Komering Ilir',
            NULL,
            '912.5981618 Peta Ogan Komering Ilir, Atlas Ogan Komering Ilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tanjung Lubuk, Pedamaran, Mesuji, Kayu Agung, Sirah Pulau Padang, Tulung Selapan, Pampangan, Lempuing,"},{"type":"note","text":"Air Sugihan, Sungai Menang, Jejawi, Cengal, Pangkalan Lampam, Mesuji Makmur, Mesuji Raya, Lempuing Jaya, Teluk Gelam,"},{"type":"note","text":"Pedamaran Timur."},{"type":"note","text":"Peta Kepulauan Bangka Belitung"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":23,"raw_title":"912.5981618 Peta Ogan Komering Ilir, Atlas Ogan Komering Ilir"}]'::jsonb,
            23,
            'Begitu juga peta/atlas Tanjung Lubuk, Pedamaran, Mesuji, Kayu Agung, Sirah Pulau Padang, Tulung Selapan, Pampangan, Lempuing,
Air Sugihan, Sungai Menang, Jejawi, Cengal, Pangkalan Lampam, Mesuji Makmur, Mesuji Raya, Lempuing Jaya, Teluk Gelam,
Pedamaran Timur.
Peta Kepulauan Bangka Belitung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981631'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981631',
            'Peta Pangkal Pinang dan sekitarnya, Atlas Pangkal Pinang dan sekitarnya',
            NULL,
            '912.5981631 Peta Pangkal Pinang dan sekitarnya, Atlas Pangkal Pinang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598163' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bangka, Bangka Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":23,"raw_title":"912.5981631 Peta Pangkal Pinang dan sekitarnya, Atlas Pangkal Pinang dan sekitarnya"}]'::jsonb,
            23,
            'Begitu juga peta/atlas Bangka, Bangka Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981632',
            'Peta Bangka Selatan dan Bangka Tengah, Atlas Bangka Selatan dan Bangka Tengah',
            NULL,
            '912.5981632 Peta Bangka Selatan dan Bangka Tengah, Atlas Bangka Selatan dan Bangka Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598163' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":24,"raw_title":"912.5981632 Peta Bangka Selatan dan Bangka Tengah, Atlas Bangka Selatan dan Bangka Tengah"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981633'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981633',
            'Peta Belitung dan Belitung Timur, Atlas Belitung dan Belitung Timur',
            NULL,
            '912.5981633 Peta Belitung dan Belitung Timur, Atlas Belitung dan Belitung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598163' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":24,"raw_title":"912.5981633 Peta Belitung dan Belitung Timur, Atlas Belitung dan Belitung Timur"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981711'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981711',
            'Peta Bengkulu Utara, Atlas Bengkulu Utara',
            NULL,
            '912.5981711 Peta Bengkulu Utara, Atlas Bengkulu Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Enggano, Kerkap, Arga Makmur, Giri Mulya, Padang Jaya, Lais, Batik Nau, Ketahun, Napal Putih, Putri Hijau, Air"},{"type":"note","text":"Besi, Air Napal, Hulu Palik, Air Padang, Arma Jaya, Tanjungagung Palik, Ulok Kupai."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":25,"raw_title":"912.5981711 Peta Bengkulu Utara, Atlas Bengkulu Utara"}]'::jsonb,
            25,
            'Begitu juga peta/atlas Enggano, Kerkap, Arga Makmur, Giri Mulya, Padang Jaya, Lais, Batik Nau, Ketahun, Napal Putih, Putri Hijau, Air
Besi, Air Napal, Hulu Palik, Air Padang, Arma Jaya, Tanjungagung Palik, Ulok Kupai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981712'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981712',
            'Peta Bengkulu Tengah, Atlas Bengkulu Tengah',
            NULL,
            '912.5981712 Peta Bengkulu Tengah, Atlas Bengkulu Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Karang Tinggi, Pondok Kubang, Merigi Sakti, Merigi Kelindang, Taba Pananjung, Pagar Jati, Pematang Tiga,"},{"type":"note","text":"Pondok Kelapa, Talang Empat, Bang Haji."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":25,"raw_title":"912.5981712 Peta Bengkulu Tengah, Atlas Bengkulu Tengah"}]'::jsonb,
            25,
            'Begitu juga peta/atlas Karang Tinggi, Pondok Kubang, Merigi Sakti, Merigi Kelindang, Taba Pananjung, Pagar Jati, Pematang Tiga,
Pondok Kelapa, Talang Empat, Bang Haji.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981713'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981713',
            'Peta Mukomuko, Atlas Mukomuko',
            NULL,
            '912.5981713 Peta Mukomuko, Atlas Mukomuko',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lubuk Pinang, Kota Mukomuko, Teras Terunjam, Pondok Suguh, Ipuh, Malin Deman, Air Rami, Teramang Jaya,"},{"type":"note","text":"Selagan Raya, Penarik, XIV Koto, V Koto, Air Majunto, Air Dikit, Sungai Rumbai."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":25,"raw_title":"912.5981713 Peta Mukomuko, Atlas Mukomuko"}]'::jsonb,
            25,
            'Begitu juga peta/atlas Lubuk Pinang, Kota Mukomuko, Teras Terunjam, Pondok Suguh, Ipuh, Malin Deman, Air Rami, Teramang Jaya,
Selagan Raya, Penarik, XIV Koto, V Koto, Air Majunto, Air Dikit, Sungai Rumbai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981721'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981721',
            'Peta Kaur, Atlas Kaur',
            NULL,
            '912.5981721 Peta Kaur, Atlas Kaur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kinal, Tanjung Kemuning, Kaur Utara, Kaur Tengah, Kaur Selatan, Maje, Nasal, Semidang Gumay, Kelam"},{"type":"note","text":"Tengah, Luas, Muara Sahung, Tetap, Lungkang Kule, Padang Guci Hilir, Padang Guci Hulu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":25,"raw_title":"912.5981721 Peta Kaur, Atlas Kaur"}]'::jsonb,
            25,
            'Begitu juga peta/atlas Kinal, Tanjung Kemuning, Kaur Utara, Kaur Tengah, Kaur Selatan, Maje, Nasal, Semidang Gumay, Kelam
Tengah, Luas, Muara Sahung, Tetap, Lungkang Kule, Padang Guci Hilir, Padang Guci Hulu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981722'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981722',
            'Peta Bengkulu Selatan, Atlas Bengkulu Selatan',
            NULL,
            '912.5981722 Peta Bengkulu Selatan, Atlas Bengkulu Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kedurang, Seginim, Pino, Manna, Kota Manna, Pino Raya, Kedurang Ilir, Air Nipis, Ulu Manna, Bunga Mas, Pasar"},{"type":"note","text":"Manna."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":25,"raw_title":"912.5981722 Peta Bengkulu Selatan, Atlas Bengkulu Selatan"}]'::jsonb,
            25,
            'Begitu juga peta/atlas Kedurang, Seginim, Pino, Manna, Kota Manna, Pino Raya, Kedurang Ilir, Air Nipis, Ulu Manna, Bunga Mas, Pasar
Manna.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981723'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981723',
            'Peta Seluma, Atlas Seluma',
            NULL,
            '912.5981723 Peta Seluma, Atlas Seluma',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sukaraja, Seluma, Talo, Semidang Alas, Semidang Alas Maras, Air Periukan, Lubuk Sandi, Seluma Barat, Seluma"},{"type":"note","text":"Timur, Seluma Utara, Seluma Selatan, Talo Kecil, Ulu Talo, Ilir Talo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":25,"raw_title":"912.5981723 Peta Seluma, Atlas Seluma"}]'::jsonb,
            25,
            'Begitu juga peta/atlas Sukaraja, Seluma, Talo, Semidang Alas, Semidang Alas Maras, Air Periukan, Lubuk Sandi, Seluma Barat, Seluma
Timur, Seluma Utara, Seluma Selatan, Talo Kecil, Ulu Talo, Ilir Talo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981731'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981731',
            'Peta Kota Bengkulu, Atlas Kota Bengkulu',
            NULL,
            '912.5981731 Peta Kota Bengkulu, Atlas Kota Bengkulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Selebar, Gading Cempaka, Teluk Segara, Muara Bangka Hulu, Kampung Melayu, Ratu Agung, Ratu Samban,"},{"type":"note","text":"Sungai Serut, Singaran Pati."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":26,"raw_title":"912.5981731 Peta Kota Bengkulu, Atlas Kota Bengkulu"}]'::jsonb,
            26,
            'Begitu juga peta/atlas Selebar, Gading Cempaka, Teluk Segara, Muara Bangka Hulu, Kampung Melayu, Ratu Agung, Ratu Samban,
Sungai Serut, Singaran Pati.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981732'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981732',
            'Peta Kepahiang, Atlas Kepahiang',
            NULL,
            '912.5981732 Peta Kepahiang, Atlas Kepahiang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bermani Ilir, Ujan Mas, Tebat Karai, Kepahiang, Merigi, Kebawetan, Seberang Musi, Muara Kemumu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":26,"raw_title":"912.5981732 Peta Kepahiang, Atlas Kepahiang"}]'::jsonb,
            26,
            'Begitu juga peta/atlas Bermani Ilir, Ujan Mas, Tebat Karai, Kepahiang, Merigi, Kebawetan, Seberang Musi, Muara Kemumu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981733'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981733',
            'Peta Rejang Lebong, Atlas Rejang Lebong',
            NULL,
            '912.5981733 Peta Rejang Lebong, Atlas Rejang Lebong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Padang, Padang Ulak Tanding, Sindang Kelingi, Curup, Bermani Ulu, Selupu Rejang, Curup Utara, Curup"},{"type":"note","text":"Timur, Curup Selatan, Curup Tengah, Binduriang, Sindang Beliti Ulu, Sindang Dataran, Sindang Beliti Ilir, Bermani Ulu Raya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":26,"raw_title":"912.5981733 Peta Rejang Lebong, Atlas Rejang Lebong"}]'::jsonb,
            26,
            'Begitu juga peta/atlas Kota Padang, Padang Ulak Tanding, Sindang Kelingi, Curup, Bermani Ulu, Selupu Rejang, Curup Utara, Curup
Timur, Curup Selatan, Curup Tengah, Binduriang, Sindang Beliti Ulu, Sindang Dataran, Sindang Beliti Ilir, Bermani Ulu Raya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981734'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981734',
            'Peta Lebong, Atlas Lebong',
            NULL,
            '912.5981734 Peta Lebong, Atlas Lebong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lebong Utara, Lebong Atas, Lebong Tengah, Lebong Selatan, Rimbo Pengadang, Topos, Bingin Kuning, Lebong"},{"type":"note","text":"Sakti, Pelabai, Amen, Uram Jaya, Pinang Belapis."},{"type":"note","text":"Peta Lampung"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":26,"raw_title":"912.5981734 Peta Lebong, Atlas Lebong"}]'::jsonb,
            26,
            'Begitu juga peta/atlas Lebong Utara, Lebong Atas, Lebong Tengah, Lebong Selatan, Rimbo Pengadang, Topos, Bingin Kuning, Lebong
Sakti, Pelabai, Amen, Uram Jaya, Pinang Belapis.
Peta Lampung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981811',
            'Peta Lampung Barat, Atlas Lampung Barat',
            NULL,
            '912.5981811 Peta Lampung Barat, Atlas Lampung Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pesisir Selatan, Pesisir Tengah, Pesisir Utara, Balik Bukit, Sumber Jaya, Belalau, Way Tenong, Sekincau, Suoh,"},{"type":"note","text":"Batu Brak, Sukau, Karya Penggawa, Lemong, Bengkunat, Gedung Surian, Ngambur, Bangkunat Belimbing, Kebun Tebu, Air Hitam,"},{"type":"note","text":"Pagar Dewa, Batu Ketulis, Lumbok Seminung, Bandar Negeri Suoh, Way Krui, Krui Selatan, Pulaupisang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":26,"raw_title":"912.5981811 Peta Lampung Barat, Atlas Lampung Barat"}]'::jsonb,
            26,
            'Begitu juga peta/atlas Pesisir Selatan, Pesisir Tengah, Pesisir Utara, Balik Bukit, Sumber Jaya, Belalau, Way Tenong, Sekincau, Suoh,
Batu Brak, Sukau, Karya Penggawa, Lemong, Bengkunat, Gedung Surian, Ngambur, Bangkunat Belimbing, Kebun Tebu, Air Hitam,
Pagar Dewa, Batu Ketulis, Lumbok Seminung, Bandar Negeri Suoh, Way Krui, Krui Selatan, Pulaupisang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981812',
            'Peta Tanggamus, Atlas Tanggamus',
            NULL,
            '912.5981812 Peta Tanggamus, Atlas Tanggamus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Agung, Talang Padang, Wonosobo, Pulau Panggung, Cukuh Balak, Gading Rejo, Pugung, Semaka, Sumber"},{"type":"note","text":"Rejo, Ulu Belu, Pematang Sawa, Klumbayan, Kota Agung Barat, Kota Agung Timur, Gisting, Gunung Alip, Limau, Bandar Negeri"},{"type":"note","text":"Semuong, Air Naningan, Bulok, Klumbayan Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":27,"raw_title":"912.5981812 Peta Tanggamus, Atlas Tanggamus"}]'::jsonb,
            27,
            'Begitu juga peta/atlas Kota Agung, Talang Padang, Wonosobo, Pulau Panggung, Cukuh Balak, Gading Rejo, Pugung, Semaka, Sumber
Rejo, Ulu Belu, Pematang Sawa, Klumbayan, Kota Agung Barat, Kota Agung Timur, Gisting, Gunung Alip, Limau, Bandar Negeri
Semuong, Air Naningan, Bulok, Klumbayan Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981813',
            'Peta Pringsewu, Atlas Pringsewu',
            NULL,
            '912.5981813 Peta Pringsewu, Atlas Pringsewu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pringsewu, Gading Rejo, Ambarawa, Pardasuka, Pagelaran, Banyumas, Adiluwih, Sukoharjo, Pagelaran Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":27,"raw_title":"912.5981813 Peta Pringsewu, Atlas Pringsewu"}]'::jsonb,
            27,
            'Begitu juga peta/atlas Pringsewu, Gading Rejo, Ambarawa, Pardasuka, Pagelaran, Banyumas, Adiluwih, Sukoharjo, Pagelaran Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981821',
            'Peta Lampung Utara, Atlas Lampung Utara',
            NULL,
            '912.5981821 Peta Lampung Utara, Atlas Lampung Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bukit Kemuning, Kotabumi, Sungkai Selatan, Tanjung Raja, Abung Timur, Abung Barat, Abung Selatan, Sungkai"},{"type":"note","text":"Utara, Kotabumi Utara, Kotabumi Selatan, Abung Tengah, Abung Tinggi, Abung Semuli, Abung Surakarta, Muara Sungkai, Bunga"},{"type":"note","text":"Mayang, Hulu Sungkai, Sungkai Tengah, Abung Pekurun, Sungkai Jaya, Sungkai Barat, Abung Kunang, Blambangan Pagar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":27,"raw_title":"912.5981821 Peta Lampung Utara, Atlas Lampung Utara"}]'::jsonb,
            27,
            'Begitu juga peta/atlas Bukit Kemuning, Kotabumi, Sungkai Selatan, Tanjung Raja, Abung Timur, Abung Barat, Abung Selatan, Sungkai
Utara, Kotabumi Utara, Kotabumi Selatan, Abung Tengah, Abung Tinggi, Abung Semuli, Abung Surakarta, Muara Sungkai, Bunga
Mayang, Hulu Sungkai, Sungkai Tengah, Abung Pekurun, Sungkai Jaya, Sungkai Barat, Abung Kunang, Blambangan Pagar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981822',
            'Peta Way Kanan, Atlas Way Kanan',
            NULL,
            '912.5981822 Peta Way Kanan, Atlas Way Kanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Blambangan Umpu, Kasui, Banjit, Baradatu, Bahuga, Pakuan Ratu, Negeri Agung, Way Tuba, Rebang Tangkas,"},{"type":"note","text":"Gunung Labuhan, Negara Batin, Negeri Besar, Buay Bahuga, Bumi Agung."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":27,"raw_title":"912.5981822 Peta Way Kanan, Atlas Way Kanan"}]'::jsonb,
            27,
            'Begitu juga peta/atlas Blambangan Umpu, Kasui, Banjit, Baradatu, Bahuga, Pakuan Ratu, Negeri Agung, Way Tuba, Rebang Tangkas,
Gunung Labuhan, Negara Batin, Negeri Besar, Buay Bahuga, Bumi Agung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981831',
            'Peta Lampung Selatan, Atlas Lampung Selatan',
            NULL,
            '912.5981831 Peta Lampung Selatan, Atlas Lampung Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Natar, Tanjung Bintang, Kalianda, Sidomulyo, Katibung, Penengahan, Palas, Jati Agung, Ketapang, Sragi, Raja"},{"type":"note","text":"Basa, Candipuro, Merbau Mataram, Bakauheni, Tanjung Sari, Way Sulan, Way Panji."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":27,"raw_title":"912.5981831 Peta Lampung Selatan, Atlas Lampung Selatan"}]'::jsonb,
            27,
            'Begitu juga peta/atlas Natar, Tanjung Bintang, Kalianda, Sidomulyo, Katibung, Penengahan, Palas, Jati Agung, Ketapang, Sragi, Raja
Basa, Candipuro, Merbau Mataram, Bakauheni, Tanjung Sari, Way Sulan, Way Panji.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981832',
            'Peta Pesawaran, Atlas Pesawaran',
            NULL,
            '912.5981832 Peta Pesawaran, Atlas Pesawaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Gedong Tataan, Negeri Katon, Tegineneng, Way Lima, Padang Cermin, Punduh Pidada, Kedondong, Marga"},{"type":"note","text":"Punduh, Way Khilau."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":28,"raw_title":"912.5981832 Peta Pesawaran, Atlas Pesawaran"}]'::jsonb,
            28,
            'Begitu juga peta/atlas Gedong Tataan, Negeri Katon, Tegineneng, Way Lima, Padang Cermin, Punduh Pidada, Kedondong, Marga
Punduh, Way Khilau.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981833',
            'Peta Bandar Lampung, Atlas Bandar Lampung',
            NULL,
            '912.5981833 Peta Bandar Lampung, Atlas Bandar Lampung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kedaton, Sukarame, TanjungkarangBarat, Panjang, TanjungkarangTimur, Tanjungkarang Pusat, Telukbetung"},{"type":"note","text":"Selatan, Telukbetung Barat, Telukbetung Utara, Rajabasa, Tanjung Senang, Sukabumi, Kemiling, Labuhan Ratu, Way Halim,"},{"type":"note","text":"Langkapura, Enggal, Kedamaian, Telukbetung Timur, Bumi Waras."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":28,"raw_title":"912.5981833 Peta Bandar Lampung, Atlas Bandar Lampung"}]'::jsonb,
            28,
            'Begitu juga peta/atlas Kedaton, Sukarame, TanjungkarangBarat, Panjang, TanjungkarangTimur, Tanjungkarang Pusat, Telukbetung
Selatan, Telukbetung Barat, Telukbetung Utara, Rajabasa, Tanjung Senang, Sukabumi, Kemiling, Labuhan Ratu, Way Halim,
Langkapura, Enggal, Kedamaian, Telukbetung Timur, Bumi Waras.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981834',
            'Peta Metro, Atlas Metro',
            NULL,
            '912.5981834 Peta Metro, Atlas Metro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Metro Pusat, Metro Utara, Metro Barat, Metro Timur, Metro Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":28,"raw_title":"912.5981834 Peta Metro, Atlas Metro"}]'::jsonb,
            28,
            'Begitu juga peta/atlas Metro Pusat, Metro Utara, Metro Barat, Metro Timur, Metro Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981841',
            'Peta Lampung Timur, Atlas Lampung Timur',
            NULL,
            '912.5981841 Peta Lampung Timur, Atlas Lampung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598184' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sukadana, Labuhan Maringgai, Jabung, Pekalongan, Sekampung, Batanghari, Way Jepara, Purbolinggo, Raman"},{"type":"note","text":"Utara, Metro Kibang, Marga Tiga, Sekampung Udik, Batanghari Nuban, Bumi Agung, Bandar Sribhawono, Mataram Baru, Melinting,"},{"type":"note","text":"Gunung Pelindung, Pasir Sakti, Waway Karya, Labuhan Ratu, Braja Selebah, Way Bungur, Marga Sekampung."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":28,"raw_title":"912.5981841 Peta Lampung Timur, Atlas Lampung Timur"}]'::jsonb,
            28,
            'Begitu juga peta/atlas Sukadana, Labuhan Maringgai, Jabung, Pekalongan, Sekampung, Batanghari, Way Jepara, Purbolinggo, Raman
Utara, Metro Kibang, Marga Tiga, Sekampung Udik, Batanghari Nuban, Bumi Agung, Bandar Sribhawono, Mataram Baru, Melinting,
Gunung Pelindung, Pasir Sakti, Waway Karya, Labuhan Ratu, Braja Selebah, Way Bungur, Marga Sekampung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981842',
            'Peta Lampung Tengah, Atlas Lampung Tengah',
            NULL,
            '912.5981842 Peta Lampung Tengah, Atlas Lampung Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598184' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kalirejo, Bangun Rejo, Padang Ratu, Gunung Sugih, Trimurjo, Punggur, Terbanggi Besar, Seputih Raman,"},{"type":"note","text":"Rumbia, Seputih Banyak, Seputih Mataram, Seputih Surabaya, Terusan Nunyai, Bumi Ratu Nuban, Bekri, Seputih Agung, Way"},{"type":"note","text":"Pangubuan, Bandar Mataram, Pubian, Selagai Lingga, Anak Tuha, Sendang Agung, Kota Gajah, Bumi Nabung, Way Seputih, Bandar"},{"type":"note","text":"Surabaya, Anak Ratu Aji, Putra Rumbia."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":28,"raw_title":"912.5981842 Peta Lampung Tengah, Atlas Lampung Tengah"}]'::jsonb,
            28,
            'Begitu juga peta/atlas Kalirejo, Bangun Rejo, Padang Ratu, Gunung Sugih, Trimurjo, Punggur, Terbanggi Besar, Seputih Raman,
Rumbia, Seputih Banyak, Seputih Mataram, Seputih Surabaya, Terusan Nunyai, Bumi Ratu Nuban, Bekri, Seputih Agung, Way
Pangubuan, Bandar Mataram, Pubian, Selagai Lingga, Anak Tuha, Sendang Agung, Kota Gajah, Bumi Nabung, Way Seputih, Bandar
Surabaya, Anak Ratu Aji, Putra Rumbia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981851'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981851',
            'Peta Tulang Bawang, Atlas Tulang Bawang',
            NULL,
            '912.5981851 Peta Tulang Bawang, Atlas Tulang Bawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598185' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Menggala, Gedung Aji, Banjar Agung, Gedung Meneng, Rawa Jitu Selatan, Penawar Tama, Rawa Jitu Timur,"},{"type":"note","text":"Banjar Margo, Rawa Pitu, Penawar Aji, Dente Teladas, Meraksa Aji, Gedung Aji Baru, Banjar Baru, Menggala Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":29,"raw_title":"912.5981851 Peta Tulang Bawang, Atlas Tulang Bawang"}]'::jsonb,
            29,
            'Begitu juga peta/atlas Menggala, Gedung Aji, Banjar Agung, Gedung Meneng, Rawa Jitu Selatan, Penawar Tama, Rawa Jitu Timur,
Banjar Margo, Rawa Pitu, Penawar Aji, Dente Teladas, Meraksa Aji, Gedung Aji Baru, Banjar Baru, Menggala Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981852',
            'Peta Tulang Bawang Barat, Atlas Tulang Bawang Barat',
            NULL,
            '912.5981852 Peta Tulang Bawang Barat, Atlas Tulang Bawang Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598185' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tulang Bawang Tengah, Tumijajar, Tulang Bawang Udik, Gunung Terang, Gunung Agung, Way Kenanga, Lambu"},{"type":"note","text":"Kibang, Pagar Dewa."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":29,"raw_title":"912.5981852 Peta Tulang Bawang Barat, Atlas Tulang Bawang Barat"}]'::jsonb,
            29,
            'Begitu juga peta/atlas Tulang Bawang Tengah, Tumijajar, Tulang Bawang Udik, Gunung Terang, Gunung Agung, Way Kenanga, Lambu
Kibang, Pagar Dewa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5981853'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5981853',
            'Peta Mesuji, Atlas Mesuji',
            NULL,
            '912.5981853 Peta Mesuji, Atlas Mesuji',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598185' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mesuji, Mesuji Timur, Rawa Jitu Utara, Way Serdang, Simpang Pematang, Panca Jaya, Tanjung Raya."},{"type":"note","text":"Peta Jawa"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":29,"raw_title":"912.5981853 Peta Mesuji, Atlas Mesuji"}]'::jsonb,
            29,
            'Begitu juga peta/atlas Mesuji, Mesuji Timur, Rawa Jitu Utara, Way Serdang, Simpang Pematang, Panca Jaya, Tanjung Raya.
Peta Jawa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982311',
            'Peta Pandeglang, Atlas Pandeglang',
            NULL,
            '912.5982311 Peta Pandeglang, Atlas Pandeglang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sumur, Cimanggu, Cibaliung, Cikeusik, Cigeulis, Panimbang, Angsana, Munjul, Pagelaran, Bojong, Picung,"},{"type":"note","text":"Labuan, Menes, Saketi, Cipeucang, Jiput, Mandalawangi, Cimanuk, Kaduhejo, Banjar, Pandeglang, Cadasari, Cisata, Patia, Karang"},{"type":"note","text":"Tanjung, Cikedal, Cibitung, Carita, Sukaresmi, Mekarjaya, Sindangresmi, Pulosari, Koroncong, Majasari, Sobang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":30,"raw_title":"912.5982311 Peta Pandeglang, Atlas Pandeglang"}]'::jsonb,
            30,
            'Begitu juga peta/atlas Sumur, Cimanggu, Cibaliung, Cikeusik, Cigeulis, Panimbang, Angsana, Munjul, Pagelaran, Bojong, Picung,
Labuan, Menes, Saketi, Cipeucang, Jiput, Mandalawangi, Cimanuk, Kaduhejo, Banjar, Pandeglang, Cadasari, Cisata, Patia, Karang
Tanjung, Cikedal, Cibitung, Carita, Sukaresmi, Mekarjaya, Sindangresmi, Pulosari, Koroncong, Majasari, Sobang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982312',
            'Peta Lebak, Atlas Lebak',
            NULL,
            '912.5982312 Peta Lebak, Atlas Lebak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Malingping, Panggarangan, Bayah, Cipanas, Muncang, Leuwidamar, Bojongmanik, Gunungkencana, Banjarsari,"},{"type":"note","text":"Cileles, Cimarga, Sajira, Maja, Rangkasbitung, Warunggunung, Cijaku, Cikulur, Cibadak, Cibeber, Cilograng, Wanasalam, Sobang,"},{"type":"note","text":"Curug bitung, Kalanganyar, Lebakgedong, Cihara, Cirinten, Cigemlong."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":31,"raw_title":"912.5982312 Peta Lebak, Atlas Lebak"}]'::jsonb,
            31,
            'Begitu juga peta/atlas Malingping, Panggarangan, Bayah, Cipanas, Muncang, Leuwidamar, Bojongmanik, Gunungkencana, Banjarsari,
Cileles, Cimarga, Sajira, Maja, Rangkasbitung, Warunggunung, Cijaku, Cikulur, Cibadak, Cibeber, Cilograng, Wanasalam, Sobang,
Curug bitung, Kalanganyar, Lebakgedong, Cihara, Cirinten, Cigemlong.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982321',
            'Peta Kabupaten Tangerang, Atlas Kabupaten Tangerang',
            NULL,
            '912.5982321 Peta Kabupaten Tangerang, Atlas Kabupaten Tangerang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Balaraja, Jayanti, Tigaraksa, Jambe, Cisoka, Kresek, Kronjo, Mauk, Kemiri, Sukadiri, Rajeg, Pasar Kemis,"},{"type":"note","text":"Teluknaga, Kosambi, Pakuhaji, Sepatan, Curug, Cikupa, Panongan, Legok, Pagedangan, Cisauk, Sukamulya, Kelapa Dua, Sindang"},{"type":"note","text":"Jaya, Sepatan Timur, Solear, Gunung Kaler, Mekar Baru."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":31,"raw_title":"912.5982321 Peta Kabupaten Tangerang, Atlas Kabupaten Tangerang"}]'::jsonb,
            31,
            'Begitu juga peta/atlas Balaraja, Jayanti, Tigaraksa, Jambe, Cisoka, Kresek, Kronjo, Mauk, Kemiri, Sukadiri, Rajeg, Pasar Kemis,
Teluknaga, Kosambi, Pakuhaji, Sepatan, Curug, Cikupa, Panongan, Legok, Pagedangan, Cisauk, Sukamulya, Kelapa Dua, Sindang
Jaya, Sepatan Timur, Solear, Gunung Kaler, Mekar Baru.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982322',
            'Peta Kota Tangerang, Atlas Kota Tangerang',
            NULL,
            '912.5982322 Peta Kota Tangerang, Atlas Kota Tangerang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tangerang, Jatiuwung, Batuceper, Benda, Cipondoh, Ciledug, Karawaci, Periuk, Cibodas, Neglasari, Pinang,"},{"type":"note","text":"Karang Tengah, Larangan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":31,"raw_title":"912.5982322 Peta Kota Tangerang, Atlas Kota Tangerang"}]'::jsonb,
            31,
            'Begitu juga peta/atlas Tangerang, Jatiuwung, Batuceper, Benda, Cipondoh, Ciledug, Karawaci, Periuk, Cibodas, Neglasari, Pinang,
Karang Tengah, Larangan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982323',
            'Peta Tangerang Selatan, Atlas Tangerang Selatan',
            NULL,
            '912.5982323 Peta Tangerang Selatan, Atlas Tangerang Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Serpong, Serpong Utara, Pondok Aren, Ciputat, Ciputat Timur, Pamulang, Setu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":31,"raw_title":"912.5982323 Peta Tangerang Selatan, Atlas Tangerang Selatan"}]'::jsonb,
            31,
            'Begitu juga peta/atlas Serpong, Serpong Utara, Pondok Aren, Ciputat, Ciputat Timur, Pamulang, Setu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982331',
            'Peta Kabupaten Serang, Atlas Kabupaten Serang',
            NULL,
            '912.5982331 Peta Kabupaten Serang, Atlas Kabupaten Serang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kramatwatu, Waringinkurung, Bojonegara, Pulo Ampel, Ciruas, Kragilan, Pontang, Tirtayasa, Tanara, Cikande,"},{"type":"note","text":"Kibin, Carenang, Binuang, Petir, Tunjung Teja, Baros, Cikeusal, Pamarayan, Kopo, Jawilan, Ciomas, Pabuaran, Padarincang, Anyar,"},{"type":"note","text":"Cinangka, Mancak, Gunung Sari, Bandung, Lebak Wangi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":31,"raw_title":"912.5982331 Peta Kabupaten Serang, Atlas Kabupaten Serang"}]'::jsonb,
            31,
            'Begitu juga peta/atlas Kramatwatu, Waringinkurung, Bojonegara, Pulo Ampel, Ciruas, Kragilan, Pontang, Tirtayasa, Tanara, Cikande,
Kibin, Carenang, Binuang, Petir, Tunjung Teja, Baros, Cikeusal, Pamarayan, Kopo, Jawilan, Ciomas, Pabuaran, Padarincang, Anyar,
Cinangka, Mancak, Gunung Sari, Bandung, Lebak Wangi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982332',
            'Peta Kota Serang, Atlas Kota Serang',
            NULL,
            '912.5982332 Peta Kota Serang, Atlas Kota Serang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Serang, Kasamen, Walantaka, Curug, Cipucuk Jaya, Taktakan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":31,"raw_title":"912.5982332 Peta Kota Serang, Atlas Kota Serang"}]'::jsonb,
            31,
            'Begitu juga peta/atlas Serang, Kasamen, Walantaka, Curug, Cipucuk Jaya, Taktakan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982333'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982333',
            'Peta Cilegon, Atlas Cilegon',
            NULL,
            '912.5982333 Peta Cilegon, Atlas Cilegon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Cibeber, Cilegon, Pulomerak, Ciwandan, Jombang, Gerogol, Purwakarta, Citangkil."},{"type":"note","text":"Peta Jawa Barat"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":32,"raw_title":"912.5982333 Peta Cilegon, Atlas Cilegon"}]'::jsonb,
            32,
            'Begitu juga peta/atlas Cibeber, Cilegon, Pulomerak, Ciwandan, Jombang, Gerogol, Purwakarta, Citangkil.
Peta Jawa Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982411',
            'Peta Kabupaten Bogor, Atlas Kabupaten Bogor',
            NULL,
            '912.5982411 Peta Kabupaten Bogor, Atlas Kabupaten Bogor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Cibinong, Gunung Putri, Citeureup, Sukaraja, Babakan Madang, Jonggol, Cileungsi, Cariu, Sukamakmur, Parung,"},{"type":"note","text":"Gunung Sindur, Kemang, Bojong Gede, Leuwiliang, Ciampea, Cibungbulang, Pamijahan, Rumpin, Jasinga, Parung Panjang,"},{"type":"note","text":"Nanggung, Cigudeg, Tenjo, Ciawi, Cisarua, Megamendung, Caringin, Cijeruk, Ciomas, Dramaga, Tamansari, Klapanunggal, Ciseeng,"},{"type":"note","text":"Ranca Bungur, Sukajaya, Tanjungsari, Tajurhalang, Cigombong, Leuwisadeng, Tenjolaya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":32,"raw_title":"912.5982411 Peta Kabupaten Bogor, Atlas Kabupaten Bogor"}]'::jsonb,
            32,
            'Begitu juga peta/atlas Cibinong, Gunung Putri, Citeureup, Sukaraja, Babakan Madang, Jonggol, Cileungsi, Cariu, Sukamakmur, Parung,
Gunung Sindur, Kemang, Bojong Gede, Leuwiliang, Ciampea, Cibungbulang, Pamijahan, Rumpin, Jasinga, Parung Panjang,
Nanggung, Cigudeg, Tenjo, Ciawi, Cisarua, Megamendung, Caringin, Cijeruk, Ciomas, Dramaga, Tamansari, Klapanunggal, Ciseeng,
Ranca Bungur, Sukajaya, Tanjungsari, Tajurhalang, Cigombong, Leuwisadeng, Tenjolaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982412',
            'Peta Kota Bogor, Atlas Kota Bogor',
            NULL,
            '912.5982412 Peta Kota Bogor, Atlas Kota Bogor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bogor Selatan, Bogor Timur, Bogor Tengah, Bogor Barat, Bogor Utara, Tanah Sareal."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":32,"raw_title":"912.5982412 Peta Kota Bogor, Atlas Kota Bogor"}]'::jsonb,
            32,
            'Begitu juga peta/atlas Bogor Selatan, Bogor Timur, Bogor Tengah, Bogor Barat, Bogor Utara, Tanah Sareal.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982413'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982413',
            'Peta Depok, Kota Depok',
            NULL,
            '912.5982413 Peta Depok, Kota Depok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pancoran Mas, Cimanggis, Sawangan, Limo, Sukmajaya, Beji, Cipayung, Cilodong, Cinere, Tapos, Bojongsari."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":32,"raw_title":"912.5982413 Peta Depok, Kota Depok"}]'::jsonb,
            32,
            'Begitu juga peta/atlas Pancoran Mas, Cimanggis, Sawangan, Limo, Sukmajaya, Beji, Cipayung, Cilodong, Cinere, Tapos, Bojongsari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982414'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982414',
            'Peta Kabupaten Sukabumi, Atlas Kabupaten Sukabumi',
            NULL,
            '912.5982414 Peta Kabupaten Sukabumi, Atlas Kabupaten Sukabumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pelabuhan Ratu, Simpenan, Cikakak, Bantar Gadung, Cisolok, Cikidang, Lengkong, Jampang Tengah, Warung"},{"type":"note","text":"Kiara, Cikembar, Cibadak, Nagrak, Parung Kuda, Bojong Genteng, Parakan Salak, Cicurug, Cidahu, Kalapa Nunggal, Kabandungan,"},{"type":"note","text":"Waluran, Jampang Kulon, Ciemas, Kalibunder, Surade, Cibitung, Ciracap, Gunung Guruh, Cicantayan, Cisaat, Kadudampit, Caringin,"},{"type":"note","text":"Sukabumi, Sukaraja, Kebon Pedes, Cireunghas, Sukalarang, Pabuaran, Purabaya, Nyalindung, Geger Bitung, Sagaranten, Curug"},{"type":"note","text":"Kembar, Cidolog, Cidadap, Tegalbuleud, Cimanggu, Ciambar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":32,"raw_title":"912.5982414 Peta Kabupaten Sukabumi, Atlas Kabupaten Sukabumi"}]'::jsonb,
            32,
            'Begitu juga peta/atlas Pelabuhan Ratu, Simpenan, Cikakak, Bantar Gadung, Cisolok, Cikidang, Lengkong, Jampang Tengah, Warung
Kiara, Cikembar, Cibadak, Nagrak, Parung Kuda, Bojong Genteng, Parakan Salak, Cicurug, Cidahu, Kalapa Nunggal, Kabandungan,
Waluran, Jampang Kulon, Ciemas, Kalibunder, Surade, Cibitung, Ciracap, Gunung Guruh, Cicantayan, Cisaat, Kadudampit, Caringin,
Sukabumi, Sukaraja, Kebon Pedes, Cireunghas, Sukalarang, Pabuaran, Purabaya, Nyalindung, Geger Bitung, Sagaranten, Curug
Kembar, Cidolog, Cidadap, Tegalbuleud, Cimanggu, Ciambar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982415'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982415',
            'Peta Kota Sukabumi, Atlas Kota Sukabumi',
            NULL,
            '912.5982415 Peta Kota Sukabumi, Atlas Kota Sukabumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Gunung Puyuh, Cikole, Citamiang, Warudoyong, Baros, Lembursitu, Cibeureum."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":33,"raw_title":"912.5982415 Peta Kota Sukabumi, Atlas Kota Sukabumi"}]'::jsonb,
            33,
            'Begitu juga peta/atlas Gunung Puyuh, Cikole, Citamiang, Warudoyong, Baros, Lembursitu, Cibeureum.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982416'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982416',
            'Peta Cianjur, Atlas Cianjur',
            NULL,
            '912.5982416 Peta Cianjur, Atlas Cianjur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Cianjur, Warungkondang, Cibeber, Cilaku, Ciranjang, Bojongpicung, Karangtengah, Mande, Sukaluyu, Pacet,"},{"type":"note","text":"Cugenang, Cikalongkulon, Sukaresmi, Sukanagara, Campaka, Takokak, Kadupandak, Pagelaran, Tanggeung, Cibinong,"},{"type":"note","text":"Sindangbarang, Agrabinta, Cidaun, Naringgul, Campakamulya, Cikadu, Gekbrong, Cipanas, Cijati, Leles, Haurwangi, Pasirkuda."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":33,"raw_title":"912.5982416 Peta Cianjur, Atlas Cianjur"}]'::jsonb,
            33,
            'Begitu juga peta/atlas Cianjur, Warungkondang, Cibeber, Cilaku, Ciranjang, Bojongpicung, Karangtengah, Mande, Sukaluyu, Pacet,
Cugenang, Cikalongkulon, Sukaresmi, Sukanagara, Campaka, Takokak, Kadupandak, Pagelaran, Tanggeung, Cibinong,
Sindangbarang, Agrabinta, Cidaun, Naringgul, Campakamulya, Cikadu, Gekbrong, Cipanas, Cijati, Leles, Haurwangi, Pasirkuda.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982421',
            'Peta Kabupaten Bekasi, Atlas Kabupaten Bekasi',
            NULL,
            '912.5982421 Peta Kabupaten Bekasi, Atlas Kabupaten Bekasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tarumajaya, Babelan, Sukawangi, Tambelang, Tambun Utara, Tambun Selatan, Cibitung, Cikarang Barat,"},{"type":"note","text":"Cikarang Utara, Karang Bahagia, Cikarang Timur, Kedung Waringin, Pebayuran, Sukakarya, Sukatani, Cabangbungin, Muaragembong,"},{"type":"note","text":"Setu, Cikarang Selatan, Cikarang Pusat, Serang Baru, Cibarusah, Bojongmangu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":33,"raw_title":"912.5982421 Peta Kabupaten Bekasi, Atlas Kabupaten Bekasi"}]'::jsonb,
            33,
            'Begitu juga peta/atlas Tarumajaya, Babelan, Sukawangi, Tambelang, Tambun Utara, Tambun Selatan, Cibitung, Cikarang Barat,
Cikarang Utara, Karang Bahagia, Cikarang Timur, Kedung Waringin, Pebayuran, Sukakarya, Sukatani, Cabangbungin, Muaragembong,
Setu, Cikarang Selatan, Cikarang Pusat, Serang Baru, Cibarusah, Bojongmangu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982422',
            'Peta Kota Bekasi, Atlas Kota Bekasi',
            NULL,
            '912.5982422 Peta Kota Bekasi, Atlas Kota Bekasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bekasi Timur, Bekasi Barat, Bekasi Utara, Bekasi Selatan, Rawa Lumbu, Medan Satria, Bantar Gebang, Pondok"},{"type":"note","text":"Gede, Jatiasih, Jati Sempurna, Mustika Jaya, Pondok Melati."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":33,"raw_title":"912.5982422 Peta Kota Bekasi, Atlas Kota Bekasi"}]'::jsonb,
            33,
            'Begitu juga peta/atlas Bekasi Timur, Bekasi Barat, Bekasi Utara, Bekasi Selatan, Rawa Lumbu, Medan Satria, Bantar Gebang, Pondok
Gede, Jatiasih, Jati Sempurna, Mustika Jaya, Pondok Melati.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982423'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982423',
            'Peta Karawang, Atlas Karawang',
            NULL,
            '912.5982423 Peta Karawang, Atlas Karawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Karawang Barat, Pangkalan, Teluk jambe Timur, Ciampel, Klari, Rengasdengklok, Kutawaluya, Batujaya,"},{"type":"note","text":"Tirtajaya, Pedes, Cibuaya, Pakisjaya, Cikampek, Jatisari, Cilamaya Wetan, Tirtamulya, Telagasari, Rawamerta, Lemahabang,"},{"type":"note","text":"Tempuran, Majalaya, Jayakerta, Cilamaya Kulon, Banyusari, Kota Baru, Karawang Timur, Telukjambe Barat, Tegalwaru, Purwasari,"},{"type":"note","text":"Cilebar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":33,"raw_title":"912.5982423 Peta Karawang, Atlas Karawang"}]'::jsonb,
            33,
            'Begitu juga peta/atlas Karawang Barat, Pangkalan, Teluk jambe Timur, Ciampel, Klari, Rengasdengklok, Kutawaluya, Batujaya,
Tirtajaya, Pedes, Cibuaya, Pakisjaya, Cikampek, Jatisari, Cilamaya Wetan, Tirtamulya, Telagasari, Rawamerta, Lemahabang,
Tempuran, Majalaya, Jayakerta, Cilamaya Kulon, Banyusari, Kota Baru, Karawang Timur, Telukjambe Barat, Tegalwaru, Purwasari,
Cilebar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982425'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982425',
            'Peta Subang, Atlas Subang',
            NULL,
            '912.5982425 Peta Subang, Atlas Subang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sagalaherang, Cisalak, Subang, Kalijati, Pabuaran, Purwadadi, Pagaden, Binong, Ciasem, Pusakanagara,"},{"type":"note","text":"Pamanukan, Jalancagak, Blanakan, Tanjungsiang, Compreng, Patokbeusi, Cibogo, Cipunagara, Cijambe, Cipeunduey, Legonkulon,"},{"type":"note","text":"Cikaum, Serangpanjang, Sukasari, Tambakdahan, Kasomalang, Dawuan, Pagaden Barat, Ciater, Pusakajaya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":34,"raw_title":"912.5982425 Peta Subang, Atlas Subang"}]'::jsonb,
            34,
            'Begitu juga peta/atlas Sagalaherang, Cisalak, Subang, Kalijati, Pabuaran, Purwadadi, Pagaden, Binong, Ciasem, Pusakanagara,
Pamanukan, Jalancagak, Blanakan, Tanjungsiang, Compreng, Patokbeusi, Cibogo, Cipunagara, Cijambe, Cipeunduey, Legonkulon,
Cikaum, Serangpanjang, Sukasari, Tambakdahan, Kasomalang, Dawuan, Pagaden Barat, Ciater, Pusakajaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982431',
            'Peta Kabupaten Bandung, Atlas Kabupaten Bandung',
            NULL,
            '912.5982431 Peta Kabupaten Bandung, Atlas Kabupaten Bandung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Cileunyi, Cimenyan, Cilengkrang, Bojongsoang, Margahayu, Margaasih, Katapang, Dayeuhkolot, Banjaran,"},{"type":"note","text":"Pameungpeuk, Pangalengan, Arjasari, Cimaung, Cicalengka, Nagreg, Cikancung, Rancaekek, Ciparay, Pacet, Kertasari, Baleendah,"},{"type":"note","text":"Majalaya, Solokanjeruk, Paseh, Ibun, Soreang, Pasirjambu, Ciwidey, Rancabali, Cangkuang, Kutawaringin."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":34,"raw_title":"912.5982431 Peta Kabupaten Bandung, Atlas Kabupaten Bandung"}]'::jsonb,
            34,
            'Begitu juga peta/atlas Cileunyi, Cimenyan, Cilengkrang, Bojongsoang, Margahayu, Margaasih, Katapang, Dayeuhkolot, Banjaran,
Pameungpeuk, Pangalengan, Arjasari, Cimaung, Cicalengka, Nagreg, Cikancung, Rancaekek, Ciparay, Pacet, Kertasari, Baleendah,
Majalaya, Solokanjeruk, Paseh, Ibun, Soreang, Pasirjambu, Ciwidey, Rancabali, Cangkuang, Kutawaringin.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982432',
            'Peta Kota Bandung, Atlas Kota Bandung',
            NULL,
            '912.5982432 Peta Kota Bandung, Atlas Kota Bandung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sukasari, Coblong, Babakan Ciparay, Bojongloa Kaler, Andir, Cicendo, Sukajadi, Cidadap, Bandung Wetan,"},{"type":"note","text":"Astana Anyar, Regol, Batununggal, Lengkong, Cibeunying Kidul, Bandung Kulon, Kiaracondong, Bojongloa Kidul, Cibeunying Kaler,"},{"type":"note","text":"Sumur Bandung, Antapani, Bandung Kidul, Buahbatu, Rancasari, Arcamanik, Cibiru, Ujung Berung, Gedebage, Panyileukan, Cinambo,"},{"type":"note","text":"Mandalajati."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":34,"raw_title":"912.5982432 Peta Kota Bandung, Atlas Kota Bandung"}]'::jsonb,
            34,
            'Begitu juga peta/atlas Sukasari, Coblong, Babakan Ciparay, Bojongloa Kaler, Andir, Cicendo, Sukajadi, Cidadap, Bandung Wetan,
Astana Anyar, Regol, Batununggal, Lengkong, Cibeunying Kidul, Bandung Kulon, Kiaracondong, Bojongloa Kidul, Cibeunying Kaler,
Sumur Bandung, Antapani, Bandung Kidul, Buahbatu, Rancasari, Arcamanik, Cibiru, Ujung Berung, Gedebage, Panyileukan, Cinambo,
Mandalajati.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982433',
            'Peta Bandung Barat, Atlas Bandung Barat',
            NULL,
            '912.5982433 Peta Bandung Barat, Atlas Bandung Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lembang, Parongpong, Cisarua, Cikalongwetan, Cipeundeuy, Ngamprah, Cipatat, Padalarang, Batujajar,"},{"type":"note","text":"Cihampelas, Cililin, Cipongkor, Rongga, Sindangkerta, Gununghalu, Saguling."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":34,"raw_title":"912.5982433 Peta Bandung Barat, Atlas Bandung Barat"}]'::jsonb,
            34,
            'Begitu juga peta/atlas Lembang, Parongpong, Cisarua, Cikalongwetan, Cipeundeuy, Ngamprah, Cipatat, Padalarang, Batujajar,
Cihampelas, Cililin, Cipongkor, Rongga, Sindangkerta, Gununghalu, Saguling.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982434'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982434',
            'Peta Cimahi, Atlas Cimahi',
            NULL,
            '912.5982434 Peta Cimahi, Atlas Cimahi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Cimahi Selatan, Cimahi Tengah, Cimahi Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":35,"raw_title":"912.5982434 Peta Cimahi, Atlas Cimahi"}]'::jsonb,
            35,
            'Begitu juga peta/atlas Cimahi Selatan, Cimahi Tengah, Cimahi Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982441',
            'Peta Garut, Atlas Garut',
            NULL,
            '912.5982441 Peta Garut, Atlas Garut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Garut Kota, Karangpawitan, Wanaraja, Tarogong Kaler, Tarogong Kidul, Banyuresmi, Samarang, Pasirwangi,"},{"type":"note","text":"Leles, Kadungora, Leuwigoong, Cibatu, Kersamanah, Malangbong, Sukawening, Karangtengah, Bayongbong, Cigedug, Cilawu,"},{"type":"note","text":"Cisurupan, Sukaresmi, Cikajang, Banjarwangi, Singajaya, Cihurip, Peundeuy, Pameungpeuk, Cisompet, Cibalong, Cikelet, Bungbulang,"},{"type":"note","text":"Mekarmukti, Pakenjeng, Pamulihan, Cisewu, Caringin, Talegong, Bl. Limbangan, Selaawi, Cibiuk, Pangatikan, Sucinaraja."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":35,"raw_title":"912.5982441 Peta Garut, Atlas Garut"}]'::jsonb,
            35,
            'Begitu juga peta/atlas Garut Kota, Karangpawitan, Wanaraja, Tarogong Kaler, Tarogong Kidul, Banyuresmi, Samarang, Pasirwangi,
Leles, Kadungora, Leuwigoong, Cibatu, Kersamanah, Malangbong, Sukawening, Karangtengah, Bayongbong, Cigedug, Cilawu,
Cisurupan, Sukaresmi, Cikajang, Banjarwangi, Singajaya, Cihurip, Peundeuy, Pameungpeuk, Cisompet, Cibalong, Cikelet, Bungbulang,
Mekarmukti, Pakenjeng, Pamulihan, Cisewu, Caringin, Talegong, Bl. Limbangan, Selaawi, Cibiuk, Pangatikan, Sucinaraja.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982442',
            'Peta Banjar, Atlas Banjar',
            NULL,
            '912.5982442 Peta Banjar, Atlas Banjar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Banjar, Pataruman, Purwaharja, Langen Sari."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":35,"raw_title":"912.5982442 Peta Banjar, Atlas Banjar"}]'::jsonb,
            35,
            'Begitu juga peta/atlas Banjar, Pataruman, Purwaharja, Langen Sari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982443',
            'Peta Ciamis, Atlas Ciamis',
            NULL,
            '912.5982443 Peta Ciamis, Atlas Ciamis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Ciamis, Cikoneng, Cijeungjing, Sadananya, Cidolog, Cihaurbeuti, Panumbangan, Panjalu, Kawali, Panawangan,"},{"type":"note","text":"Pangandaran, Cipaku, Jatinagara, Rajadesa, Sukadana, Rancah, Tambaksari, Lakbok, Banjarsari, Pamarican, Cimaragas, Cisaga,"},{"type":"note","text":"Sindangkasih, Baregbeg, Sukamantri, Lumbung, Purwadadi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":35,"raw_title":"912.5982443 Peta Ciamis, Atlas Ciamis"}]'::jsonb,
            35,
            'Begitu juga peta/atlas Ciamis, Cikoneng, Cijeungjing, Sadananya, Cidolog, Cihaurbeuti, Panumbangan, Panjalu, Kawali, Panawangan,
Pangandaran, Cipaku, Jatinagara, Rajadesa, Sukadana, Rancah, Tambaksari, Lakbok, Banjarsari, Pamarican, Cimaragas, Cisaga,
Sindangkasih, Baregbeg, Sukamantri, Lumbung, Purwadadi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982444'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982444',
            'Peta Sumedang, Atlas Sumedang',
            NULL,
            '912.5982444 Peta Sumedang, Atlas Sumedang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Wado, Jatinunggal, Darmaraja, Cibugel, Cisitu, Situraja, Conggeang, Paseh, Surian, Buahdua, Tanjungsari,"},{"type":"note","text":"Sukasari, Pamulihan, Cimanggung, Jatinangor, Rancakalong, Sumedang Selatan, Sumedang Utara, Ganeas, Tanjungkerta,"},{"type":"note","text":"Tanjungmedar, Cimalaka, Cisarua, Tomo, Ujungjaya, Jatigede."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":35,"raw_title":"912.5982444 Peta Sumedang, Atlas Sumedang"}]'::jsonb,
            35,
            'Begitu juga peta/atlas Wado, Jatinunggal, Darmaraja, Cibugel, Cisitu, Situraja, Conggeang, Paseh, Surian, Buahdua, Tanjungsari,
Sukasari, Pamulihan, Cimanggung, Jatinangor, Rancakalong, Sumedang Selatan, Sumedang Utara, Ganeas, Tanjungkerta,
Tanjungmedar, Cimalaka, Cisarua, Tomo, Ujungjaya, Jatigede.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982445'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982445',
            'Peta Kabupaten Tasikmalaya, Atlas Kabupaten Tasikmalaya',
            NULL,
            '912.5982445 Peta Kabupaten Tasikmalaya, Atlas Kabupaten Tasikmalaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Cipatujah, Karangnunggal, Cikalong, Panca Tengah, Cikatomas, Cibalong, Parungponteng, Bantarkalong,"},{"type":"note","text":"Bojongasih, Culamega, Bojonggambir, Sodonghilir, Taraju, Salawu, Puspahiang, Tanjungjaya, Sukaraja, Salopa, Jatiwaras, Cineam,"},{"type":"note","text":"Karang Jaya, Manonjaya, Gunung Tanjung, Singaparna, Mangunreja, Sukarame, Cigalontang, Leuwisari, Padakembang, Sariwangi,"},{"type":"note","text":"Sukaratu, Cisayong, Sukahening, Rajapolah, Jamanis, Ciawi, Kadipaten, Pagerageung, Sukaresik."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":35,"raw_title":"912.5982445 Peta Kabupaten Tasikmalaya, Atlas Kabupaten Tasikmalaya"}]'::jsonb,
            35,
            'Begitu juga peta/atlas Cipatujah, Karangnunggal, Cikalong, Panca Tengah, Cikatomas, Cibalong, Parungponteng, Bantarkalong,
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982446'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982446',
            'Peta Kota Tasikmalaya, Atlas Kota Tasikmalaya',
            NULL,
            '912.5982446 Peta Kota Tasikmalaya, Atlas Kota Tasikmalaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Cihideung, Cipedes, Tawang, Indihiang, Kawalu, Cibeureum, Tamansari, Mangkubumi, Bungursari, Purbaratu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":36,"raw_title":"912.5982446 Peta Kota Tasikmalaya, Atlas Kota Tasikmalaya"}]'::jsonb,
            36,
            'Begitu juga peta/atlas Cihideung, Cipedes, Tawang, Indihiang, Kawalu, Cibeureum, Tamansari, Mangkubumi, Bungursari, Purbaratu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982447'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982447',
            'Peta Pangandaran, Atlas Pangandaran',
            NULL,
            '912.5982447 Peta Pangandaran, Atlas Pangandaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sidamulih, Parigi, Pangandaran, Padaherang, Mangunjaya, Langkaplancar, Kalipucang, Cimerak, Cijulang,"},{"type":"note","text":"Cigugur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":36,"raw_title":"912.5982447 Peta Pangandaran, Atlas Pangandaran"}]'::jsonb,
            36,
            'Begitu juga peta/atlas Sidamulih, Parigi, Pangandaran, Padaherang, Mangunjaya, Langkaplancar, Kalipucang, Cimerak, Cijulang,
Cigugur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982451'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982451',
            'Peta Kabupaten Cirebon, Atlas Kabupaten Cirebon',
            NULL,
            '912.5982451 Peta Kabupaten Cirebon, Atlas Kabupaten Cirebon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Waled, Ciledug, Losari, Pabedilan, Babakan, Karangsembung, Lemahabang, Susukan Lebak, Sedong,"},{"type":"note","text":"Astanajapura, Pangenan, Mundu, Beber, Talun, Sumber, Dukupuntang, Palimanan, Plumbon, Weru, Kedawung, Gunung Jati,"},{"type":"note","text":"Kapetakan, Klangenan, Arjawinangun, Panguragan, Ciwaringin, Susukan, Gegesik, Kaliwedi, Gebang, Depok, Pasaleman, Pabuaran,"},{"type":"note","text":"Karangwareng, Tengah Tani, Plered, Gempol, Greged, Suranenggala, Jamblang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":36,"raw_title":"912.5982451 Peta Kabupaten Cirebon, Atlas Kabupaten Cirebon"}]'::jsonb,
            36,
            'Begitu juga peta/atlas Waled, Ciledug, Losari, Pabedilan, Babakan, Karangsembung, Lemahabang, Susukan Lebak, Sedong,
Astanajapura, Pangenan, Mundu, Beber, Talun, Sumber, Dukupuntang, Palimanan, Plumbon, Weru, Kedawung, Gunung Jati,
Kapetakan, Klangenan, Arjawinangun, Panguragan, Ciwaringin, Susukan, Gegesik, Kaliwedi, Gebang, Depok, Pasaleman, Pabuaran,
Karangwareng, Tengah Tani, Plered, Gempol, Greged, Suranenggala, Jamblang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982452',
            'Peta Kota Cirebon, Atlas Kota Cirebon',
            NULL,
            '912.5982452 Peta Kota Cirebon, Atlas Kota Cirebon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kejaksan, Lemah Wungkuk, Harjamukti, Pekalipan, Kesambi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":36,"raw_title":"912.5982452 Peta Kota Cirebon, Atlas Kota Cirebon"}]'::jsonb,
            36,
            'Begitu juga peta/atlas Kejaksan, Lemah Wungkuk, Harjamukti, Pekalipan, Kesambi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982453'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982453',
            'Peta Indramayu, Atlas Indramayu',
            NULL,
            '912.5982453 Peta Indramayu, Atlas Indramayu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Haurgeulis, Kroya, Gabuswetan, Cikedung, Lelea, Bangodua, Widasari, Kertasemaya, Krangkeng, Karangampel,"},{"type":"note","text":"Juntinyuat, Sliyeg, Jatibarang, Balongan, Indramayu, Sindang, Cantigi, Lohbener, Arahan, Losarang, Kandanghaur, Bongas, Anjatan,"},{"type":"note","text":"Sukra, Gantar, Trisi, Sukagumiwang, Kedokan Bunder, Pasekan, Tukdana, Patrol."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":36,"raw_title":"912.5982453 Peta Indramayu, Atlas Indramayu"}]'::jsonb,
            36,
            'Begitu juga peta/atlas Haurgeulis, Kroya, Gabuswetan, Cikedung, Lelea, Bangodua, Widasari, Kertasemaya, Krangkeng, Karangampel,
Juntinyuat, Sliyeg, Jatibarang, Balongan, Indramayu, Sindang, Cantigi, Lohbener, Arahan, Losarang, Kandanghaur, Bongas, Anjatan,
Sukra, Gantar, Trisi, Sukagumiwang, Kedokan Bunder, Pasekan, Tukdana, Patrol.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982454'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982454',
            'Peta Kuningan, Atlas Kuningan',
            NULL,
            '912.5982454 Peta Kuningan, Atlas Kuningan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kadugede, Ciniru, Subang, Ciwaru, Cibingbin, Luragung, Lebakwangi, Garawangi, Kuningan, Ciawigebang,"},{"type":"note","text":"Cidahu, Jalaksana, Cilimus, Mandirancan, Selajambe, Kramatmulya, Darma, Cigugur, Pasawahan, Nusaherang, Cipicung, Pancalang,"},{"type":"note","text":"Japara, Cimahi, Cilebak, Hantara, Kalimanggis, Cibeureum, Karang Kancana, Maleber, Sindang Agung, Cigandamekar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":36,"raw_title":"912.5982454 Peta Kuningan, Atlas Kuningan"}]'::jsonb,
            36,
            'Begitu juga peta/atlas Kadugede, Ciniru, Subang, Ciwaru, Cibingbin, Luragung, Lebakwangi, Garawangi, Kuningan, Ciawigebang,
Cidahu, Jalaksana, Cilimus, Mandirancan, Selajambe, Kramatmulya, Darma, Cigugur, Pasawahan, Nusaherang, Cipicung, Pancalang,
Japara, Cimahi, Cilebak, Hantara, Kalimanggis, Cibeureum, Karang Kancana, Maleber, Sindang Agung, Cigandamekar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982455'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982455',
            'Peta Majalengka, Atlas Majalengka',
            NULL,
            '912.5982455 Peta Majalengka, Atlas Majalengka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lemahsugih, Bantarujeg, Cikijing, Talaga, Argapura, Maja, Majalengka, Sukahaji, Rajagaluh, Leuwimunding,"},{"type":"note","text":"Jatiwangi, Dawuan, Kadipaten, Kertajati, Jatitujuh, Ligung, Sumberjaya, Panyingkiran, Palasah, Cigasong, Sindangwangi, Banjaran,"},{"type":"note","text":"Cingambul, Kasokandel, Sindang, Malausma."},{"type":"note","text":"Peta Jawa Tengah"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":37,"raw_title":"912.5982455 Peta Majalengka, Atlas Majalengka"}]'::jsonb,
            37,
            'Begitu juga peta/atlas Lemahsugih, Bantarujeg, Cikijing, Talaga, Argapura, Maja, Majalengka, Sukahaji, Rajagaluh, Leuwimunding,
Jatiwangi, Dawuan, Kadipaten, Kertajati, Jatitujuh, Ligung, Sumberjaya, Panyingkiran, Palasah, Cigasong, Sindangwangi, Banjaran,
Cingambul, Kasokandel, Sindang, Malausma.
Peta Jawa Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982611'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982611',
            'Peta Kabupaten Tegal, Atlas Kabupaten Tegal',
            NULL,
            '912.5982611 Peta Kabupaten Tegal, Atlas Kabupaten Tegal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Margasari, Bumijawa, Bojong, Balapulang, Pagerbarang, Lebaksiu, Jatinegara, Kedungbanteng, Pangkah, Slawi,"},{"type":"note","text":"Adiwerna, Talang, Dukuhturi, Tarub, Kramat, Suradadi, Warureja, Dukuhwaru."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":37,"raw_title":"912.5982611 Peta Kabupaten Tegal, Atlas Kabupaten Tegal"}]'::jsonb,
            37,
            'Begitu juga peta/atlas Margasari, Bumijawa, Bojong, Balapulang, Pagerbarang, Lebaksiu, Jatinegara, Kedungbanteng, Pangkah, Slawi,
Adiwerna, Talang, Dukuhturi, Tarub, Kramat, Suradadi, Warureja, Dukuhwaru.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982612'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982612',
            'Peta Kota Tegal, Atlas Kota Tegal',
            NULL,
            '912.5982612 Peta Kota Tegal, Atlas Kota Tegal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tegal Barat, Tegal Timur, Tegal Selatan, Margadana."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":37,"raw_title":"912.5982612 Peta Kota Tegal, Atlas Kota Tegal"}]'::jsonb,
            37,
            'Begitu juga peta/atlas Tegal Barat, Tegal Timur, Tegal Selatan, Margadana.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982613'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982613',
            'Peta Brebes, Atlas Brebes',
            NULL,
            '912.5982613 Peta Brebes, Atlas Brebes',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Salem, Bantarkawung, Bumiayu, Paguyangan, Sirampog, Tonjong, Jatibarang, Wanasari, Brebes, Songgom,"},{"type":"note","text":"Kersana, Losari, Tanjung, Bulakamba, Larangan, Ketanggungan, Banjarharjo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":37,"raw_title":"912.5982613 Peta Brebes, Atlas Brebes"}]'::jsonb,
            37,
            'Begitu juga peta/atlas Salem, Bantarkawung, Bumiayu, Paguyangan, Sirampog, Tonjong, Jatibarang, Wanasari, Brebes, Songgom,
Kersana, Losari, Tanjung, Bulakamba, Larangan, Ketanggungan, Banjarharjo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982614'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982614',
            'Peta Pemalang, Atlas Pemalang',
            NULL,
            '912.5982614 Peta Pemalang, Atlas Pemalang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Moga, Pulosari, Belik, Watukumpul, Bodeh, Bantarbolang, Randudongkal, Pemalang, Taman, Petarukan,"},{"type":"note","text":"Ampelgading, Comal, Ulujami, Warungpring."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":37,"raw_title":"912.5982614 Peta Pemalang, Atlas Pemalang"}]'::jsonb,
            37,
            'Begitu juga peta/atlas Moga, Pulosari, Belik, Watukumpul, Bodeh, Bantarbolang, Randudongkal, Pemalang, Taman, Petarukan,
Ampelgading, Comal, Ulujami, Warungpring.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982621',
            'Peta Banyumas, Atlas Banyumas',
            NULL,
            '912.5982621 Peta Banyumas, Atlas Banyumas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lumbir, Wangon, Jatilawang, Rawalo, Kebasen, Kemranjen, Sumpiuh, Tambak, Somagede, Kalibagor,"},{"type":"note","text":"Banyumas, Purwojati, Ajibarang, Gumelar, Pekuncen, Cilongok, Karang Lewas, Sokaraja, Kembaran, Sumbang, Baturaden, Kedung"},{"type":"note","text":"Banteng, Purwokerto Selatan, Purwokerto Barat, Purwokerto Timur, Purwokerto Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":38,"raw_title":"912.5982621 Peta Banyumas, Atlas Banyumas"}]'::jsonb,
            38,
            'Begitu juga peta/atlas Lumbir, Wangon, Jatilawang, Rawalo, Kebasen, Kemranjen, Sumpiuh, Tambak, Somagede, Kalibagor,
Banyumas, Purwojati, Ajibarang, Gumelar, Pekuncen, Cilongok, Karang Lewas, Sokaraja, Kembaran, Sumbang, Baturaden, Kedung
Banteng, Purwokerto Selatan, Purwokerto Barat, Purwokerto Timur, Purwokerto Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982622',
            'Peta Cilacap, Atlas Cilacap',
            NULL,
            '912.5982622 Peta Cilacap, Atlas Cilacap',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kedungreja, Kesugihan, Adipala, Binangun, Nusawungu, Kroya, Maos, Jeruklegi, Kawunganten,"},{"type":"note","text":"Gandrungmangu, Sidareja, Karangpucung, Cimanggu, Majenang, Wanareja, Dayeuhluhur, Sampang, Cipari, Patimuan, Bantarsari,"},{"type":"note","text":"Cilacap Selatan, Cilacap Tengah, Cilacap Utara, Kampung Laut."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":38,"raw_title":"912.5982622 Peta Cilacap, Atlas Cilacap"}]'::jsonb,
            38,
            'Begitu juga peta/atlas Kedungreja, Kesugihan, Adipala, Binangun, Nusawungu, Kroya, Maos, Jeruklegi, Kawunganten,
Gandrungmangu, Sidareja, Karangpucung, Cimanggu, Majenang, Wanareja, Dayeuhluhur, Sampang, Cipari, Patimuan, Bantarsari,
Cilacap Selatan, Cilacap Tengah, Cilacap Utara, Kampung Laut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982623'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982623',
            'Peta Purbalingga, Atlas Purbalingga',
            NULL,
            '912.5982623 Peta Purbalingga, Atlas Purbalingga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kemangkon, Bukateja, Kejobong, Kaligondang, Purbalingga, Kalimanah,Kutasari, Mrebet, Bobotsari, Karangreja,"},{"type":"note","text":"Karanganyar, Karangmoncol, Rembang, Bojongsari, Padamara, Pengadegan, Karangjambu, Kertanegara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":38,"raw_title":"912.5982623 Peta Purbalingga, Atlas Purbalingga"}]'::jsonb,
            38,
            'Begitu juga peta/atlas Kemangkon, Bukateja, Kejobong, Kaligondang, Purbalingga, Kalimanah,Kutasari, Mrebet, Bobotsari, Karangreja,
Karanganyar, Karangmoncol, Rembang, Bojongsari, Padamara, Pengadegan, Karangjambu, Kertanegara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982631'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982631',
            'Peta Batang, Atlas Batang',
            NULL,
            '912.5982631 Peta Batang, Atlas Batang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Wonotunggal, Bandar, Blado, Reban, Bawang, Tersono, Gringsing, Limpung, Subah, Tulis, Batang, Warungasem,"},{"type":"note","text":"Kandeman, Pencalungan, Banyuputih."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":38,"raw_title":"912.5982631 Peta Batang, Atlas Batang"}]'::jsonb,
            38,
            'Begitu juga peta/atlas Wonotunggal, Bandar, Blado, Reban, Bawang, Tersono, Gringsing, Limpung, Subah, Tulis, Batang, Warungasem,
Kandeman, Pencalungan, Banyuputih.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982632',
            'Peta Kabupaten Pekalongan, Atlas Kabupaten Pekalongan',
            NULL,
            '912.5982632 Peta Kabupaten Pekalongan, Atlas Kabupaten Pekalongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kandangserang, Paninggaran, Lebakbarang, Petungkriyono, Talun, Doro, Karanganyar, Kajen, Kesesi, Sragi,"},{"type":"note","text":"Bojong, Wonopringgo, Kedungwuni, Buaran, Tirto, Wiradesa, Siwalan, Karangdadap, Wonokerto."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":38,"raw_title":"912.5982632 Peta Kabupaten Pekalongan, Atlas Kabupaten Pekalongan"}]'::jsonb,
            38,
            'Begitu juga peta/atlas Kandangserang, Paninggaran, Lebakbarang, Petungkriyono, Talun, Doro, Karanganyar, Kajen, Kesesi, Sragi,
Bojong, Wonopringgo, Kedungwuni, Buaran, Tirto, Wiradesa, Siwalan, Karangdadap, Wonokerto.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982633'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982633',
            'Peta Kota Pekalongan, Atlas Kota Pekalongan',
            NULL,
            '912.5982633 Peta Kota Pekalongan, Atlas Kota Pekalongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pekalongan Barat, Pekalongan Timur, Pekalongan Utara, Pekalongan Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":39,"raw_title":"912.5982633 Peta Kota Pekalongan, Atlas Kota Pekalongan"}]'::jsonb,
            39,
            'Begitu juga peta/atlas Pekalongan Barat, Pekalongan Timur, Pekalongan Utara, Pekalongan Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982634'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982634',
            'Peta Kendal, Atlas Kendal',
            NULL,
            '912.5982634 Peta Kendal, Atlas Kendal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Plantungan, Pageruyung, Sukorejo, Patean, Singorojo, Limbangan, Boja, Kaliwungu, Brangsong, Pegandon,"},{"type":"note","text":"Gemuh, Weleri, Cepiring, Patebon, Kendal, Rowosari, Kangkung, Ringinarum, Ngampel, Kaliwungu Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":39,"raw_title":"912.5982634 Peta Kendal, Atlas Kendal"}]'::jsonb,
            39,
            'Begitu juga peta/atlas Plantungan, Pageruyung, Sukorejo, Patean, Singorojo, Limbangan, Boja, Kaliwungu, Brangsong, Pegandon,
Gemuh, Weleri, Cepiring, Patebon, Kendal, Rowosari, Kangkung, Ringinarum, Ngampel, Kaliwungu Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982635'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982635',
            'Peta Banjarnegara, Atlas Banjarnegara',
            NULL,
            '912.5982635 Peta Banjarnegara, Atlas Banjarnegara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Susukan, Purworejo Klampok, Mandiraja, Purwonegoro, Bawang, Banjarnegara, Sigaluh, Madukara,"},{"type":"note","text":"Banjarmangu, Wanadadi, Rakit, Punggelan, Karangkobar, Pagentan, Pejawaran, Batur, Wanayasa, Kalibening, Pandanarum,"},{"type":"note","text":"Pagedongan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":39,"raw_title":"912.5982635 Peta Banjarnegara, Atlas Banjarnegara"}]'::jsonb,
            39,
            'Begitu juga peta/atlas Susukan, Purworejo Klampok, Mandiraja, Purwonegoro, Bawang, Banjarnegara, Sigaluh, Madukara,
Banjarmangu, Wanadadi, Rakit, Punggelan, Karangkobar, Pagentan, Pejawaran, Batur, Wanayasa, Kalibening, Pandanarum,
Pagedongan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982641'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982641',
            'Peta Purworejo, Atlas Purworejo',
            NULL,
            '912.5982641 Peta Purworejo, Atlas Purworejo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Grabag, Ngombol, Purwodadi, Bagelen, Kaligesing, Purworejo, Banyu Urip, Bayan, Kutoarjo, Butuh, Pituruh,"},{"type":"note","text":"Kemiri, Bruno, Gebang, Loano, Bener."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":39,"raw_title":"912.5982641 Peta Purworejo, Atlas Purworejo"}]'::jsonb,
            39,
            'Begitu juga peta/atlas Grabag, Ngombol, Purwodadi, Bagelen, Kaligesing, Purworejo, Banyu Urip, Bayan, Kutoarjo, Butuh, Pituruh,
Kemiri, Bruno, Gebang, Loano, Bener.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982642'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982642',
            'Peta Kebumen, Atlas Kebumen',
            NULL,
            '912.5982642 Peta Kebumen, Atlas Kebumen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Ayah, Buayan, Puring, Petanahan, Klirong, Buluspesantren, Ambal, Mirit, Prembun, Kutowinangun, Alian,"},{"type":"note","text":"Kebumen, Pejagoan, Sruweng, Adimulyo, Kuwarasan, Rowokele, Sempor, Gombong, Karanganyar, Karanggayam, Sadang, Bonorowo,"},{"type":"note","text":"Padureso, Poncowarno, Karangsambung."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":39,"raw_title":"912.5982642 Peta Kebumen, Atlas Kebumen"}]'::jsonb,
            39,
            'Begitu juga peta/atlas Ayah, Buayan, Puring, Petanahan, Klirong, Buluspesantren, Ambal, Mirit, Prembun, Kutowinangun, Alian,
Kebumen, Pejagoan, Sruweng, Adimulyo, Kuwarasan, Rowokele, Sempor, Gombong, Karanganyar, Karanggayam, Sadang, Bonorowo,
Padureso, Poncowarno, Karangsambung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982643'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982643',
            'Peta Wonosobo, Atlas Wonosobo',
            NULL,
            '912.5982643 Peta Wonosobo, Atlas Wonosobo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Wadaslintang, Kepil, Sapuran, Kaliwiro, Leksono, Selomerto, Kalikajar, Kertek, Wonosobo, Watumalang,"},{"type":"note","text":"Mojotengah, Garung, Kejajar, Sukoharjo, Kalibawang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":39,"raw_title":"912.5982643 Peta Wonosobo, Atlas Wonosobo"}]'::jsonb,
            39,
            'Begitu juga peta/atlas Wadaslintang, Kepil, Sapuran, Kaliwiro, Leksono, Selomerto, Kalikajar, Kertek, Wonosobo, Watumalang,
Mojotengah, Garung, Kejajar, Sukoharjo, Kalibawang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982644'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982644',
            'Peta Kabupaten Magelang, Atlas Kabupaten Magelang',
            NULL,
            '912.5982644 Peta Kabupaten Magelang, Atlas Kabupaten Magelang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Salaman, Borobudur, Ngluwar, Salam, Srumbung, Dukun, Sawangan, Muntilan, Mungkid, Mertoyudan, Tempuran,"},{"type":"note","text":"Kajoran, Kaliangkrik, Bandongan, Candimulyo, Pakis, Ngablak, Grabag, Tegalrejo, Secang, Windusari."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":40,"raw_title":"912.5982644 Peta Kabupaten Magelang, Atlas Kabupaten Magelang"}]'::jsonb,
            40,
            'Begitu juga peta/atlas Salaman, Borobudur, Ngluwar, Salam, Srumbung, Dukun, Sawangan, Muntilan, Mungkid, Mertoyudan, Tempuran,
Kajoran, Kaliangkrik, Bandongan, Candimulyo, Pakis, Ngablak, Grabag, Tegalrejo, Secang, Windusari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982645'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982645',
            'Peta Kota Magelang, Atlas Kota Magelang',
            NULL,
            '912.5982645 Peta Kota Magelang, Atlas Kota Magelang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Magelang Selatan, Magelang Utara, Magelang Tengah."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":40,"raw_title":"912.5982645 Peta Kota Magelang, Atlas Kota Magelang"}]'::jsonb,
            40,
            'Begitu juga peta/atlas Magelang Selatan, Magelang Utara, Magelang Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982651'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982651',
            'Peta Kabupaten Semarang, Atlas Kabupaten Semarang',
            NULL,
            '912.5982651 Peta Kabupaten Semarang, Atlas Kabupaten Semarang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Getasan, Tengaran, Susukan, Suruh, Pabelan, Tuntang, Banyubiru, Jambu, Sumowono, Ambarawa, Bawen,"},{"type":"note","text":"Bringin, Bergas, Pringapus, Bancak, aliwungu,Ungaran Barat, Ungaran Timur, Bandungan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":40,"raw_title":"912.5982651 Peta Kabupaten Semarang, Atlas Kabupaten Semarang"}]'::jsonb,
            40,
            'Begitu juga peta/atlas Getasan, Tengaran, Susukan, Suruh, Pabelan, Tuntang, Banyubiru, Jambu, Sumowono, Ambarawa, Bawen,
Bringin, Bergas, Pringapus, Bancak, aliwungu,Ungaran Barat, Ungaran Timur, Bandungan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982652'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982652',
            'Peta Kota Semarang, Atlas Kota Semarang',
            NULL,
            '912.5982652 Peta Kota Semarang, Atlas Kota Semarang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Semarang Tengah, Semarang Utara, Semarang Timur, Gayam Sari, Genuk, Pedurungan, Semarang Selatan,"},{"type":"note","text":"Candisari, Gajah Mungkur, Tembalang, Banyumanik, Gunungpati, Semarang Barat, Mijen, Ngaliyan, Tugu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":40,"raw_title":"912.5982652 Peta Kota Semarang, Atlas Kota Semarang"}]'::jsonb,
            40,
            'Begitu juga peta/atlas Semarang Tengah, Semarang Utara, Semarang Timur, Gayam Sari, Genuk, Pedurungan, Semarang Selatan,
Candisari, Gajah Mungkur, Tembalang, Banyumanik, Gunungpati, Semarang Barat, Mijen, Ngaliyan, Tugu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982653'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982653',
            'Peta Salatiga, Atlas Salatiga',
            NULL,
            '912.5982653 Peta Salatiga, Atlas Salatiga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sidorejo, Tingkir, Argomulyo, Sidomukti."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":40,"raw_title":"912.5982653 Peta Salatiga, Atlas Salatiga"}]'::jsonb,
            40,
            'Begitu juga peta/atlas Sidorejo, Tingkir, Argomulyo, Sidomukti.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982654'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982654',
            'Peta Temanggung, Atlas Temanggung',
            NULL,
            '912.5982654 Peta Temanggung, Atlas Temanggung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bulu, Tembarak, Temanggung, Pringsurat, Kaloran, Kandangan, Kedu, Parakan, Ngadirejo, Jumo, Tretep,"},{"type":"note","text":"Candiroto, Kranggan, Tlogomulyo, Selopampang, Bansari, Kledung, Bejen, Wonoboyo, Gemawang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":40,"raw_title":"912.5982654 Peta Temanggung, Atlas Temanggung"}]'::jsonb,
            40,
            'Begitu juga peta/atlas Bulu, Tembarak, Temanggung, Pringsurat, Kaloran, Kandangan, Kedu, Parakan, Ngadirejo, Jumo, Tretep,
Candiroto, Kranggan, Tlogomulyo, Selopampang, Bansari, Kledung, Bejen, Wonoboyo, Gemawang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982661'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982661',
            'Peta Kudus, Atlas Kudus',
            NULL,
            '912.5982661 Peta Kudus, Atlas Kudus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kaliwungu, Kudus, Jati, Undaan, Mejobo, Jekulo, Bae, Gebog, Dawe."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":41,"raw_title":"912.5982661 Peta Kudus, Atlas Kudus"}]'::jsonb,
            41,
            'Begitu juga peta/atlas Kaliwungu, Kudus, Jati, Undaan, Mejobo, Jekulo, Bae, Gebog, Dawe.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982662'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982662',
            'Peta Demak, Atlas Demak',
            NULL,
            '912.5982662 Peta Demak, Atlas Demak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mranggen, Karangawen, Guntur, Sayung, Karangtengah, Wonosalam, Dempet, Gajah, Karanganyar, Mijen,"},{"type":"note","text":"Demak, Bonang, Wedung, Kebonagung."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":41,"raw_title":"912.5982662 Peta Demak, Atlas Demak"}]'::jsonb,
            41,
            'Begitu juga peta/atlas Mranggen, Karangawen, Guntur, Sayung, Karangtengah, Wonosalam, Dempet, Gajah, Karanganyar, Mijen,
Demak, Bonang, Wedung, Kebonagung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982663'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982663',
            'Peta Jepara, Atlas Jepara',
            NULL,
            '912.5982663 Peta Jepara, Atlas Jepara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kedung, Pecangaan, Welahan, Mayong, Batealit, Jepara, Mlonggo, Bangsri, Keling, Karimun Jawa, Tahunan,"},{"type":"note","text":"Nalumsari, Kalinyamatan, Kembang, Pakis Aji, Donorojo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":41,"raw_title":"912.5982663 Peta Jepara, Atlas Jepara"}]'::jsonb,
            41,
            'Begitu juga peta/atlas Kedung, Pecangaan, Welahan, Mayong, Batealit, Jepara, Mlonggo, Bangsri, Keling, Karimun Jawa, Tahunan,
Nalumsari, Kalinyamatan, Kembang, Pakis Aji, Donorojo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982664'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982664',
            'Peta Pati, Atlas Pati',
            NULL,
            '912.5982664 Peta Pati, Atlas Pati',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sukolilo, Kayen, Tambakromo, Winong, Pucakwangi, Jaken, Batangan, Juwana, Jakenan, Pati, Gabus,"},{"type":"note","text":"Margorejo, Gembong, Tlogowungu, Wedarijaksa, Margoyoso, Gunungwungkal, Cluwak, Tayu, Dukuhseti, Trangkil."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":41,"raw_title":"912.5982664 Peta Pati, Atlas Pati"}]'::jsonb,
            41,
            'Begitu juga peta/atlas Sukolilo, Kayen, Tambakromo, Winong, Pucakwangi, Jaken, Batangan, Juwana, Jakenan, Pati, Gabus,
Margorejo, Gembong, Tlogowungu, Wedarijaksa, Margoyoso, Gunungwungkal, Cluwak, Tayu, Dukuhseti, Trangkil.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5982671'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5982671',
            'Peta Blora, Atlas Blora',
            NULL,
            '912.5982671 Peta Blora, Atlas Blora',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598267' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Jati, Randublatung, Kradenan, KedungTuban, Cepu, Sambong, Jiken, Jepon, Blora, Tunjungan, Banjarejo,"},{"type":"note","text":"Ngawen, Kunduran, Todanan, Bogorejo, Japah."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":41,"raw_title":"912.5982671 Peta Blora, Atlas Blora"}]'::jsonb,
            41,
            'Begitu juga peta/atlas Jati, Randublatung, Kradenan, KedungTuban, Cepu, Sambong, Jiken, Jepon, Blora, Tunjungan, Banjarejo,
Ngawen, Kunduran, Todanan, Bogorejo, Japah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [912.5981236 … 912.5982671] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
