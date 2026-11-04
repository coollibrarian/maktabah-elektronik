-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [959.81436 … 959.83222] (Bagian 25 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81436'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81436',
            'Sejarah Batam',
            NULL,
            '959.81436 Sejarah Batam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Belakang Padang, Batu Ampar, Sekupang, Nongsa, Bulang, Lubuk Baja, Sei Beduk, Galang, Bengkong, Batam"},{"type":"note","text":"Kota, Sagulung, Batu Aji."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":25,"raw_title":"959.81436 Sejarah Batam"}]'::jsonb,
            25,
            'Begitu juga sejarah Belakang Padang, Batu Ampar, Sekupang, Nongsa, Bulang, Lubuk Baja, Sei Beduk, Galang, Bengkong, Batam
Kota, Sagulung, Batu Aji.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81437'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81437',
            'Sejarah Tanjungpinang',
            NULL,
            '959.81437 Sejarah Tanjungpinang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tanjungpinang Barat, Tanjungpinang Timur, Tanjungpinang Kota, Bukit Bestari."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Jambi"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":26,"raw_title":"959.81437 Sejarah Tanjungpinang"}]'::jsonb,
            26,
            'Begitu juga sejarah Tanjungpinang Barat, Tanjungpinang Timur, Tanjungpinang Kota, Bukit Bestari.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Jambi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81511'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81511',
            'Sejarah Kerinci',
            NULL,
            '959.81511 Sejarah Kerinci',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Gunung Raya, Danau Kerinci, Sitinjau Laut, Air Hangat, Gunung Kerinci, Batang Merangin, Keliling Danau, Kayu"},{"type":"note","text":"Aro, Air Hangat Timur, Gunung Tujuh, Siulak, Depati Tujuh, Siulak Mukai, Kayu Aro Barat, Bukitkerman, Air Hangat Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":26,"raw_title":"959.81511 Sejarah Kerinci"}]'::jsonb,
            26,
            'Begitu juga sejarah Gunung Raya, Danau Kerinci, Sitinjau Laut, Air Hangat, Gunung Kerinci, Batang Merangin, Keliling Danau, Kayu
Aro, Air Hangat Timur, Gunung Tujuh, Siulak, Depati Tujuh, Siulak Mukai, Kayu Aro Barat, Bukitkerman, Air Hangat Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81512'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81512',
            'Sejarah Sungai Penuh',
            NULL,
            '959.81512 Sejarah Sungai Penuh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sungaipenuh, Pesisir Bukit, Hamparan Rawang, Tanah Kampung, Kumun Debai, Pondok Tinggi, Koto Baru,"},{"type":"note","text":"Sungaibungkal."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":26,"raw_title":"959.81512 Sejarah Sungai Penuh"}]'::jsonb,
            26,
            'Begitu juga sejarah Sungaipenuh, Pesisir Bukit, Hamparan Rawang, Tanah Kampung, Kumun Debai, Pondok Tinggi, Koto Baru,
Sungaibungkal.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81513'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81513',
            'Sejarah Merangin',
            NULL,
            '959.81513 Sejarah Merangin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Jangkat, Bangko, Muara Siau, Sungai Manau, Tabir, Pamenang, Tabir Ulu, Tabir Selatan, Lembah Masurai, Bangko"},{"type":"note","text":"Barat, Nalo Tatan, Batang Masumai, Pamenang Barat, Tabir Ilir, Tabir Timur, Renah Pembarap, Pangkalan Jambu, Sungai Tenang,"},{"type":"note","text":"Renah Pamenang, Pamenang Selatan, Margo Tabir, Tabir Lintas, Tabir Barat, Tiang Pumpung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":26,"raw_title":"959.81513 Sejarah Merangin"}]'::jsonb,
            26,
            'Begitu juga sejarah Jangkat, Bangko, Muara Siau, Sungai Manau, Tabir, Pamenang, Tabir Ulu, Tabir Selatan, Lembah Masurai, Bangko
Barat, Nalo Tatan, Batang Masumai, Pamenang Barat, Tabir Ilir, Tabir Timur, Renah Pembarap, Pangkalan Jambu, Sungai Tenang,
Renah Pamenang, Pamenang Selatan, Margo Tabir, Tabir Lintas, Tabir Barat, Tiang Pumpung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81521'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81521',
            'Sejarah Sarolangun',
            NULL,
            '959.81521 Sejarah Sarolangun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8152' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Batang Asai, Limun, Sarolangun, Pauh, Pelawan, Mandiangin, Air Hitam, Bathin VIII, Singkut, Cermin Nan Gedang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":27,"raw_title":"959.81521 Sejarah Sarolangun"}]'::jsonb,
            27,
            'Begitu juga sejarah Batang Asai, Limun, Sarolangun, Pauh, Pelawan, Mandiangin, Air Hitam, Bathin VIII, Singkut, Cermin Nan Gedang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81522'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81522',
            'Sejarah Batanghari',
            NULL,
            '959.81522 Sejarah Batanghari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8152' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mersam, Muara Tembesi, Muara Bulian, Batin XXIV, Pemayung, Maro Sebo Ulu, Bajubang, Maro Sebo Ilir."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":27,"raw_title":"959.81522 Sejarah Batanghari"}]'::jsonb,
            27,
            'Begitu juga sejarah Mersam, Muara Tembesi, Muara Bulian, Batin XXIV, Pemayung, Maro Sebo Ulu, Bajubang, Maro Sebo Ilir.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81531'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81531',
            'Sejarah Bungo',
            NULL,
            '959.81531 Sejarah Bungo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8153' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tanah Tumbuh, Rantau Pandan, Pasar Muaro Bungo, Jujuhan, Tanah Sepenggal, Pelepat, Limbur Lubuk"},{"type":"note","text":"Mengkuang, Muko-muko Bathin VII, Pelepat Ilir, Batin II Babeko, Bathin III, Bungo Dani, Rimbo Tengah, Bathin III Ulu, Bathin II"},{"type":"note","text":"Pelayang, Jujuhan Ilir, Tanah Sepenggal Lintas."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":27,"raw_title":"959.81531 Sejarah Bungo"}]'::jsonb,
            27,
            'Begitu juga sejarah Tanah Tumbuh, Rantau Pandan, Pasar Muaro Bungo, Jujuhan, Tanah Sepenggal, Pelepat, Limbur Lubuk
Mengkuang, Muko-muko Bathin VII, Pelepat Ilir, Batin II Babeko, Bathin III, Bungo Dani, Rimbo Tengah, Bathin III Ulu, Bathin II
Pelayang, Jujuhan Ilir, Tanah Sepenggal Lintas.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81532'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81532',
            'Sejarah Tebo',
            NULL,
            '959.81532 Sejarah Tebo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8153' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tebo Tengah, Tebo Ilir, Tebo Ulu, Rimbo Bujang, Sumay, VII Koto, Rimbo Ulu, Rimbo Ilir, Tengah Ilir, Serai"},{"type":"note","text":"Serumpun. VII Koto Ilir, Muara Tabir."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":27,"raw_title":"959.81532 Sejarah Tebo"}]'::jsonb,
            27,
            'Begitu juga sejarah Tebo Tengah, Tebo Ilir, Tebo Ulu, Rimbo Bujang, Sumay, VII Koto, Rimbo Ulu, Rimbo Ilir, Tengah Ilir, Serai
Serumpun. VII Koto Ilir, Muara Tabir.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81541'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81541',
            'Sejarah Kota Jambi',
            NULL,
            '959.81541 Sejarah Kota Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8154' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Telanaipura, Jambi Selatan, Jambi Timur, Pasar Jambi, Pelayangan, Danau Teluk, Kota Baru, Jelutung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":28,"raw_title":"959.81541 Sejarah Kota Jambi"}]'::jsonb,
            28,
            'Begitu juga sejarah Telanaipura, Jambi Selatan, Jambi Timur, Pasar Jambi, Pelayangan, Danau Teluk, Kota Baru, Jelutung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81542'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81542',
            'Sejarah Muaro Jambi',
            NULL,
            '959.81542 Sejarah Muaro Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8154' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Jambi Luar Kota, Sekernan, Kumpeh, Maro Sebo, Mestong, Kumpeh Ulu, Sungai Bahar, Sungai Gelam, Bahar"},{"type":"note","text":"Utara, Bahar Selatan, Taman Rajo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":28,"raw_title":"959.81542 Sejarah Muaro Jambi"}]'::jsonb,
            28,
            'Begitu juga sejarah Jambi Luar Kota, Sekernan, Kumpeh, Maro Sebo, Mestong, Kumpeh Ulu, Sungai Bahar, Sungai Gelam, Bahar
Utara, Bahar Selatan, Taman Rajo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81551'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81551',
            'Sejarah Tanjung Jabung Barat',
            NULL,
            '959.81551 Sejarah Tanjung Jabung Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8155' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tungkal Ulu, Tungkal Ilir, Pengabuan, Betara, Merlung, Tebing Tinggi, Batang Asam, Renah Mendaluh, Muara"},{"type":"note","text":"Papalik, Seberang Kota, Bram Itam, Kuala Betara, Senyerang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":28,"raw_title":"959.81551 Sejarah Tanjung Jabung Barat"}]'::jsonb,
            28,
            'Begitu juga sejarah Tungkal Ulu, Tungkal Ilir, Pengabuan, Betara, Merlung, Tebing Tinggi, Batang Asam, Renah Mendaluh, Muara
Papalik, Seberang Kota, Bram Itam, Kuala Betara, Senyerang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81552'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81552',
            'Sejarah Tanjung Jabung Timur',
            NULL,
            '959.81552 Sejarah Tanjung Jabung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8155' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Muara Sabak Timur, Nipah Panjang, Mendahara, Rantau Rasau, Sadu, Dendang, Muara Sabak Barat, Kuala Jambi,"},{"type":"note","text":"Mendahara Ulu, Geragai, Berbak."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Sumatera Selatan dan Bangka Belitung"},{"type":"note","text":"Sejarah Sumatera Selatan"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":28,"raw_title":"959.81552 Sejarah Tanjung Jabung Timur"}]'::jsonb,
            28,
            'Begitu juga sejarah Muara Sabak Timur, Nipah Panjang, Mendahara, Rantau Rasau, Sadu, Dendang, Muara Sabak Barat, Kuala Jambi,
Mendahara Ulu, Geragai, Berbak.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Sumatera Selatan dan Bangka Belitung
Sejarah Sumatera Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81611'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81611',
            'Sejarah Ogan Komering Ulu dan sekitarnya',
            NULL,
            '959.81611 Sejarah Ogan Komering Ulu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Ogan Komering Ulu Timur dan Ogan Komering Ulu Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":29,"raw_title":"959.81611 Sejarah Ogan Komering Ulu dan sekitarnya"}]'::jsonb,
            29,
            'Begitu juga sejarah Ogan Komering Ulu Timur dan Ogan Komering Ulu Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81612'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81612',
            'Sejarah Pagar Alam dan sekitarnya',
            NULL,
            '959.81612 Sejarah Pagar Alam dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lahat dan Empat Lawang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":30,"raw_title":"959.81612 Sejarah Pagar Alam dan sekitarnya"}]'::jsonb,
            30,
            'Begitu juga sejarah Lahat dan Empat Lawang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81613'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81613',
            'Sejarah Lubuk Linggau dan sekitarnya',
            NULL,
            '959.81613 Sejarah Lubuk Linggau dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Musi Rawas dan Musi Rawas Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":30,"raw_title":"959.81613 Sejarah Lubuk Linggau dan sekitarnya"}]'::jsonb,
            30,
            'Begitu juga sejarah Musi Rawas dan Musi Rawas Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81614'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81614',
            'Sejarah Prabumulih dan sekitarnya',
            NULL,
            '959.81614 Sejarah Prabumulih dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Muara Enim, Penukal Abab Lematang Ilir."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":31,"raw_title":"959.81614 Sejarah Prabumulih dan sekitarnya"}]'::jsonb,
            31,
            'Begitu juga sejarah Muara Enim, Penukal Abab Lematang Ilir.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81615'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81615',
            'Sejarah Musi Banyuasin',
            NULL,
            '959.81615 Sejarah Musi Banyuasin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sekayu, Lais, Sungai Keruh, Batang Hari Leko, Sanga Desa, Babat Toman, Sungai Lilin, Keluang, Bayung Lencir,"},{"type":"note","text":"Plakat Tinggi, Lalan, Tungkal Jaya, Lawang Wetan, Babat Supat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":32,"raw_title":"959.81615 Sejarah Musi Banyuasin"}]'::jsonb,
            32,
            'Begitu juga sejarah Sekayu, Lais, Sungai Keruh, Batang Hari Leko, Sanga Desa, Babat Toman, Sungai Lilin, Keluang, Bayung Lencir,
Plakat Tinggi, Lalan, Tungkal Jaya, Lawang Wetan, Babat Supat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81616'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81616',
            'Sejarah Ogan Ilir dan Palembang',
            NULL,
            '959.81616 Sejarah Ogan Ilir dan Palembang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":32,"raw_title":"959.81616 Sejarah Ogan Ilir dan Palembang"}]'::jsonb,
            32,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81617'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81617',
            'Sejarah Banyuasin',
            NULL,
            '959.81617 Sejarah Banyuasin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Banyuasin I, Banyuasin II, Banyuasin III, Pulau Rimau, Betung, Rambutan, Muara Padang, Muara Telang, Makarti"},{"type":"note","text":"Jaya, Talang Kelapa, Rantau Bayur, Tanjung Lago, Muara Sugihan, Air Salek, Tungkal Ilir, Suak Tapeh, Sembawa, Sumber Marga"},{"type":"note","text":"Telang, Air Kumbang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":32,"raw_title":"959.81617 Sejarah Banyuasin"}]'::jsonb,
            32,
            'Begitu juga sejarah Banyuasin I, Banyuasin II, Banyuasin III, Pulau Rimau, Betung, Rambutan, Muara Padang, Muara Telang, Makarti
Jaya, Talang Kelapa, Rantau Bayur, Tanjung Lago, Muara Sugihan, Air Salek, Tungkal Ilir, Suak Tapeh, Sembawa, Sumber Marga
Telang, Air Kumbang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81618'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81618',
            'Sejarah Ogan Komering Ilir',
            NULL,
            '959.81618 Sejarah Ogan Komering Ilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tanjung Lubuk, Pedamaran, Mesuji, Kayu Agung, Sirah Pulau Padang, Tulung Selapan, Pampangan, Lempuing, Air"},{"type":"note","text":"Sugihan, Sungai Menang, Jejawi, Cengal, Pangkalan Lampam, Mesuji Makmur, Mesuji Raya, Lempuing Jaya, Teluk Gelam, Pedamaran"},{"type":"note","text":"Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Kepulauan Bangka Belitung"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":33,"raw_title":"959.81618 Sejarah Ogan Komering Ilir"}]'::jsonb,
            33,
            'Begitu juga sejarah Tanjung Lubuk, Pedamaran, Mesuji, Kayu Agung, Sirah Pulau Padang, Tulung Selapan, Pampangan, Lempuing, Air
Sugihan, Sungai Menang, Jejawi, Cengal, Pangkalan Lampam, Mesuji Makmur, Mesuji Raya, Lempuing Jaya, Teluk Gelam, Pedamaran
Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Kepulauan Bangka Belitung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81631'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81631',
            'Sejarah Pangkal Pinang dan sekitarnya',
            NULL,
            '959.81631 Sejarah Pangkal Pinang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8163' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bangka, Bangka Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":33,"raw_title":"959.81631 Sejarah Pangkal Pinang dan sekitarnya"}]'::jsonb,
            33,
            'Begitu juga sejarah Bangka, Bangka Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81632',
            'Sejarah Bangka Selatan dan Bangka Tengah',
            NULL,
            '959.81632 Sejarah Bangka Selatan dan Bangka Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8163' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":34,"raw_title":"959.81632 Sejarah Bangka Selatan dan Bangka Tengah"}]'::jsonb,
            34,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81633'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81633',
            'Sejarah Belitung dan Belitung Timur',
            NULL,
            '959.81633 Sejarah Belitung dan Belitung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8163' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":34,"raw_title":"959.81633 Sejarah Belitung dan Belitung Timur"}]'::jsonb,
            34,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81711'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81711',
            'Sejarah Bengkulu Utara',
            NULL,
            '959.81711 Sejarah Bengkulu Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Enggano, Kerkap, Arga Makmur, Giri Mulya, Padang Jaya, Lais, Batik Nau, Ketahun, Napal Putih, Putri Hijau, Air"},{"type":"note","text":"Besi, Air Napal, Hulu Palik, Air Padang, Arma Jaya, Tanjungagung Palik, Ulok Kupai."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":35,"raw_title":"959.81711 Sejarah Bengkulu Utara"}]'::jsonb,
            35,
            'Begitu juga sejarah Enggano, Kerkap, Arga Makmur, Giri Mulya, Padang Jaya, Lais, Batik Nau, Ketahun, Napal Putih, Putri Hijau, Air
Besi, Air Napal, Hulu Palik, Air Padang, Arma Jaya, Tanjungagung Palik, Ulok Kupai.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81712'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81712',
            'Sejarah Bengkulu Tengah',
            NULL,
            '959.81712 Sejarah Bengkulu Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Karang Tinggi, Pondok Kubang, Merigi Sakti, Merigi Kelindang, Taba Pananjung, Pagar Jati, Pematang Tiga,"},{"type":"note","text":"Pondok Kelapa, Talang Empat, Bang Haji."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":35,"raw_title":"959.81712 Sejarah Bengkulu Tengah"}]'::jsonb,
            35,
            'Begitu juga sejarah Karang Tinggi, Pondok Kubang, Merigi Sakti, Merigi Kelindang, Taba Pananjung, Pagar Jati, Pematang Tiga,
Pondok Kelapa, Talang Empat, Bang Haji.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81713'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81713',
            'Sejarah Mukomuko',
            NULL,
            '959.81713 Sejarah Mukomuko',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lubuk Pinang, Kota Mukomuko, Teras Terunjam, Pondok Suguh, Ipuh, Malin Deman, Air Rami, Teramang Jaya,"},{"type":"note","text":"Selagan Raya, Penarik, XIV Koto, V Koto, Air Majunto, Air Dikit, Sungai Rumbai."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":35,"raw_title":"959.81713 Sejarah Mukomuko"}]'::jsonb,
            35,
            'Begitu juga sejarah Lubuk Pinang, Kota Mukomuko, Teras Terunjam, Pondok Suguh, Ipuh, Malin Deman, Air Rami, Teramang Jaya,
Selagan Raya, Penarik, XIV Koto, V Koto, Air Majunto, Air Dikit, Sungai Rumbai.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81721'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81721',
            'Sejarah Kaur',
            NULL,
            '959.81721 Sejarah Kaur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kinal, Tanjung Kemuning, Kaur Utara, Kaur Tengah, Kaur Selatan, Maje, Nasal, Semidang Gumay, Kelam Tengah,"},{"type":"note","text":"Luas, Muara Sahung, Tetap, Lungkang Kule, Padang Guci Hilir, Padang Guci Hulu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":35,"raw_title":"959.81721 Sejarah Kaur"}]'::jsonb,
            35,
            'Begitu juga sejarah Kinal, Tanjung Kemuning, Kaur Utara, Kaur Tengah, Kaur Selatan, Maje, Nasal, Semidang Gumay, Kelam Tengah,
Luas, Muara Sahung, Tetap, Lungkang Kule, Padang Guci Hilir, Padang Guci Hulu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81722'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81722',
            'Sejarah Bengkulu Selatan',
            NULL,
            '959.81722 Sejarah Bengkulu Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kedurang, Seginim, Pino, Manna, Kota Manna, Pino Raya, Kedurang Ilir, Air Nipis, Ulu Manna, Bunga Mas, Pasar"},{"type":"note","text":"Manna."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":35,"raw_title":"959.81722 Sejarah Bengkulu Selatan"}]'::jsonb,
            35,
            'Begitu juga sejarah Kedurang, Seginim, Pino, Manna, Kota Manna, Pino Raya, Kedurang Ilir, Air Nipis, Ulu Manna, Bunga Mas, Pasar
Manna.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81723'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81723',
            'Sejarah Seluma',
            NULL,
            '959.81723 Sejarah Seluma',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sukaraja, Seluma, Talo, Semidang Alas, Semidang Alas Maras, Air Periukan, Lubuk Sandi, Seluma Barat, Seluma"},{"type":"note","text":"Timur, Seluma Utara, Seluma Selatan, Talo Kecil, Ulu Talo, Ilir Talo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":36,"raw_title":"959.81723 Sejarah Seluma"}]'::jsonb,
            36,
            'Begitu juga sejarah Sukaraja, Seluma, Talo, Semidang Alas, Semidang Alas Maras, Air Periukan, Lubuk Sandi, Seluma Barat, Seluma
Timur, Seluma Utara, Seluma Selatan, Talo Kecil, Ulu Talo, Ilir Talo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81731'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81731',
            'Sejarah Kota Bengkulu',
            NULL,
            '959.81731 Sejarah Kota Bengkulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Selebar, Gading Cempaka, Teluk Segara, Muara Bangka Hulu, Kampung Melayu, Ratu Agung, Ratu Samban,"},{"type":"note","text":"Sungai Serut, Singaran Pati."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":36,"raw_title":"959.81731 Sejarah Kota Bengkulu"}]'::jsonb,
            36,
            'Begitu juga sejarah Selebar, Gading Cempaka, Teluk Segara, Muara Bangka Hulu, Kampung Melayu, Ratu Agung, Ratu Samban,
Sungai Serut, Singaran Pati.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81732'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81732',
            'Sejarah Kepahiang',
            NULL,
            '959.81732 Sejarah Kepahiang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bermani Ilir, Ujan Mas, Tebat Karai, Kepahiang, Merigi, Kebawetan, Seberang Musi, Muara Kemumu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":36,"raw_title":"959.81732 Sejarah Kepahiang"}]'::jsonb,
            36,
            'Begitu juga sejarah Bermani Ilir, Ujan Mas, Tebat Karai, Kepahiang, Merigi, Kebawetan, Seberang Musi, Muara Kemumu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81733'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81733',
            'Sejarah Rejang Lebong',
            NULL,
            '959.81733 Sejarah Rejang Lebong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Padang, Padang Ulak Tanding, Sindang Kelingi, Curup, Bermani Ulu, Selupu Rejang, Curup Utara, Curup"},{"type":"note","text":"Timur, Curup Selatan, Curup Tengah, Binduriang, Sindang Beliti Ulu, Sindang Dataran, Sindang Beliti Ilir, Bermani Ulu Raya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":36,"raw_title":"959.81733 Sejarah Rejang Lebong"}]'::jsonb,
            36,
            'Begitu juga sejarah Kota Padang, Padang Ulak Tanding, Sindang Kelingi, Curup, Bermani Ulu, Selupu Rejang, Curup Utara, Curup
Timur, Curup Selatan, Curup Tengah, Binduriang, Sindang Beliti Ulu, Sindang Dataran, Sindang Beliti Ilir, Bermani Ulu Raya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81734'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81734',
            'Sejarah Lebong',
            NULL,
            '959.81734 Sejarah Lebong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lebong Utara, Lebong Atas, Lebong Tengah, Lebong Selatan, Rimbo Pengadang, Topos, Bingin Kuning, Lebong"},{"type":"note","text":"Sakti, Pelabai, Amen, Uram Jaya, Pinang Belapis."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Lampung"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":36,"raw_title":"959.81734 Sejarah Lebong"}]'::jsonb,
            36,
            'Begitu juga sejarah Lebong Utara, Lebong Atas, Lebong Tengah, Lebong Selatan, Rimbo Pengadang, Topos, Bingin Kuning, Lebong
Sakti, Pelabai, Amen, Uram Jaya, Pinang Belapis.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Lampung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81811',
            'Sejarah Lampung Barat',
            NULL,
            '959.81811 Sejarah Lampung Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pesisir Selatan, Pesisir Tengah, Pesisir Utara, Balik Bukit, Sumber Jaya, Belalau, Way Tenong, Sekincau, Suoh,"},{"type":"note","text":"Batu Brak, Sukau, Karya Penggawa, Lemong, Bengkunat, Gedung Surian, Ngambur, Bangkunat Belimbing, Kebun Tebu, Air Hitam,"},{"type":"note","text":"Pagar Dewa, Batu Ketulis, Lumbok Seminung, Bandar Negeri Suoh, Way Krui, Krui Selatan, Pulaupisang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":37,"raw_title":"959.81811 Sejarah Lampung Barat"}]'::jsonb,
            37,
            'Begitu juga sejarah Pesisir Selatan, Pesisir Tengah, Pesisir Utara, Balik Bukit, Sumber Jaya, Belalau, Way Tenong, Sekincau, Suoh,
Batu Brak, Sukau, Karya Penggawa, Lemong, Bengkunat, Gedung Surian, Ngambur, Bangkunat Belimbing, Kebun Tebu, Air Hitam,
Pagar Dewa, Batu Ketulis, Lumbok Seminung, Bandar Negeri Suoh, Way Krui, Krui Selatan, Pulaupisang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81812',
            'Sejarah Tanggamus',
            NULL,
            '959.81812 Sejarah Tanggamus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Agung, Talang Padang, Wonosobo, Pulau Panggung, Cukuh Balak, Gading Rejo, Pugung, Semaka, Sumber"},{"type":"note","text":"Rejo, Ulu Belu, Pematang Sawa, Klumbayan, Kota Agung Barat, Kota Agung Timur, Gisting, Gunung Alip, Limau, Bandar Negeri"},{"type":"note","text":"Semuong, Air Naningan, Bulok, Klumbayan Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":37,"raw_title":"959.81812 Sejarah Tanggamus"}]'::jsonb,
            37,
            'Begitu juga sejarah Kota Agung, Talang Padang, Wonosobo, Pulau Panggung, Cukuh Balak, Gading Rejo, Pugung, Semaka, Sumber
Rejo, Ulu Belu, Pematang Sawa, Klumbayan, Kota Agung Barat, Kota Agung Timur, Gisting, Gunung Alip, Limau, Bandar Negeri
Semuong, Air Naningan, Bulok, Klumbayan Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81813',
            'Sejarah Pringsewu',
            NULL,
            '959.81813 Sejarah Pringsewu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pringsewu, Gading Rejo, Ambarawa, Pardasuka, Pagelaran, Banyumas, Adiluwih, Sukoharjo, Pagelaran Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":37,"raw_title":"959.81813 Sejarah Pringsewu"}]'::jsonb,
            37,
            'Begitu juga sejarah Pringsewu, Gading Rejo, Ambarawa, Pardasuka, Pagelaran, Banyumas, Adiluwih, Sukoharjo, Pagelaran Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81821',
            'Sejarah Lampung Utara',
            NULL,
            '959.81821 Sejarah Lampung Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bukit Kemuning, Kotabumi, Sungkai Selatan, Tanjung Raja, Abung Timur, Abung Barat, Abung Selatan, Sungkai"},{"type":"note","text":"Utara, Kotabumi Utara, Kotabumi Selatan, Abung Tengah, Abung Tinggi, Abung Semuli, Abung Surakarta, Muara Sungkai, Bunga"},{"type":"note","text":"Mayang, Hulu Sungkai, Sungkai Tengah, Abung Pekurun, Sungkai Jaya, Sungkai Barat, Abung Kunang, Blambangan Pagar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":38,"raw_title":"959.81821 Sejarah Lampung Utara"}]'::jsonb,
            38,
            'Begitu juga sejarah Bukit Kemuning, Kotabumi, Sungkai Selatan, Tanjung Raja, Abung Timur, Abung Barat, Abung Selatan, Sungkai
Utara, Kotabumi Utara, Kotabumi Selatan, Abung Tengah, Abung Tinggi, Abung Semuli, Abung Surakarta, Muara Sungkai, Bunga
Mayang, Hulu Sungkai, Sungkai Tengah, Abung Pekurun, Sungkai Jaya, Sungkai Barat, Abung Kunang, Blambangan Pagar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81822',
            'Sejarah Way Kanan',
            NULL,
            '959.81822 Sejarah Way Kanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Blambangan Umpu, Kasui, Banjit, Baradatu, Bahuga, Pakuan Ratu, Negeri Agung, Way Tuba, Rebang Tangkas,"},{"type":"note","text":"Gunung Labuhan, Negara Batin, Negeri Besar, Buay Bahuga, Bumi Agung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":38,"raw_title":"959.81822 Sejarah Way Kanan"}]'::jsonb,
            38,
            'Begitu juga sejarah Blambangan Umpu, Kasui, Banjit, Baradatu, Bahuga, Pakuan Ratu, Negeri Agung, Way Tuba, Rebang Tangkas,
Gunung Labuhan, Negara Batin, Negeri Besar, Buay Bahuga, Bumi Agung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81831',
            'Sejarah Lampung Selatan',
            NULL,
            '959.81831 Sejarah Lampung Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Natar, Tanjung Bintang, Kalianda, Sidomulyo, Katibung, Penengahan, Palas, Jati Agung, Ketapang, Sragi, Raja"},{"type":"note","text":"Basa, Candipuro, Merbau Mataram, Bakauheni, Tanjung Sari, Way Sulan, Way Panji."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":38,"raw_title":"959.81831 Sejarah Lampung Selatan"}]'::jsonb,
            38,
            'Begitu juga sejarah Natar, Tanjung Bintang, Kalianda, Sidomulyo, Katibung, Penengahan, Palas, Jati Agung, Ketapang, Sragi, Raja
Basa, Candipuro, Merbau Mataram, Bakauheni, Tanjung Sari, Way Sulan, Way Panji.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81832',
            'Sejarah Pesawaran',
            NULL,
            '959.81832 Sejarah Pesawaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Gedong Tataan, Negeri Katon, Tegineneng, Way Lima, Padang Cermin, Punduh Pidada, Kedondong, Marga"},{"type":"note","text":"Punduh, Way Khilau."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":38,"raw_title":"959.81832 Sejarah Pesawaran"}]'::jsonb,
            38,
            'Begitu juga sejarah Gedong Tataan, Negeri Katon, Tegineneng, Way Lima, Padang Cermin, Punduh Pidada, Kedondong, Marga
Punduh, Way Khilau.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81833',
            'Sejarah Bandar Lampung',
            NULL,
            '959.81833 Sejarah Bandar Lampung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kedaton, Sukarame, TanjungkarangBarat, Panjang, TanjungkarangTimur, Tanjungkarang Pusat, Telukbetung"},{"type":"note","text":"Selatan, Telukbetung Barat, Telukbetung Utara, Rajabasa, Tanjung Senang, Sukabumi, Kemiling, Labuhan Ratu, Way Halim,"},{"type":"note","text":"Langkapura, Enggal, Kedamaian, Telukbetung Timur, Bumi Waras."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":39,"raw_title":"959.81833 Sejarah Bandar Lampung"}]'::jsonb,
            39,
            'Begitu juga sejarah Kedaton, Sukarame, TanjungkarangBarat, Panjang, TanjungkarangTimur, Tanjungkarang Pusat, Telukbetung
Selatan, Telukbetung Barat, Telukbetung Utara, Rajabasa, Tanjung Senang, Sukabumi, Kemiling, Labuhan Ratu, Way Halim,
Langkapura, Enggal, Kedamaian, Telukbetung Timur, Bumi Waras.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81834',
            'Sejarah Metro',
            NULL,
            '959.81834 Sejarah Metro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Metro Pusat, Metro Utara, Metro Barat, Metro Timur, Metro Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":39,"raw_title":"959.81834 Sejarah Metro"}]'::jsonb,
            39,
            'Begitu juga sejarah Metro Pusat, Metro Utara, Metro Barat, Metro Timur, Metro Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81841',
            'Sejarah Lampung Timur',
            NULL,
            '959.81841 Sejarah Lampung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8184' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sukadana, Labuhan Maringgai, Jabung, Pekalongan, Sekampung, Batanghari, Way Jepara, Purbolinggo, Raman"},{"type":"note","text":"Utara, Metro Kibang, Marga Tiga, Sekampung Udik, Batanghari Nuban, Bumi Agung, Bandar Sribhawono, Mataram Baru, Melinting,"},{"type":"note","text":"Gunung Pelindung, Pasir Sakti, Waway Karya, Labuhan Ratu, Braja Selebah, Way Bungur, Marga Sekampung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":39,"raw_title":"959.81841 Sejarah Lampung Timur"}]'::jsonb,
            39,
            'Begitu juga sejarah Sukadana, Labuhan Maringgai, Jabung, Pekalongan, Sekampung, Batanghari, Way Jepara, Purbolinggo, Raman
Utara, Metro Kibang, Marga Tiga, Sekampung Udik, Batanghari Nuban, Bumi Agung, Bandar Sribhawono, Mataram Baru, Melinting,
Gunung Pelindung, Pasir Sakti, Waway Karya, Labuhan Ratu, Braja Selebah, Way Bungur, Marga Sekampung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81842',
            'Sejarah Lampung Tengah',
            NULL,
            '959.81842 Sejarah Lampung Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8184' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kalirejo, Bangun Rejo, Padang Ratu, Gunung Sugih, Trimurjo, Punggur, Terbanggi Besar, Seputih Raman, Rumbia,"},{"type":"note","text":"Seputih Banyak, Seputih Mataram, Seputih Surabaya, Terusan Nunyai, Bumi Ratu Nuban, Bekri, Seputih Agung, Way Pangubuan,"},{"type":"note","text":"Bandar Mataram, Pubian, Selagai Lingga, Anak Tuha, Sendang Agung, Kota Gajah, Bumi Nabung, Way Seputih, Bandar Surabaya,"},{"type":"note","text":"Anak Ratu Aji, Putra Rumbia."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":39,"raw_title":"959.81842 Sejarah Lampung Tengah"}]'::jsonb,
            39,
            'Begitu juga sejarah Kalirejo, Bangun Rejo, Padang Ratu, Gunung Sugih, Trimurjo, Punggur, Terbanggi Besar, Seputih Raman, Rumbia,
Seputih Banyak, Seputih Mataram, Seputih Surabaya, Terusan Nunyai, Bumi Ratu Nuban, Bekri, Seputih Agung, Way Pangubuan,
Bandar Mataram, Pubian, Selagai Lingga, Anak Tuha, Sendang Agung, Kota Gajah, Bumi Nabung, Way Seputih, Bandar Surabaya,
Anak Ratu Aji, Putra Rumbia.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81851'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81851',
            'Sejarah Tulang Bawang',
            NULL,
            '959.81851 Sejarah Tulang Bawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8185' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Menggala, Gedung Aji, Banjar Agung, Gedung Meneng, Rawa Jitu Selatan, Penawar Tama, Rawa Jitu Timur, Banjar"},{"type":"note","text":"Margo, Rawa Pitu, Penawar Aji, Dente Teladas, Meraksa Aji, Gedung Aji Baru, Banjar Baru, Menggala Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":40,"raw_title":"959.81851 Sejarah Tulang Bawang"}]'::jsonb,
            40,
            'Begitu juga sejarah Menggala, Gedung Aji, Banjar Agung, Gedung Meneng, Rawa Jitu Selatan, Penawar Tama, Rawa Jitu Timur, Banjar
Margo, Rawa Pitu, Penawar Aji, Dente Teladas, Meraksa Aji, Gedung Aji Baru, Banjar Baru, Menggala Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81852',
            'Sejarah Tulang Bawang Barat',
            NULL,
            '959.81852 Sejarah Tulang Bawang Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8185' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tulang Bawang Tengah, Tumijajar, Tulang Bawang Udik, Gunung Terang, Gunung Agung, Way Kenanga, Lambu"},{"type":"note","text":"Kibang, Pagar Dewa."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":40,"raw_title":"959.81852 Sejarah Tulang Bawang Barat"}]'::jsonb,
            40,
            'Begitu juga sejarah Tulang Bawang Tengah, Tumijajar, Tulang Bawang Udik, Gunung Terang, Gunung Agung, Way Kenanga, Lambu
Kibang, Pagar Dewa.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.81853'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.81853',
            'Sejarah Mesuji',
            NULL,
            '959.81853 Sejarah Mesuji',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8185' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mesuji, Mesuji Timur, Rawa Jitu Utara, Way Serdang, Simpang Pematang, Panca Jaya, Tanjung Raya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Jawa"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":40,"raw_title":"959.81853 Sejarah Mesuji"}]'::jsonb,
            40,
            'Begitu juga sejarah Mesuji, Mesuji Timur, Rawa Jitu Utara, Way Serdang, Simpang Pematang, Panca Jaya, Tanjung Raya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Jawa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82311',
            'Sejarah Pandeglang',
            NULL,
            '959.82311 Sejarah Pandeglang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sumur, Cimanggu, Cibaliung, Cikeusik, Cigeulis, Panimbang, Angsana, Munjul, Pagelaran, Bojong, Picung, Labuan,"},{"type":"note","text":"Menes, Saketi, Cipeucang, Jiput, Mandalawangi, Cimanuk, Kaduhejo, Banjar, Pandeglang, Cadasari, Cisata, Patia, Karang Tanjung,"},{"type":"note","text":"Cikedal, Cibitung, Carita, Sukaresmi, Mekarjaya, Sindangresmi, Pulosari, Koroncong, Majasari, Sobang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":42,"raw_title":"959.82311 Sejarah Pandeglang"}]'::jsonb,
            42,
            'Begitu juga sejarah Sumur, Cimanggu, Cibaliung, Cikeusik, Cigeulis, Panimbang, Angsana, Munjul, Pagelaran, Bojong, Picung, Labuan,
Menes, Saketi, Cipeucang, Jiput, Mandalawangi, Cimanuk, Kaduhejo, Banjar, Pandeglang, Cadasari, Cisata, Patia, Karang Tanjung,
Cikedal, Cibitung, Carita, Sukaresmi, Mekarjaya, Sindangresmi, Pulosari, Koroncong, Majasari, Sobang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82312',
            'Sejarah Lebak',
            NULL,
            '959.82312 Sejarah Lebak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Malingping, Panggarangan, Bayah, Cipanas, Muncang, Leuwidamar, Bojongmanik, Gunungkencana, Banjarsari,"},{"type":"note","text":"Cileles, Cimarga, Sajira, Maja, Rangkasbitung, Warunggunung, Cijaku, Cikulur, Cibadak, Cibeber, Cilograng, Wanasalam, Sobang,"},{"type":"note","text":"Curug bitung, Kalanganyar, Lebakgedong, Cihara, Cirinten, Cigemlong."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":42,"raw_title":"959.82312 Sejarah Lebak"}]'::jsonb,
            42,
            'Begitu juga sejarah Malingping, Panggarangan, Bayah, Cipanas, Muncang, Leuwidamar, Bojongmanik, Gunungkencana, Banjarsari,
Cileles, Cimarga, Sajira, Maja, Rangkasbitung, Warunggunung, Cijaku, Cikulur, Cibadak, Cibeber, Cilograng, Wanasalam, Sobang,
Curug bitung, Kalanganyar, Lebakgedong, Cihara, Cirinten, Cigemlong.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82321',
            'Sejarah Kabupaten Tangerang',
            NULL,
            '959.82321 Sejarah Kabupaten Tangerang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Balaraja, Jayanti, Tigaraksa, Jambe, Cisoka, Kresek, Kronjo, Mauk, Kemiri, Sukadiri, Rajeg, Pasar Kemis,"},{"type":"note","text":"Teluknaga, Kosambi, Pakuhaji, Sepatan, Curug, Cikupa, Panongan, Legok, Pagedangan, Cisauk, Sukamulya, Kelapa Dua, Sindang"},{"type":"note","text":"Jaya, Sepatan Timur, Solear, Gunung Kaler, Mekar Baru."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":43,"raw_title":"959.82321 Sejarah Kabupaten Tangerang"}]'::jsonb,
            43,
            'Begitu juga sejarah Balaraja, Jayanti, Tigaraksa, Jambe, Cisoka, Kresek, Kronjo, Mauk, Kemiri, Sukadiri, Rajeg, Pasar Kemis,
Teluknaga, Kosambi, Pakuhaji, Sepatan, Curug, Cikupa, Panongan, Legok, Pagedangan, Cisauk, Sukamulya, Kelapa Dua, Sindang
Jaya, Sepatan Timur, Solear, Gunung Kaler, Mekar Baru.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82322',
            'Sejarah Kota Tangerang',
            NULL,
            '959.82322 Sejarah Kota Tangerang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tangerang, Jatiuwung, Batuceper, Benda, Cipondoh, Ciledug, Karawaci, Periuk, Cibodas, Neglasari, Pinang,"},{"type":"note","text":"Karang Tengah, Larangan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":43,"raw_title":"959.82322 Sejarah Kota Tangerang"}]'::jsonb,
            43,
            'Begitu juga sejarah Tangerang, Jatiuwung, Batuceper, Benda, Cipondoh, Ciledug, Karawaci, Periuk, Cibodas, Neglasari, Pinang,
Karang Tengah, Larangan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82323',
            'Sejarah Tangerang Selatan',
            NULL,
            '959.82323 Sejarah Tangerang Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Serpong, Serpong Utara, Pondok Aren, Ciputat, Ciputat Timur, Pamulang, Setu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":43,"raw_title":"959.82323 Sejarah Tangerang Selatan"}]'::jsonb,
            43,
            'Begitu juga sejarah Serpong, Serpong Utara, Pondok Aren, Ciputat, Ciputat Timur, Pamulang, Setu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82331',
            'Sejarah Kabupaten Serang',
            NULL,
            '959.82331 Sejarah Kabupaten Serang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kramatwatu, Waringinkurung, Bojonegara, Pulo Ampel, Ciruas, Kragilan, Pontang, Tirtayasa, Tanara, Cikande,"},{"type":"note","text":"Kibin, Carenang, Binuang, Petir, Tunjung Teja, Baros, Cikeusal, Pamarayan, Kopo, Jawilan, Ciomas, Pabuaran, Padarincang, Anyar,"},{"type":"note","text":"Cinangka, Mancak, Gunung Sari, Bandung, Lebak Wangi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":43,"raw_title":"959.82331 Sejarah Kabupaten Serang"}]'::jsonb,
            43,
            'Begitu juga sejarah Kramatwatu, Waringinkurung, Bojonegara, Pulo Ampel, Ciruas, Kragilan, Pontang, Tirtayasa, Tanara, Cikande,
Kibin, Carenang, Binuang, Petir, Tunjung Teja, Baros, Cikeusal, Pamarayan, Kopo, Jawilan, Ciomas, Pabuaran, Padarincang, Anyar,
Cinangka, Mancak, Gunung Sari, Bandung, Lebak Wangi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82332',
            'Sejarah Kota Serang',
            NULL,
            '959.82332 Sejarah Kota Serang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Serang, Kasamen, Walantaka, Curug, Cipucuk Jaya, Taktakan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":44,"raw_title":"959.82332 Sejarah Kota Serang"}]'::jsonb,
            44,
            'Begitu juga sejarah Serang, Kasamen, Walantaka, Curug, Cipucuk Jaya, Taktakan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82333'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82333',
            'Sejarah Cilegon',
            NULL,
            '959.82333 Sejarah Cilegon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Cibeber, Cilegon, Pulomerak, Ciwandan, Jombang, Gerogol, Purwakarta, Citangkil."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Jawa Barat"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":44,"raw_title":"959.82333 Sejarah Cilegon"}]'::jsonb,
            44,
            'Begitu juga sejarah Cibeber, Cilegon, Pulomerak, Ciwandan, Jombang, Gerogol, Purwakarta, Citangkil.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Jawa Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82411',
            'Sejarah Kabupaten Bogor',
            NULL,
            '959.82411 Sejarah Kabupaten Bogor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Cibinong, Gunung Putri, Citeureup, Sukaraja, Babakan Madang, Jonggol, Cileungsi, Cariu, Sukamakmur, Parung,"},{"type":"note","text":"Gunung Sindur, Kemang, Bojong Gede, Leuwiliang, Ciampea, Cibungbulang, Pamijahan, Rumpin, Jasinga, Parung Panjang,"},{"type":"note","text":"Nanggung, Cigudeg, Tenjo, Ciawi, Cisarua, Megamendung, Caringin, Cijeruk, Ciomas, Dramaga, Tamansari, Klapanunggal, Ciseeng,"},{"type":"note","text":"Ranca Bungur, Sukajaya, Tanjungsari, Tajurhalang, Cigombong, Leuwisadeng, Tenjolaya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":44,"raw_title":"959.82411 Sejarah Kabupaten Bogor"}]'::jsonb,
            44,
            'Begitu juga sejarah Cibinong, Gunung Putri, Citeureup, Sukaraja, Babakan Madang, Jonggol, Cileungsi, Cariu, Sukamakmur, Parung,
Gunung Sindur, Kemang, Bojong Gede, Leuwiliang, Ciampea, Cibungbulang, Pamijahan, Rumpin, Jasinga, Parung Panjang,
Nanggung, Cigudeg, Tenjo, Ciawi, Cisarua, Megamendung, Caringin, Cijeruk, Ciomas, Dramaga, Tamansari, Klapanunggal, Ciseeng,
Ranca Bungur, Sukajaya, Tanjungsari, Tajurhalang, Cigombong, Leuwisadeng, Tenjolaya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82412',
            'Sejarah Kota Bogor',
            NULL,
            '959.82412 Sejarah Kota Bogor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bogor Selatan, Bogor Timur, Bogor Tengah, Bogor Barat, Bogor Utara, Tanah Sareal."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":44,"raw_title":"959.82412 Sejarah Kota Bogor"}]'::jsonb,
            44,
            'Begitu juga sejarah Bogor Selatan, Bogor Timur, Bogor Tengah, Bogor Barat, Bogor Utara, Tanah Sareal.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82413'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82413',
            'Sejarah Depok',
            NULL,
            '959.82413 Sejarah Depok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pancoran Mas, Cimanggis, Sawangan, Limo, Sukmajaya, Beji, Cipayung, Cilodong, Cinere, Tapos, Bojongsari."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":45,"raw_title":"959.82413 Sejarah Depok"}]'::jsonb,
            45,
            'Begitu juga sejarah Pancoran Mas, Cimanggis, Sawangan, Limo, Sukmajaya, Beji, Cipayung, Cilodong, Cinere, Tapos, Bojongsari.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82414'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82414',
            'Sejarah Kabupaten Sukabumi',
            NULL,
            '959.82414 Sejarah Kabupaten Sukabumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pelabuhan Ratu, Simpenan, Cikakak, Bantar Gadung, Cisolok, Cikidang, Lengkong, Jampang Tengah, Warung"},{"type":"note","text":"Kiara, Cikembar, Cibadak, Nagrak, Parung Kuda, Bojong Genteng, Parakan Salak, Cicurug, Cidahu, Kalapa Nunggal, Kabandungan,"},{"type":"note","text":"Waluran, Jampang Kulon, Ciemas, Kalibunder, Surade, Cibitung, Ciracap, Gunung Guruh, Cicantayan, Cisaat, Kadudampit, Caringin,"},{"type":"note","text":"Sukabumi, Sukaraja, Kebon Pedes, Cireunghas, Sukalarang, Pabuaran, Purabaya, Nyalindung, Geger Bitung, Sagaranten, Curug"},{"type":"note","text":"Kembar, Cidolog, Cidadap, Tegalbuleud, Cimanggu, Ciambar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":45,"raw_title":"959.82414 Sejarah Kabupaten Sukabumi"}]'::jsonb,
            45,
            'Begitu juga sejarah Pelabuhan Ratu, Simpenan, Cikakak, Bantar Gadung, Cisolok, Cikidang, Lengkong, Jampang Tengah, Warung
Kiara, Cikembar, Cibadak, Nagrak, Parung Kuda, Bojong Genteng, Parakan Salak, Cicurug, Cidahu, Kalapa Nunggal, Kabandungan,
Waluran, Jampang Kulon, Ciemas, Kalibunder, Surade, Cibitung, Ciracap, Gunung Guruh, Cicantayan, Cisaat, Kadudampit, Caringin,
Sukabumi, Sukaraja, Kebon Pedes, Cireunghas, Sukalarang, Pabuaran, Purabaya, Nyalindung, Geger Bitung, Sagaranten, Curug
Kembar, Cidolog, Cidadap, Tegalbuleud, Cimanggu, Ciambar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82415'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82415',
            'Sejarah Kota Sukabumi',
            NULL,
            '959.82415 Sejarah Kota Sukabumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Gunung Puyuh, Cikole, Citamiang, Warudoyong, Baros, Lembursitu, Cibeureum."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":45,"raw_title":"959.82415 Sejarah Kota Sukabumi"}]'::jsonb,
            45,
            'Begitu juga sejarah Gunung Puyuh, Cikole, Citamiang, Warudoyong, Baros, Lembursitu, Cibeureum.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82416'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82416',
            'Sejarah Cianjur',
            NULL,
            '959.82416 Sejarah Cianjur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Cianjur, Warungkondang, Cibeber, Cilaku, Ciranjang, Bojongpicung, Karangtengah, Mande, Sukaluyu, Pacet,"},{"type":"note","text":"Cugenang, Cikalongkulon, Sukaresmi, Sukanagara, Campaka, Takokak, Kadupandak, Pagelaran, Tanggeung, Cibinong,"},{"type":"note","text":"Sindangbarang, Agrabinta, Cidaun, Naringgul, Campakamulya, Cikadu, Gekbrong, Cipanas, Cijati, Leles, Haurwangi, Pasirkuda."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":45,"raw_title":"959.82416 Sejarah Cianjur"}]'::jsonb,
            45,
            'Begitu juga sejarah Cianjur, Warungkondang, Cibeber, Cilaku, Ciranjang, Bojongpicung, Karangtengah, Mande, Sukaluyu, Pacet,
Cugenang, Cikalongkulon, Sukaresmi, Sukanagara, Campaka, Takokak, Kadupandak, Pagelaran, Tanggeung, Cibinong,
Sindangbarang, Agrabinta, Cidaun, Naringgul, Campakamulya, Cikadu, Gekbrong, Cipanas, Cijati, Leles, Haurwangi, Pasirkuda.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82421',
            'Sejarah Kabupaten Bekasi',
            NULL,
            '959.82421 Sejarah Kabupaten Bekasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tarumajaya, Babelan, Sukawangi, Tambelang, Tambun Utara, Tambun Selatan, Cibitung, Cikarang Barat, Cikarang"},{"type":"note","text":"Utara, Karang Bahagia, Cikarang Timur, Kedung Waringin, Pebayuran, Sukakarya, Sukatani, Cabangbungin, Muaragembong, Setu,"},{"type":"note","text":"Cikarang Selatan, Cikarang Pusat, Serang Baru, Cibarusah, Bojongmangu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":45,"raw_title":"959.82421 Sejarah Kabupaten Bekasi"}]'::jsonb,
            45,
            'Begitu juga sejarah Tarumajaya, Babelan, Sukawangi, Tambelang, Tambun Utara, Tambun Selatan, Cibitung, Cikarang Barat, Cikarang
Utara, Karang Bahagia, Cikarang Timur, Kedung Waringin, Pebayuran, Sukakarya, Sukatani, Cabangbungin, Muaragembong, Setu,
Cikarang Selatan, Cikarang Pusat, Serang Baru, Cibarusah, Bojongmangu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82422',
            'Sejarah Kota Bekasi',
            NULL,
            '959.82422 Sejarah Kota Bekasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bekasi Timur, Bekasi Barat, Bekasi Utara, Bekasi Selatan, Rawa Lumbu, Medan Satria, Bantar Gebang, Pondok"},{"type":"note","text":"Gede, Jatiasih, Jati Sempurna, Mustika Jaya, Pondok Melati."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":46,"raw_title":"959.82422 Sejarah Kota Bekasi"}]'::jsonb,
            46,
            'Begitu juga sejarah Bekasi Timur, Bekasi Barat, Bekasi Utara, Bekasi Selatan, Rawa Lumbu, Medan Satria, Bantar Gebang, Pondok
Gede, Jatiasih, Jati Sempurna, Mustika Jaya, Pondok Melati.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82423'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82423',
            'Sejarah Karawang',
            NULL,
            '959.82423 Sejarah Karawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Karawang Barat, Pangkalan, Teluk jambe Timur, Ciampel, Klari, Rengasdengklok, Kutawaluya, Batujaya, Tirtajaya,"},{"type":"note","text":"Pedes, Cibuaya, Pakisjaya, Cikampek, Jatisari, Cilamaya Wetan, Tirtamulya, Telagasari, Rawamerta, Lemahabang, Tempuran,"},{"type":"note","text":"Majalaya, Jayakerta, Cilamaya Kulon, Banyusari, Kota Baru, Karawang Timur, Telukjambe Barat, Tegalwaru, Purwasari, Cilebar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":46,"raw_title":"959.82423 Sejarah Karawang"}]'::jsonb,
            46,
            'Begitu juga sejarah Karawang Barat, Pangkalan, Teluk jambe Timur, Ciampel, Klari, Rengasdengklok, Kutawaluya, Batujaya, Tirtajaya,
Pedes, Cibuaya, Pakisjaya, Cikampek, Jatisari, Cilamaya Wetan, Tirtamulya, Telagasari, Rawamerta, Lemahabang, Tempuran,
Majalaya, Jayakerta, Cilamaya Kulon, Banyusari, Kota Baru, Karawang Timur, Telukjambe Barat, Tegalwaru, Purwasari, Cilebar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82424'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82424',
            'Sejarah Purwakarta',
            NULL,
            '959.82424 Sejarah Purwakarta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Purwakarta, Campaka, Jatiluhur, Plered, Sukatani, Darangdan, Maniis, Tegalwaru, Wanayasa, Pasawahan, Bojong,"},{"type":"note","text":"Babakancikao, Bungursari, Cibatu, Sukasari, Pondoksalam, Kiarapedes."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":46,"raw_title":"959.82424 Sejarah Purwakarta"}]'::jsonb,
            46,
            'Begitu juga sejarah Purwakarta, Campaka, Jatiluhur, Plered, Sukatani, Darangdan, Maniis, Tegalwaru, Wanayasa, Pasawahan, Bojong,
Babakancikao, Bungursari, Cibatu, Sukasari, Pondoksalam, Kiarapedes.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82425'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82425',
            'Sejarah Subang',
            NULL,
            '959.82425 Sejarah Subang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sagalaherang, Cisalak, Subang, Kalijati, Pabuaran, Purwadadi, Pagaden, Binong, Ciasem, Pusakanagara,"},{"type":"note","text":"Pamanukan, Jalancagak, Blanakan, Tanjungsiang, Compreng, Patokbeusi, Cibogo, Cipunagara, Cijambe, Cipeunduey, Legonkulon,"},{"type":"note","text":"Cikaum, Serangpanjang, Sukasari, Tambakdahan, Kasomalang, Dawuan, Pagaden Barat, Ciater, Pusakajaya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":46,"raw_title":"959.82425 Sejarah Subang"}]'::jsonb,
            46,
            'Begitu juga sejarah Sagalaherang, Cisalak, Subang, Kalijati, Pabuaran, Purwadadi, Pagaden, Binong, Ciasem, Pusakanagara,
Pamanukan, Jalancagak, Blanakan, Tanjungsiang, Compreng, Patokbeusi, Cibogo, Cipunagara, Cijambe, Cipeunduey, Legonkulon,
Cikaum, Serangpanjang, Sukasari, Tambakdahan, Kasomalang, Dawuan, Pagaden Barat, Ciater, Pusakajaya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82431',
            'Sejarah Kabupaten Bandung',
            NULL,
            '959.82431 Sejarah Kabupaten Bandung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Cileunyi, Cimenyan, Cilengkrang, Bojongsoang, Margahayu, Margaasih, Katapang, Dayeuhkolot, Banjaran,"},{"type":"note","text":"Pameungpeuk, Pangalengan, Arjasari, Cimaung, Cicalengka, Nagreg, Cikancung, Rancaekek, Ciparay, Pacet, Kertasari, Baleendah,"},{"type":"note","text":"Majalaya, Solokanjeruk, Paseh, Ibun, Soreang, Pasirjambu, Ciwidey, Rancabali, Cangkuang, Kutawaringin."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":47,"raw_title":"959.82431 Sejarah Kabupaten Bandung"}]'::jsonb,
            47,
            'Begitu juga sejarah Cileunyi, Cimenyan, Cilengkrang, Bojongsoang, Margahayu, Margaasih, Katapang, Dayeuhkolot, Banjaran,
Pameungpeuk, Pangalengan, Arjasari, Cimaung, Cicalengka, Nagreg, Cikancung, Rancaekek, Ciparay, Pacet, Kertasari, Baleendah,
Majalaya, Solokanjeruk, Paseh, Ibun, Soreang, Pasirjambu, Ciwidey, Rancabali, Cangkuang, Kutawaringin.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82432',
            'Sejarah Kota Bandung',
            NULL,
            '959.82432 Sejarah Kota Bandung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sukasari, Coblong, Babakan Ciparay, Bojongloa Kaler, Andir, Cicendo, Sukajadi, Cidadap, Bandung Wetan, Astana"},{"type":"note","text":"Anyar, Regol, Batununggal, Lengkong, Cibeunying Kidul, Bandung Kulon, Kiaracondong, Bojongloa Kidul, Cibeunying Kaler, Sumur"},{"type":"note","text":"Bandung, Antapani, Bandung Kidul, Buahbatu, Rancasari, Arcamanik, Cibiru, Ujung Berung, Gedebage, Panyileukan, Cinambo,"},{"type":"note","text":"Mandalajati."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: Peristiwa Bandung Lautan Api 959.8243203."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":47,"raw_title":"959.82432 Sejarah Kota Bandung"}]'::jsonb,
            47,
            'Begitu juga sejarah Sukasari, Coblong, Babakan Ciparay, Bojongloa Kaler, Andir, Cicendo, Sukajadi, Cidadap, Bandung Wetan, Astana
Anyar, Regol, Batununggal, Lengkong, Cibeunying Kidul, Bandung Kulon, Kiaracondong, Bojongloa Kidul, Cibeunying Kaler, Sumur
Bandung, Antapani, Bandung Kidul, Buahbatu, Rancasari, Arcamanik, Cibiru, Ujung Berung, Gedebage, Panyileukan, Cinambo,
Mandalajati.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: Peristiwa Bandung Lautan Api 959.8243203.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82433',
            'Sejarah Bandung Barat',
            NULL,
            '959.82433 Sejarah Bandung Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lembang, Parongpong, Cisarua, Cikalongwetan, Cipeundeuy, Ngamprah, Cipatat, Padalarang, Batujajar,"},{"type":"note","text":"Cihampelas, Cililin, Cipongkor, Rongga, Sindangkerta, Gununghalu, Saguling."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":47,"raw_title":"959.82433 Sejarah Bandung Barat"}]'::jsonb,
            47,
            'Begitu juga sejarah Lembang, Parongpong, Cisarua, Cikalongwetan, Cipeundeuy, Ngamprah, Cipatat, Padalarang, Batujajar,
Cihampelas, Cililin, Cipongkor, Rongga, Sindangkerta, Gununghalu, Saguling.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82434'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82434',
            'Sejarah Cimahi',
            NULL,
            '959.82434 Sejarah Cimahi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Cimahi Selatan, Cimahi Tengah, Cimahi Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":47,"raw_title":"959.82434 Sejarah Cimahi"}]'::jsonb,
            47,
            'Begitu juga sejarah Cimahi Selatan, Cimahi Tengah, Cimahi Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82441',
            'Sejarah Garut',
            NULL,
            '959.82441 Sejarah Garut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Garut Kota, Karangpawitan, Wanaraja, Tarogong Kaler, Tarogong Kidul, Banyuresmi, Samarang, Pasirwangi, Leles,"},{"type":"note","text":"Kadungora, Leuwigoong, Cibatu, Kersamanah, Malangbong, Sukawening, Karangtengah, Bayongbong, Cigedug, Cilawu, Cisurupan,"},{"type":"note","text":"Sukaresmi, Cikajang, Banjarwangi, Singajaya, Cihurip, Peundeuy, Pameungpeuk, Cisompet, Cibalong, Cikelet, Bungbulang,"},{"type":"note","text":"Mekarmukti, Pakenjeng, Pamulihan, Cisewu, Caringin, Talegong, Bl. Limbangan, Selaawi, Cibiuk, Pangatikan, Sucinaraja."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":48,"raw_title":"959.82441 Sejarah Garut"}]'::jsonb,
            48,
            'Begitu juga sejarah Garut Kota, Karangpawitan, Wanaraja, Tarogong Kaler, Tarogong Kidul, Banyuresmi, Samarang, Pasirwangi, Leles,
Kadungora, Leuwigoong, Cibatu, Kersamanah, Malangbong, Sukawening, Karangtengah, Bayongbong, Cigedug, Cilawu, Cisurupan,
Sukaresmi, Cikajang, Banjarwangi, Singajaya, Cihurip, Peundeuy, Pameungpeuk, Cisompet, Cibalong, Cikelet, Bungbulang,
Mekarmukti, Pakenjeng, Pamulihan, Cisewu, Caringin, Talegong, Bl. Limbangan, Selaawi, Cibiuk, Pangatikan, Sucinaraja.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82442',
            'Sejarah Banjar',
            NULL,
            '959.82442 Sejarah Banjar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Banjar, Pataruman, Purwaharja, Langen Sari."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":48,"raw_title":"959.82442 Sejarah Banjar"}]'::jsonb,
            48,
            'Begitu juga sejarah Banjar, Pataruman, Purwaharja, Langen Sari.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82443',
            'Sejarah Ciamis',
            NULL,
            '959.82443 Sejarah Ciamis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Ciamis, Cikoneng, Cijeungjing, Sadananya, Cidolog, Cihaurbeuti, Panumbangan, Panjalu, Kawali, Panawangan,"},{"type":"note","text":"Pangandaran, Cipaku, Jatinagara, Rajadesa, Sukadana, Rancah, Tambaksari, Lakbok, Banjarsari, Pamarican, Cimaragas, Cisaga,"},{"type":"note","text":"Sindangkasih, Baregbeg, Sukamantri, Lumbung, Purwadadi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":48,"raw_title":"959.82443 Sejarah Ciamis"}]'::jsonb,
            48,
            'Begitu juga sejarah Ciamis, Cikoneng, Cijeungjing, Sadananya, Cidolog, Cihaurbeuti, Panumbangan, Panjalu, Kawali, Panawangan,
Pangandaran, Cipaku, Jatinagara, Rajadesa, Sukadana, Rancah, Tambaksari, Lakbok, Banjarsari, Pamarican, Cimaragas, Cisaga,
Sindangkasih, Baregbeg, Sukamantri, Lumbung, Purwadadi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82444'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82444',
            'Sejarah Sumedang',
            NULL,
            '959.82444 Sejarah Sumedang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Wado, Jatinunggal, Darmaraja, Cibugel, Cisitu, Situraja, Conggeang, Paseh, Surian, Buahdua, Tanjungsari,"},{"type":"note","text":"Sukasari, Pamulihan, Cimanggung, Jatinangor, Rancakalong, Sumedang Selatan, Sumedang Utara, Ganeas, Tanjungkerta,"},{"type":"note","text":"Tanjungmedar, Cimalaka, Cisarua, Tomo, Ujungjaya, Jatigede."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":48,"raw_title":"959.82444 Sejarah Sumedang"}]'::jsonb,
            48,
            'Begitu juga sejarah Wado, Jatinunggal, Darmaraja, Cibugel, Cisitu, Situraja, Conggeang, Paseh, Surian, Buahdua, Tanjungsari,
Sukasari, Pamulihan, Cimanggung, Jatinangor, Rancakalong, Sumedang Selatan, Sumedang Utara, Ganeas, Tanjungkerta,
Tanjungmedar, Cimalaka, Cisarua, Tomo, Ujungjaya, Jatigede.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82445'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82445',
            'Sejarah Kabupaten Tasikmalaya',
            NULL,
            '959.82445 Sejarah Kabupaten Tasikmalaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Cipatujah, Karangnunggal, Cikalong, Panca Tengah, Cikatomas, Cibalong, Parungponteng, Bantarkalong,"},{"type":"note","text":"Bojongasih, Culamega, Bojonggambir, Sodonghilir, Taraju, Salawu, Puspahiang, Tanjungjaya, Sukaraja, Salopa, Jatiwaras, Cineam,"},{"type":"note","text":"Karang Jaya, Manonjaya, Gunung Tanjung, Singaparna, Mangunreja, Sukarame, Cigalontang, Leuwisari, Padakembang, Sariwangi,"},{"type":"note","text":"Sukaratu, Cisayong, Sukahening, Rajapolah, Jamanis, Ciawi, Kadipaten, Pagerageung, Sukaresik."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":48,"raw_title":"959.82445 Sejarah Kabupaten Tasikmalaya"}]'::jsonb,
            48,
            'Begitu juga sejarah Cipatujah, Karangnunggal, Cikalong, Panca Tengah, Cikatomas, Cibalong, Parungponteng, Bantarkalong,
Bojongasih, Culamega, Bojonggambir, Sodonghilir, Taraju, Salawu, Puspahiang, Tanjungjaya, Sukaraja, Salopa, Jatiwaras, Cineam,
Karang Jaya, Manonjaya, Gunung Tanjung, Singaparna, Mangunreja, Sukarame, Cigalontang, Leuwisari, Padakembang, Sariwangi,
Sukaratu, Cisayong, Sukahening, Rajapolah, Jamanis, Ciawi, Kadipaten, Pagerageung, Sukaresik.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82446'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82446',
            'Sejarah Kota Tasikmalaya',
            NULL,
            '959.82446 Sejarah Kota Tasikmalaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Cihideung, Cipedes, Tawang, Indihiang, Kawalu, Cibeureum, Tamansari, Mangkubumi, Bungursari, Purbaratu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":49,"raw_title":"959.82446 Sejarah Kota Tasikmalaya"}]'::jsonb,
            49,
            'Begitu juga sejarah Cihideung, Cipedes, Tawang, Indihiang, Kawalu, Cibeureum, Tamansari, Mangkubumi, Bungursari, Purbaratu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82447'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82447',
            'Sejarah Pangandaran',
            NULL,
            '959.82447 Sejarah Pangandaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sidamulih, Parigi, Pangandaran, Padaherang, Mangunjaya, Langkaplancar, Kalipucang, Cimerak, Cijulang, Cigugur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":49,"raw_title":"959.82447 Sejarah Pangandaran"}]'::jsonb,
            49,
            'Begitu juga sejarah Sidamulih, Parigi, Pangandaran, Padaherang, Mangunjaya, Langkaplancar, Kalipucang, Cimerak, Cijulang, Cigugur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82451'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82451',
            'Sejarah Kabupaten Cirebon',
            NULL,
            '959.82451 Sejarah Kabupaten Cirebon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Waled, Ciledug, Losari, Pabedilan, Babakan, Karangsembung, Lemahabang, Susukan Lebak, Sedong,"},{"type":"note","text":"Astanajapura, Pangenan, Mundu, Beber, Talun, Sumber, Dukupuntang, Palimanan, Plumbon, Weru, Kedawung, Gunung Jati,"},{"type":"note","text":"Kapetakan, Klangenan, Arjawinangun, Panguragan, Ciwaringin, Susukan, Gegesik, Kaliwedi, Gebang, Depok, Pasaleman, Pabuaran,"},{"type":"note","text":"Karangwareng, Tengah Tani, Plered, Gempol, Greged, Suranenggala, Jamblang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":49,"raw_title":"959.82451 Sejarah Kabupaten Cirebon"}]'::jsonb,
            49,
            'Begitu juga sejarah Waled, Ciledug, Losari, Pabedilan, Babakan, Karangsembung, Lemahabang, Susukan Lebak, Sedong,
Astanajapura, Pangenan, Mundu, Beber, Talun, Sumber, Dukupuntang, Palimanan, Plumbon, Weru, Kedawung, Gunung Jati,
Kapetakan, Klangenan, Arjawinangun, Panguragan, Ciwaringin, Susukan, Gegesik, Kaliwedi, Gebang, Depok, Pasaleman, Pabuaran,
Karangwareng, Tengah Tani, Plered, Gempol, Greged, Suranenggala, Jamblang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82452',
            'Sejarah Kota Cirebon',
            NULL,
            '959.82452 Sejarah Kota Cirebon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kejaksan, Lemah Wungkuk, Harjamukti, Pekalipan, Kesambi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":49,"raw_title":"959.82452 Sejarah Kota Cirebon"}]'::jsonb,
            49,
            'Begitu juga sejarah Kejaksan, Lemah Wungkuk, Harjamukti, Pekalipan, Kesambi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82453'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82453',
            'Sejarah Indramayu',
            NULL,
            '959.82453 Sejarah Indramayu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Haurgeulis, Kroya, Gabuswetan, Cikedung, Lelea, Bangodua, Widasari, Kertasemaya, Krangkeng, Karangampel,"},{"type":"note","text":"Juntinyuat, Sliyeg, Jatibarang, Balongan, Indramayu, Sindang, Cantigi, Lohbener, Arahan, Losarang, Kandanghaur, Bongas, Anjatan,"},{"type":"note","text":"Sukra, Gantar, Trisi, Sukagumiwang, Kedokan Bunder, Pasekan, Tukdana, Patrol."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":49,"raw_title":"959.82453 Sejarah Indramayu"}]'::jsonb,
            49,
            'Begitu juga sejarah Haurgeulis, Kroya, Gabuswetan, Cikedung, Lelea, Bangodua, Widasari, Kertasemaya, Krangkeng, Karangampel,
Juntinyuat, Sliyeg, Jatibarang, Balongan, Indramayu, Sindang, Cantigi, Lohbener, Arahan, Losarang, Kandanghaur, Bongas, Anjatan,
Sukra, Gantar, Trisi, Sukagumiwang, Kedokan Bunder, Pasekan, Tukdana, Patrol.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82454'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82454',
            'Sejarah Kuningan',
            NULL,
            '959.82454 Sejarah Kuningan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kadugede, Ciniru, Subang, Ciwaru, Cibingbin, Luragung, Lebakwangi, Garawangi, Kuningan, Ciawigebang, Cidahu,"},{"type":"note","text":"Jalaksana, Cilimus, Mandirancan, Selajambe, Kramatmulya, Darma, Cigugur, Pasawahan, Nusaherang, Cipicung, Pancalang, Japara,"},{"type":"note","text":"Cimahi, Cilebak, Hantara, Kalimanggis, Cibeureum, Karang Kancana, Maleber, Sindang Agung, Cigandamekar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":50,"raw_title":"959.82454 Sejarah Kuningan"}]'::jsonb,
            50,
            'Begitu juga sejarah Kadugede, Ciniru, Subang, Ciwaru, Cibingbin, Luragung, Lebakwangi, Garawangi, Kuningan, Ciawigebang, Cidahu,
Jalaksana, Cilimus, Mandirancan, Selajambe, Kramatmulya, Darma, Cigugur, Pasawahan, Nusaherang, Cipicung, Pancalang, Japara,
Cimahi, Cilebak, Hantara, Kalimanggis, Cibeureum, Karang Kancana, Maleber, Sindang Agung, Cigandamekar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82455'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82455',
            'Sejarah Majalengka',
            NULL,
            '959.82455 Sejarah Majalengka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lemahsugih, Bantarujeg, Cikijing, Talaga, Argapura, Maja, Majalengka, Sukahaji, Rajagaluh, Leuwimunding,"},{"type":"note","text":"Jatiwangi, Dawuan, Kadipaten, Kertajati, Jatitujuh, Ligung, Sumberjaya, Panyingkiran, Palasah, Cigasong, Sindangwangi, Banjaran,"},{"type":"note","text":"Cingambul, Kasokandel, Sindang, Malausma."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Jawa Tengah"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":50,"raw_title":"959.82455 Sejarah Majalengka"}]'::jsonb,
            50,
            'Begitu juga sejarah Lemahsugih, Bantarujeg, Cikijing, Talaga, Argapura, Maja, Majalengka, Sukahaji, Rajagaluh, Leuwimunding,
Jatiwangi, Dawuan, Kadipaten, Kertajati, Jatitujuh, Ligung, Sumberjaya, Panyingkiran, Palasah, Cigasong, Sindangwangi, Banjaran,
Cingambul, Kasokandel, Sindang, Malausma.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Jawa Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82611'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82611',
            'Sejarah Kabupaten Tegal',
            NULL,
            '959.82611 Sejarah Kabupaten Tegal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Margasari, Bumijawa, Bojong, Balapulang, Pagerbarang, Lebaksiu, Jatinegara, Kedungbanteng, Pangkah, Slawi,"},{"type":"note","text":"Adiwerna, Talang, Dukuhturi, Tarub, Kramat, Suradadi, Warureja, Dukuhwaru."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":50,"raw_title":"959.82611 Sejarah Kabupaten Tegal"}]'::jsonb,
            50,
            'Begitu juga sejarah Margasari, Bumijawa, Bojong, Balapulang, Pagerbarang, Lebaksiu, Jatinegara, Kedungbanteng, Pangkah, Slawi,
Adiwerna, Talang, Dukuhturi, Tarub, Kramat, Suradadi, Warureja, Dukuhwaru.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82612'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82612',
            'Sejarah Kota Tegal',
            NULL,
            '959.82612 Sejarah Kota Tegal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tegal Barat, Tegal Timur, Tegal Selatan, Margadana."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":51,"raw_title":"959.82612 Sejarah Kota Tegal"}]'::jsonb,
            51,
            'Begitu juga sejarah Tegal Barat, Tegal Timur, Tegal Selatan, Margadana.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82613'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82613',
            'Sejarah Brebes',
            NULL,
            '959.82613 Sejarah Brebes',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Salem, Bantarkawung, Bumiayu, Paguyangan, Sirampog, Tonjong, Jatibarang, Wanasari, Brebes, Songgom,"},{"type":"note","text":"Kersana, Losari, Tanjung, Bulakamba, Larangan, Ketanggungan, Banjarharjo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":51,"raw_title":"959.82613 Sejarah Brebes"}]'::jsonb,
            51,
            'Begitu juga sejarah Salem, Bantarkawung, Bumiayu, Paguyangan, Sirampog, Tonjong, Jatibarang, Wanasari, Brebes, Songgom,
Kersana, Losari, Tanjung, Bulakamba, Larangan, Ketanggungan, Banjarharjo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82614'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82614',
            'Sejarah Pemalang',
            NULL,
            '959.82614 Sejarah Pemalang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Moga, Pulosari, Belik, Watukumpul, Bodeh, Bantarbolang, Randudongkal, Pemalang, Taman, Petarukan,"},{"type":"note","text":"Ampelgading, Comal, Ulujami, Warungpring."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":51,"raw_title":"959.82614 Sejarah Pemalang"}]'::jsonb,
            51,
            'Begitu juga sejarah Moga, Pulosari, Belik, Watukumpul, Bodeh, Bantarbolang, Randudongkal, Pemalang, Taman, Petarukan,
Ampelgading, Comal, Ulujami, Warungpring.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82621',
            'Sejarah Banyumas',
            NULL,
            '959.82621 Sejarah Banyumas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lumbir, Wangon, Jatilawang, Rawalo, Kebasen, Kemranjen, Sumpiuh, Tambak, Somagede, Kalibagor, Banyumas,"},{"type":"note","text":"Purwojati, Ajibarang, Gumelar, Pekuncen, Cilongok, Karang Lewas, Sokaraja, Kembaran, Sumbang, Baturaden, Kedung Banteng,"},{"type":"note","text":"Purwokerto Selatan, Purwokerto Barat, Purwokerto Timur, Purwokerto Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":51,"raw_title":"959.82621 Sejarah Banyumas"}]'::jsonb,
            51,
            'Begitu juga sejarah Lumbir, Wangon, Jatilawang, Rawalo, Kebasen, Kemranjen, Sumpiuh, Tambak, Somagede, Kalibagor, Banyumas,
Purwojati, Ajibarang, Gumelar, Pekuncen, Cilongok, Karang Lewas, Sokaraja, Kembaran, Sumbang, Baturaden, Kedung Banteng,
Purwokerto Selatan, Purwokerto Barat, Purwokerto Timur, Purwokerto Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82622',
            'Sejarah Cilacap',
            NULL,
            '959.82622 Sejarah Cilacap',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kedungreja, Kesugihan, Adipala, Binangun, Nusawungu, Kroya, Maos, Jeruklegi, Kawunganten, Gandrungmangu,"},{"type":"note","text":"Sidareja, Karangpucung, Cimanggu, Majenang, Wanareja, Dayeuhluhur, Sampang, Cipari, Patimuan, Bantarsari, Cilacap Selatan,"},{"type":"note","text":"Cilacap Tengah, Cilacap Utara, Kampung Laut."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":52,"raw_title":"959.82622 Sejarah Cilacap"}]'::jsonb,
            52,
            'Begitu juga sejarah Kedungreja, Kesugihan, Adipala, Binangun, Nusawungu, Kroya, Maos, Jeruklegi, Kawunganten, Gandrungmangu,
Sidareja, Karangpucung, Cimanggu, Majenang, Wanareja, Dayeuhluhur, Sampang, Cipari, Patimuan, Bantarsari, Cilacap Selatan,
Cilacap Tengah, Cilacap Utara, Kampung Laut.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82623'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82623',
            'Sejarah Purbalingga',
            NULL,
            '959.82623 Sejarah Purbalingga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kemangkon, Bukateja, Kejobong, Kaligondang, Purbalingga, Kalimanah,Kutasari, Mrebet, Bobotsari, Karangreja,"},{"type":"note","text":"Karanganyar, Karangmoncol, Rembang, Bojongsari, Padamara, Pengadegan, Karangjambu, Kertanegara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":52,"raw_title":"959.82623 Sejarah Purbalingga"}]'::jsonb,
            52,
            'Begitu juga sejarah Kemangkon, Bukateja, Kejobong, Kaligondang, Purbalingga, Kalimanah,Kutasari, Mrebet, Bobotsari, Karangreja,
Karanganyar, Karangmoncol, Rembang, Bojongsari, Padamara, Pengadegan, Karangjambu, Kertanegara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82631'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82631',
            'Sejarah Batang',
            NULL,
            '959.82631 Sejarah Batang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Wonotunggal, Bandar, Blado, Reban, Bawang, Tersono, Gringsing, Limpung, Subah, Tulis, Batang, Warungasem,"},{"type":"note","text":"Kandeman, Pencalungan, Banyuputih."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":52,"raw_title":"959.82631 Sejarah Batang"}]'::jsonb,
            52,
            'Begitu juga sejarah Wonotunggal, Bandar, Blado, Reban, Bawang, Tersono, Gringsing, Limpung, Subah, Tulis, Batang, Warungasem,
Kandeman, Pencalungan, Banyuputih.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82632',
            'Sejarah Kabupaten Pekalongan',
            NULL,
            '959.82632 Sejarah Kabupaten Pekalongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kandangserang, Paninggaran, Lebakbarang, Petungkriyono, Talun, Doro, Karanganyar, Kajen, Kesesi, Sragi,"},{"type":"note","text":"Bojong, Wonopringgo, Kedungwuni, Buaran, Tirto, Wiradesa, Siwalan, Karangdadap, Wonokerto."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":52,"raw_title":"959.82632 Sejarah Kabupaten Pekalongan"}]'::jsonb,
            52,
            'Begitu juga sejarah Kandangserang, Paninggaran, Lebakbarang, Petungkriyono, Talun, Doro, Karanganyar, Kajen, Kesesi, Sragi,
Bojong, Wonopringgo, Kedungwuni, Buaran, Tirto, Wiradesa, Siwalan, Karangdadap, Wonokerto.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82633'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82633',
            'Sejarah Kota Pekalongan',
            NULL,
            '959.82633 Sejarah Kota Pekalongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pekalongan Barat, Pekalongan Timur, Pekalongan Utara, Pekalongan Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":52,"raw_title":"959.82633 Sejarah Kota Pekalongan"}]'::jsonb,
            52,
            'Begitu juga sejarah Pekalongan Barat, Pekalongan Timur, Pekalongan Utara, Pekalongan Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82634'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82634',
            'Sejarah Kendal',
            NULL,
            '959.82634 Sejarah Kendal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Plantungan, Pageruyung, Sukorejo, Patean, Singorojo, Limbangan, Boja, Kaliwungu, Brangsong, Pegandon,"},{"type":"note","text":"Gemuh, Weleri, Cepiring, Patebon, Kendal, Rowosari, Kangkung, Ringinarum, Ngampel, Kaliwungu Selatan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":53,"raw_title":"959.82634 Sejarah Kendal"}]'::jsonb,
            53,
            'Begitu juga sejarah Plantungan, Pageruyung, Sukorejo, Patean, Singorojo, Limbangan, Boja, Kaliwungu, Brangsong, Pegandon,
Gemuh, Weleri, Cepiring, Patebon, Kendal, Rowosari, Kangkung, Ringinarum, Ngampel, Kaliwungu Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82635'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82635',
            'Sejarah Banjarnegara',
            NULL,
            '959.82635 Sejarah Banjarnegara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Susukan, Purworejo Klampok, Mandiraja, Purwonegoro, Bawang, Banjarnegara, Sigaluh, Madukara, Banjarmangu,"},{"type":"note","text":"Wanadadi, Rakit, Punggelan, Karangkobar, Pagentan, Pejawaran, Batur, Wanayasa, Kalibening, Pandanarum, Pagedongan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":53,"raw_title":"959.82635 Sejarah Banjarnegara"}]'::jsonb,
            53,
            'Begitu juga sejarah Susukan, Purworejo Klampok, Mandiraja, Purwonegoro, Bawang, Banjarnegara, Sigaluh, Madukara, Banjarmangu,
Wanadadi, Rakit, Punggelan, Karangkobar, Pagentan, Pejawaran, Batur, Wanayasa, Kalibening, Pandanarum, Pagedongan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82641'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82641',
            'Sejarah Purworejo',
            NULL,
            '959.82641 Sejarah Purworejo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Grabag, Ngombol, Purwodadi, Bagelen, Kaligesing, Purworejo, Banyu Urip, Bayan, Kutoarjo, Butuh, Pituruh, Kemiri,"},{"type":"note","text":"Bruno, Gebang, Loano, Bener."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":53,"raw_title":"959.82641 Sejarah Purworejo"}]'::jsonb,
            53,
            'Begitu juga sejarah Grabag, Ngombol, Purwodadi, Bagelen, Kaligesing, Purworejo, Banyu Urip, Bayan, Kutoarjo, Butuh, Pituruh, Kemiri,
Bruno, Gebang, Loano, Bener.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82642'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82642',
            'Sejarah Kebumen',
            NULL,
            '959.82642 Sejarah Kebumen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Ayah, Buayan, Puring, Petanahan, Klirong, Buluspesantren, Ambal, Mirit, Prembun, Kutowinangun, Alian, Kebumen,"},{"type":"note","text":"Pejagoan, Sruweng, Adimulyo, Kuwarasan, Rowokele, Sempor, Gombong, Karanganyar, Karanggayam, Sadang, Bonorowo, Padureso,"},{"type":"note","text":"Poncowarno, Karangsambung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":53,"raw_title":"959.82642 Sejarah Kebumen"}]'::jsonb,
            53,
            'Begitu juga sejarah Ayah, Buayan, Puring, Petanahan, Klirong, Buluspesantren, Ambal, Mirit, Prembun, Kutowinangun, Alian, Kebumen,
Pejagoan, Sruweng, Adimulyo, Kuwarasan, Rowokele, Sempor, Gombong, Karanganyar, Karanggayam, Sadang, Bonorowo, Padureso,
Poncowarno, Karangsambung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82643'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82643',
            'Sejarah Wonosobo',
            NULL,
            '959.82643 Sejarah Wonosobo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Wadaslintang, Kepil, Sapuran, Kaliwiro, Leksono, Selomerto, Kalikajar, Kertek, Wonosobo, Watumalang,"},{"type":"note","text":"Mojotengah, Garung, Kejajar, Sukoharjo, Kalibawang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":53,"raw_title":"959.82643 Sejarah Wonosobo"}]'::jsonb,
            53,
            'Begitu juga sejarah Wadaslintang, Kepil, Sapuran, Kaliwiro, Leksono, Selomerto, Kalikajar, Kertek, Wonosobo, Watumalang,
Mojotengah, Garung, Kejajar, Sukoharjo, Kalibawang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82644'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82644',
            'Sejarah Kabupaten Magelang',
            NULL,
            '959.82644 Sejarah Kabupaten Magelang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Salaman, Borobudur, Ngluwar, Salam, Srumbung, Dukun, Sawangan, Muntilan, Mungkid, Mertoyudan, Tempuran,"},{"type":"note","text":"Kajoran, Kaliangkrik, Bandongan, Candimulyo, Pakis, Ngablak, Grabag, Tegalrejo, Secang, Windusari."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":54,"raw_title":"959.82644 Sejarah Kabupaten Magelang"}]'::jsonb,
            54,
            'Begitu juga sejarah Salaman, Borobudur, Ngluwar, Salam, Srumbung, Dukun, Sawangan, Muntilan, Mungkid, Mertoyudan, Tempuran,
Kajoran, Kaliangkrik, Bandongan, Candimulyo, Pakis, Ngablak, Grabag, Tegalrejo, Secang, Windusari.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82645'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82645',
            'Sejarah Kota Magelang',
            NULL,
            '959.82645 Sejarah Kota Magelang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Magelang Selatan, Magelang Utara, Magelang Tengah."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":54,"raw_title":"959.82645 Sejarah Kota Magelang"}]'::jsonb,
            54,
            'Begitu juga sejarah Magelang Selatan, Magelang Utara, Magelang Tengah.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82651'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82651',
            'Sejarah Kabupaten Semarang',
            NULL,
            '959.82651 Sejarah Kabupaten Semarang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Getasan, Tengaran, Susukan, Suruh, Pabelan, Tuntang, Banyubiru, Jambu, Sumowono, Ambarawa, Bawen,"},{"type":"note","text":"Bringin, Bergas, Pringapus, Bancak, aliwungu,Ungaran Barat, Ungaran Timur, Bandungan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Palagan Ambarawa 959.8265103."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":54,"raw_title":"959.82651 Sejarah Kabupaten Semarang"}]'::jsonb,
            54,
            'Begitu juga sejarah Getasan, Tengaran, Susukan, Suruh, Pabelan, Tuntang, Banyubiru, Jambu, Sumowono, Ambarawa, Bawen,
Bringin, Bergas, Pringapus, Bancak, aliwungu,Ungaran Barat, Ungaran Timur, Bandungan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Palagan Ambarawa 959.8265103.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82652'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82652',
            'Sejarah Kota Semarang',
            NULL,
            '959.82652 Sejarah Kota Semarang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Semarang Tengah, Semarang Utara, Semarang Timur, Gayam Sari, Genuk, Pedurungan, Semarang Selatan,"},{"type":"note","text":"Candisari, Gajah Mungkur, Tembalang, Banyumanik, Gunungpati, Semarang Barat, Mijen, Ngaliyan, Tugu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Pertempuran 5 Hari di Semarang 959.8265203."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":54,"raw_title":"959.82652 Sejarah Kota Semarang"}]'::jsonb,
            54,
            'Begitu juga sejarah Semarang Tengah, Semarang Utara, Semarang Timur, Gayam Sari, Genuk, Pedurungan, Semarang Selatan,
Candisari, Gajah Mungkur, Tembalang, Banyumanik, Gunungpati, Semarang Barat, Mijen, Ngaliyan, Tugu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Pertempuran 5 Hari di Semarang 959.8265203.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82653'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82653',
            'Sejarah Salatiga',
            NULL,
            '959.82653 Sejarah Salatiga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sidorejo, Tingkir, Argomulyo, Sidomukti."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":54,"raw_title":"959.82653 Sejarah Salatiga"}]'::jsonb,
            54,
            'Begitu juga sejarah Sidorejo, Tingkir, Argomulyo, Sidomukti.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82654'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82654',
            'Sejarah Temanggung',
            NULL,
            '959.82654 Sejarah Temanggung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bulu, Tembarak, Temanggung, Pringsurat, Kaloran, Kandangan, Kedu, Parakan, Ngadirejo, Jumo, Tretep,"},{"type":"note","text":"Candiroto, Kranggan, Tlogomulyo, Selopampang, Bansari, Kledung, Bejen, Wonoboyo, Gemawang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":55,"raw_title":"959.82654 Sejarah Temanggung"}]'::jsonb,
            55,
            'Begitu juga sejarah Bulu, Tembarak, Temanggung, Pringsurat, Kaloran, Kandangan, Kedu, Parakan, Ngadirejo, Jumo, Tretep,
Candiroto, Kranggan, Tlogomulyo, Selopampang, Bansari, Kledung, Bejen, Wonoboyo, Gemawang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82661'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82661',
            'Sejarah Kudus',
            NULL,
            '959.82661 Sejarah Kudus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kaliwungu, Kudus, Jati, Undaan, Mejobo, Jekulo, Bae, Gebog, Dawe."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":55,"raw_title":"959.82661 Sejarah Kudus"}]'::jsonb,
            55,
            'Begitu juga sejarah Kaliwungu, Kudus, Jati, Undaan, Mejobo, Jekulo, Bae, Gebog, Dawe.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82662'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82662',
            'Sejarah Demak',
            NULL,
            '959.82662 Sejarah Demak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mranggen, Karangawen, Guntur, Sayung, Karangtengah, Wonosalam, Dempet, Gajah, Karanganyar, Mijen, Demak,"},{"type":"note","text":"Bonang, Wedung, Kebonagung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":55,"raw_title":"959.82662 Sejarah Demak"}]'::jsonb,
            55,
            'Begitu juga sejarah Mranggen, Karangawen, Guntur, Sayung, Karangtengah, Wonosalam, Dempet, Gajah, Karanganyar, Mijen, Demak,
Bonang, Wedung, Kebonagung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82663'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82663',
            'Sejarah Jepara',
            NULL,
            '959.82663 Sejarah Jepara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kedung, Pecangaan, Welahan, Mayong, Batealit, Jepara, Mlonggo, Bangsri, Keling, Karimun Jawa, Tahunan,"},{"type":"note","text":"Nalumsari, Kalinyamatan, Kembang, Pakis Aji, Donorojo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":55,"raw_title":"959.82663 Sejarah Jepara"}]'::jsonb,
            55,
            'Begitu juga sejarah Kedung, Pecangaan, Welahan, Mayong, Batealit, Jepara, Mlonggo, Bangsri, Keling, Karimun Jawa, Tahunan,
Nalumsari, Kalinyamatan, Kembang, Pakis Aji, Donorojo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82664'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82664',
            'Sejarah Pati',
            NULL,
            '959.82664 Sejarah Pati',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sukolilo, Kayen, Tambakromo, Winong, Pucakwangi, Jaken, Batangan, Juwana, Jakenan, Pati, Gabus, Margorejo,"},{"type":"note","text":"Gembong, Tlogowungu, Wedarijaksa, Margoyoso, Gunungwungkal, Cluwak, Tayu, Dukuhseti, Trangkil."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":55,"raw_title":"959.82664 Sejarah Pati"}]'::jsonb,
            55,
            'Begitu juga sejarah Sukolilo, Kayen, Tambakromo, Winong, Pucakwangi, Jaken, Batangan, Juwana, Jakenan, Pati, Gabus, Margorejo,
Gembong, Tlogowungu, Wedarijaksa, Margoyoso, Gunungwungkal, Cluwak, Tayu, Dukuhseti, Trangkil.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82671'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82671',
            'Sejarah Blora',
            NULL,
            '959.82671 Sejarah Blora',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8267' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Jati, Randublatung, Kradenan, KedungTuban, Cepu, Sambong, Jiken, Jepon, Blora, Tunjungan, Banjarejo, Ngawen,"},{"type":"note","text":"Kunduran, Todanan, Bogorejo, Japah."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":56,"raw_title":"959.82671 Sejarah Blora"}]'::jsonb,
            56,
            'Begitu juga sejarah Jati, Randublatung, Kradenan, KedungTuban, Cepu, Sambong, Jiken, Jepon, Blora, Tunjungan, Banjarejo, Ngawen,
Kunduran, Todanan, Bogorejo, Japah.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82672'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82672',
            'Sejarah Grobogan',
            NULL,
            '959.82672 Sejarah Grobogan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8267' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kedungjati, Karangrayung, Penawangan, Toroh, Geyer, Pulokulon, Kradenan, Gabus, Ngaringan, Wirosari,"},{"type":"note","text":"Tawangharjo, Grobogan, Purwodadi, Brati, Klambu, Godong, Gubug, Tegowanu, Tanggungharjo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":56,"raw_title":"959.82672 Sejarah Grobogan"}]'::jsonb,
            56,
            'Begitu juga sejarah Kedungjati, Karangrayung, Penawangan, Toroh, Geyer, Pulokulon, Kradenan, Gabus, Ngaringan, Wirosari,
Tawangharjo, Grobogan, Purwodadi, Brati, Klambu, Godong, Gubug, Tegowanu, Tanggungharjo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82673'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82673',
            'Sejarah Rembang',
            NULL,
            '959.82673 Sejarah Rembang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8267' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sumber, Bulu, Gunem, Sale, Sarang, Sedan, Pamotan, Sulang, Kaliori, Rembang, Pancur, Kragan, Sluke, Lasem."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":56,"raw_title":"959.82673 Sejarah Rembang"}]'::jsonb,
            56,
            'Begitu juga sejarah Sumber, Bulu, Gunem, Sale, Sarang, Sedan, Pamotan, Sulang, Kaliori, Rembang, Pancur, Kragan, Sluke, Lasem.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82681'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82681',
            'Sejarah Sragen',
            NULL,
            '959.82681 Sejarah Sragen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8268' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kalijambe, Plupuh, Masaran, Kedawung, Sambirejo, Gondang, Sambungmacan, Ngrampal, Karangmalang, Sragen,"},{"type":"note","text":"Sidoharjo, Tanon, Gemolong, Miri, Sumberlawang, Mondokan, Sukodono, Gesi, Tangen, Jenar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":56,"raw_title":"959.82681 Sejarah Sragen"}]'::jsonb,
            56,
            'Begitu juga sejarah Kalijambe, Plupuh, Masaran, Kedawung, Sambirejo, Gondang, Sambungmacan, Ngrampal, Karangmalang, Sragen,
Sidoharjo, Tanon, Gemolong, Miri, Sumberlawang, Mondokan, Sukodono, Gesi, Tangen, Jenar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82682'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82682',
            'Sejarah Karanganyar',
            NULL,
            '959.82682 Sejarah Karanganyar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8268' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Jatipuro, Jatiyoso, Jumapolo, Jumantono, Matesih, Tawangmangu, Ngargoyoso, Karangpandan, Karanganyar,"},{"type":"note","text":"Tasikmadu, Jaten, Colomadu, Gondangrejo, Kebakkramat, Mojogedang, Kerjo, Jenawi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":57,"raw_title":"959.82682 Sejarah Karanganyar"}]'::jsonb,
            57,
            'Begitu juga sejarah Jatipuro, Jatiyoso, Jumapolo, Jumantono, Matesih, Tawangmangu, Ngargoyoso, Karangpandan, Karanganyar,
Tasikmadu, Jaten, Colomadu, Gondangrejo, Kebakkramat, Mojogedang, Kerjo, Jenawi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82683'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82683',
            'Sejarah Boyolali',
            NULL,
            '959.82683 Sejarah Boyolali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8268' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Selo, Ampel, Cepogo, Musuk, Boyolali, Mojosongo, Teras, Sawit, Banyudono, Sambi, Ngemplak, Nogosari, Simo,"},{"type":"note","text":"Karanggede, Klego, Andong, Kemusu, Wonosegoro, Juwangi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":57,"raw_title":"959.82683 Sejarah Boyolali"}]'::jsonb,
            57,
            'Begitu juga sejarah Selo, Ampel, Cepogo, Musuk, Boyolali, Mojosongo, Teras, Sawit, Banyudono, Sambi, Ngemplak, Nogosari, Simo,
Karanggede, Klego, Andong, Kemusu, Wonosegoro, Juwangi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82691'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82691',
            'Sejarah Surakarta, Sejarah Solo',
            NULL,
            '959.82691 Sejarah Surakarta, Sejarah Solo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Laweyan, Serengan, Pasar Kliwon, Jebres, Banjarsari."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":57,"raw_title":"959.82691 Sejarah Surakarta, Sejarah Solo"}]'::jsonb,
            57,
            'Begitu juga sejarah Laweyan, Serengan, Pasar Kliwon, Jebres, Banjarsari.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82692'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82692',
            'Sejarah Klaten',
            NULL,
            '959.82692 Sejarah Klaten',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Prambanan, Gantiwarno, Wedi, Bayat, Cawas, Trucuk, Kebonarum, Jogonalan, Manisrenggo, Karangnongko,"},{"type":"note","text":"Ceper, Pedan, Karangdowo, Juwiring, Wonosari, Delanggu, Polanharjo, Karanganom, Tulung, Jatinom, Kemalang, Ngawen, Kalikotes,"},{"type":"note","text":"Klaten Utara, Klaten Tengah, Klaten Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":57,"raw_title":"959.82692 Sejarah Klaten"}]'::jsonb,
            57,
            'Begitu juga sejarah Prambanan, Gantiwarno, Wedi, Bayat, Cawas, Trucuk, Kebonarum, Jogonalan, Manisrenggo, Karangnongko,
Ceper, Pedan, Karangdowo, Juwiring, Wonosari, Delanggu, Polanharjo, Karanganom, Tulung, Jatinom, Kemalang, Ngawen, Kalikotes,
Klaten Utara, Klaten Tengah, Klaten Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82693'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82693',
            'Sejarah Wonogiri',
            NULL,
            '959.82693 Sejarah Wonogiri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pracimantoro, Giritontro, Giriwoyo, Batuwarno, Tirtomoyo, Nguntoronadi, Baturetno, Eromoko, Wuryantoro,"},{"type":"note","text":"Manyaran, Selogiri, Wonogiri, Ngadirojo, Sidoarjo, Jatiroto, Kismantoro, Purwantoro, Bulukerto, Slogohimo, Jatisrono, Jatipurno,"},{"type":"note","text":"Girimarto, Karangtengah, Paranggupito, Puhpelem, Pracimantoro."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":57,"raw_title":"959.82693 Sejarah Wonogiri"}]'::jsonb,
            57,
            'Begitu juga sejarah Pracimantoro, Giritontro, Giriwoyo, Batuwarno, Tirtomoyo, Nguntoronadi, Baturetno, Eromoko, Wuryantoro,
Manyaran, Selogiri, Wonogiri, Ngadirojo, Sidoarjo, Jatiroto, Kismantoro, Purwantoro, Bulukerto, Slogohimo, Jatisrono, Jatipurno,
Girimarto, Karangtengah, Paranggupito, Puhpelem, Pracimantoro.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82694'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82694',
            'Sejarah Sukoharjo',
            NULL,
            '959.82694 Sejarah Sukoharjo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Weru, Bulu, Tawangsari, Sukoharjo, Nguter, Bendosari, Polokarto, Mojolaban, Grogol, Baki, Gatak, Kartasura."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Yogyakarta"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":58,"raw_title":"959.82694 Sejarah Sukoharjo"}]'::jsonb,
            58,
            'Begitu juga sejarah Weru, Bulu, Tawangsari, Sukoharjo, Nguter, Bendosari, Polokarto, Mojolaban, Grogol, Baki, Gatak, Kartasura.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Yogyakarta'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82811',
            'Sejarah Ponorogo',
            NULL,
            '959.82811 Sejarah Ponorogo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Slahung, Ngrayun, Bungkal, Sambit, Sawoo, Sooko, Pulung, Mlarak, Jetis, Siman, Balong, Kauman, Badegan,"},{"type":"note","text":"Sampung, Sukorejo, Babadan, Ponorogo, Jenangan, Ngebel, Jambon, Pudak."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":59,"raw_title":"959.82811 Sejarah Ponorogo"}]'::jsonb,
            59,
            'Begitu juga sejarah Slahung, Ngrayun, Bungkal, Sambit, Sawoo, Sooko, Pulung, Mlarak, Jetis, Siman, Balong, Kauman, Badegan,
Sampung, Sukorejo, Babadan, Ponorogo, Jenangan, Ngebel, Jambon, Pudak.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82812',
            'Sejarah Pacitan',
            NULL,
            '959.82812 Sejarah Pacitan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Donorojo, Pringkuku, Punung, Pacitan, Kebonagung, Arjosari, Nawangan, Bandar, Tegalombo, Tulakan, Ngadirojo,"},{"type":"note","text":"Sudimoro."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":60,"raw_title":"959.82812 Sejarah Pacitan"}]'::jsonb,
            60,
            'Begitu juga sejarah Donorojo, Pringkuku, Punung, Pacitan, Kebonagung, Arjosari, Nawangan, Bandar, Tegalombo, Tulakan, Ngadirojo,
Sudimoro.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82813',
            'Sejarah Trenggalek',
            NULL,
            '959.82813 Sejarah Trenggalek',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Panggul, Munjungan, Pule, Dongko, Tugu, Karangan, Kampak, Watulimo, Bendungan, Gandusari, Trenggalek,"},{"type":"note","text":"Pogalan, Durenan, Suruh."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":60,"raw_title":"959.82813 Sejarah Trenggalek"}]'::jsonb,
            60,
            'Begitu juga sejarah Panggul, Munjungan, Pule, Dongko, Tugu, Karangan, Kampak, Watulimo, Bendungan, Gandusari, Trenggalek,
Pogalan, Durenan, Suruh.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82814'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82814',
            'Sejarah Tulungagung',
            NULL,
            '959.82814 Sejarah Tulungagung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tulungagung, Boyolangu, Kedungwaru, Ngantru, Kauman, Pagerwojo, Sendang, Karangrejo, Gondang,"},{"type":"note","text":"Sumbergempol, Ngunut, Pucanglaban, Rejotangan, Kalidawir, Besuki, Campurdarat, Bandung, Pakel, Tanggunggunung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":60,"raw_title":"959.82814 Sejarah Tulungagung"}]'::jsonb,
            60,
            'Begitu juga sejarah Tulungagung, Boyolangu, Kedungwaru, Ngantru, Kauman, Pagerwojo, Sendang, Karangrejo, Gondang,
Sumbergempol, Ngunut, Pucanglaban, Rejotangan, Kalidawir, Besuki, Campurdarat, Bandung, Pakel, Tanggunggunung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82821',
            'Sejarah Kabupaten Malang',
            NULL,
            '959.82821 Sejarah Kabupaten Malang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Donomulyo, Pagak, Bantur, Sumbermanjing Wetan, Dampit, Ampelgading, Poncokusumo, Wajak, Turen,"},{"type":"note","text":"Gondanglegi, Kalipare, Sumberpucung, Kepanjen, Bululawang, Tajinan, Tumpang, Jabung, Pakis, Pakisaji, Ngajung, Wagir, Dau,"},{"type":"note","text":"Karang Ploso, Singosari, Lawang, Pujon, Ngantang, Kasembon, Gedangan, Tirtoyudo, Kromengan, Wonosari, Pagelaran."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":60,"raw_title":"959.82821 Sejarah Kabupaten Malang"}]'::jsonb,
            60,
            'Begitu juga sejarah Donomulyo, Pagak, Bantur, Sumbermanjing Wetan, Dampit, Ampelgading, Poncokusumo, Wajak, Turen,
Gondanglegi, Kalipare, Sumberpucung, Kepanjen, Bululawang, Tajinan, Tumpang, Jabung, Pakis, Pakisaji, Ngajung, Wagir, Dau,
Karang Ploso, Singosari, Lawang, Pujon, Ngantang, Kasembon, Gedangan, Tirtoyudo, Kromengan, Wonosari, Pagelaran.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82822',
            'Sejarah Kota Malang',
            NULL,
            '959.82822 Sejarah Kota Malang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Blimbing, Klojen, Kedungkandang, Sukun, Lowokwaru."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":60,"raw_title":"959.82822 Sejarah Kota Malang"}]'::jsonb,
            60,
            'Begitu juga sejarah Blimbing, Klojen, Kedungkandang, Sukun, Lowokwaru.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82823',
            'Sejarah Kabupaten Blitar',
            NULL,
            '959.82823 Sejarah Kabupaten Blitar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Wonodadi, Udanawu, Srengat, Kademangan, Bakung, Ponggok, Sanankulon, Wonotirto, Nglegok, Kanigoro,"},{"type":"note","text":"Garum, Sutojayan, Panggungrejo, Talun, Gandusari, Binangun, Wlingi, Doko, Kesamben, Wates, Selorejo, Selopuro."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":61,"raw_title":"959.82823 Sejarah Kabupaten Blitar"}]'::jsonb,
            61,
            'Begitu juga sejarah Wonodadi, Udanawu, Srengat, Kademangan, Bakung, Ponggok, Sanankulon, Wonotirto, Nglegok, Kanigoro,
Garum, Sutojayan, Panggungrejo, Talun, Gandusari, Binangun, Wlingi, Doko, Kesamben, Wates, Selorejo, Selopuro.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82824'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82824',
            'Sejarah Kota Blitar',
            NULL,
            '959.82824 Sejarah Kota Blitar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kepanjenkidul, Sukorejo, Sananwetan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":61,"raw_title":"959.82824 Sejarah Kota Blitar"}]'::jsonb,
            61,
            'Begitu juga sejarah Kepanjenkidul, Sukorejo, Sananwetan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82825'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82825',
            'Sejarah Kabupaten Kediri',
            NULL,
            '959.82825 Sejarah Kabupaten Kediri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Semen, Mojo, Kras, Ngadiluwih, Kandat, Wates, Ngancar, Puncu, Plosoklaten, Gurah, Pagu, Gampengrejo, Grogol,"},{"type":"note","text":"Papar, Purwoasri, Plemahan, Pare, Kepung, Kandangan, Tarokan, Kunjang, Banyakan, Ringinrejo, Kayen Kidul, Ngasem, Badas."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":61,"raw_title":"959.82825 Sejarah Kabupaten Kediri"}]'::jsonb,
            61,
            'Begitu juga sejarah Semen, Mojo, Kras, Ngadiluwih, Kandat, Wates, Ngancar, Puncu, Plosoklaten, Gurah, Pagu, Gampengrejo, Grogol,
Papar, Purwoasri, Plemahan, Pare, Kepung, Kandangan, Tarokan, Kunjang, Banyakan, Ringinrejo, Kayen Kidul, Ngasem, Badas.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82826'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82826',
            'Sejarah Kota Kediri',
            NULL,
            '959.82826 Sejarah Kota Kediri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mojoroto, Kota, Pesantren."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":61,"raw_title":"959.82826 Sejarah Kota Kediri"}]'::jsonb,
            61,
            'Begitu juga sejarah Mojoroto, Kota, Pesantren.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82827'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82827',
            'Sejarah Kota Batu',
            NULL,
            '959.82827 Sejarah Kota Batu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Batu, Bumiaji, Junrejo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":61,"raw_title":"959.82827 Sejarah Kota Batu"}]'::jsonb,
            61,
            'Begitu juga sejarah Batu, Bumiaji, Junrejo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82828'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82828',
            'Sejarah Kabupaten Lumajang',
            NULL,
            '959.82828 Sejarah Kabupaten Lumajang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tempursari, Pronojiwo, Candipuro, Pasirian, Tempeh, Kunir, Yosowilangun, Rowokangkung, Tekung, Lumajang,"},{"type":"note","text":"Pasrujambe, Senduro, Gucialit, Padang, Sukodono, Kedungjajang, Jatiroto, Randuagung, Klakah, Ranuyoso, Sumbersuko."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":61,"raw_title":"959.82828 Sejarah Kabupaten Lumajang"}]'::jsonb,
            61,
            'Begitu juga sejarah Tempursari, Pronojiwo, Candipuro, Pasirian, Tempeh, Kunir, Yosowilangun, Rowokangkung, Tekung, Lumajang,
Pasrujambe, Senduro, Gucialit, Padang, Sukodono, Kedungjajang, Jatiroto, Randuagung, Klakah, Ranuyoso, Sumbersuko.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82831',
            'Sejarah Kabupaten Madiun',
            NULL,
            '959.82831 Sejarah Kabupaten Madiun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kebon Sari, Dolopo, Geger, Dagangan, Kare, Gemarang, Wungu, Madiun, Jiwan, Balerejo, Mejayan, Saradan,"},{"type":"note","text":"Pilangkenceng, Sawahan, Wonoasri."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":62,"raw_title":"959.82831 Sejarah Kabupaten Madiun"}]'::jsonb,
            62,
            'Begitu juga sejarah Kebon Sari, Dolopo, Geger, Dagangan, Kare, Gemarang, Wungu, Madiun, Jiwan, Balerejo, Mejayan, Saradan,
Pilangkenceng, Sawahan, Wonoasri.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82832',
            'Sejarah Kota Madiun',
            NULL,
            '959.82832 Sejarah Kota Madiun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kartoharjo, Manguharjo, Taman."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":62,"raw_title":"959.82832 Sejarah Kota Madiun"}]'::jsonb,
            62,
            'Begitu juga sejarah Kartoharjo, Manguharjo, Taman.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82833',
            'Sejarah Ngawi',
            NULL,
            '959.82833 Sejarah Ngawi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sine, Ngrambe, Jogorogo, Kendal, Geneng, Kwadungan, Karangjati, Padas, Ngawi, Paron, Kedunggalar,"},{"type":"note","text":"Widodaren, Mantingan, Pangkur, Bringin, Pitu, Karanganyar, Gerih, Kasreman."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":62,"raw_title":"959.82833 Sejarah Ngawi"}]'::jsonb,
            62,
            'Begitu juga sejarah Sine, Ngrambe, Jogorogo, Kendal, Geneng, Kwadungan, Karangjati, Padas, Ngawi, Paron, Kedunggalar,
Widodaren, Mantingan, Pangkur, Bringin, Pitu, Karanganyar, Gerih, Kasreman.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82834',
            'Sejarah Nganjuk',
            NULL,
            '959.82834 Sejarah Nganjuk',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sawahan, Ngetos, Berbek, Loceret, Pace, Prambon, Ngronggot, Kertosono, Patianrowo, Baron, Tanjunganom,"},{"type":"note","text":"Sukomoro, Nganjuk, Bagor, Wilangan, Rejoso, Gondang, Ngluyu, Lengkong, Jatikalen."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":62,"raw_title":"959.82834 Sejarah Nganjuk"}]'::jsonb,
            62,
            'Begitu juga sejarah Sawahan, Ngetos, Berbek, Loceret, Pace, Prambon, Ngronggot, Kertosono, Patianrowo, Baron, Tanjunganom,
Sukomoro, Nganjuk, Bagor, Wilangan, Rejoso, Gondang, Ngluyu, Lengkong, Jatikalen.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82835'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82835',
            'Sejarah Magetan',
            NULL,
            '959.82835 Sejarah Magetan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Poncol, Parang, Lembeyan, Takeran, Kawedanan, Magetan, Plaosan, Panekan, Sukomoro, Bendo, Maospati,"},{"type":"note","text":"Barat, Karangrejo, Karas, Kartoharjo, Ngariboyo, Nguntoronadi, Sidorejo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":62,"raw_title":"959.82835 Sejarah Magetan"}]'::jsonb,
            62,
            'Begitu juga sejarah Poncol, Parang, Lembeyan, Takeran, Kawedanan, Magetan, Plaosan, Panekan, Sukomoro, Bendo, Maospati,
Barat, Karangrejo, Karas, Kartoharjo, Ngariboyo, Nguntoronadi, Sidorejo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82841',
            'Sejarah Bojonegoro',
            NULL,
            '959.82841 Sejarah Bojonegoro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Ngraho, Tambakrejo, Ngambon, Ngasem, Bubulan, Dander, Sugihwaras, Kedungadem, Kepoh Baru, Baureno,"},{"type":"note","text":"Kanor, Sumberejo, Balen, Kapas, Bojonegoro, Kalitidu, Malo, Purwosari, Padangan, Kasiman, Temayang, Margomulyo, Trucuk,"},{"type":"note","text":"Sukosewu, Kedewan, Gondang, Sekar, Gayam."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":63,"raw_title":"959.82841 Sejarah Bojonegoro"}]'::jsonb,
            63,
            'Begitu juga sejarah Ngraho, Tambakrejo, Ngambon, Ngasem, Bubulan, Dander, Sugihwaras, Kedungadem, Kepoh Baru, Baureno,
Kanor, Sumberejo, Balen, Kapas, Bojonegoro, Kalitidu, Malo, Purwosari, Padangan, Kasiman, Temayang, Margomulyo, Trucuk,
Sukosewu, Kedewan, Gondang, Sekar, Gayam.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82842',
            'Sejarah Tuban',
            NULL,
            '959.82842 Sejarah Tuban',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kenduruan, Jatirogo, Bangilan, Bancar, Senori, Tambakboyo, Singgahan, Kerek, Parengan, Montong, Soko, Jenu,"},{"type":"note","text":"Merakurak, Rengel, Semanding, Tuban, Plumpang, Palang, Widang, Grabagan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":63,"raw_title":"959.82842 Sejarah Tuban"}]'::jsonb,
            63,
            'Begitu juga sejarah Kenduruan, Jatirogo, Bangilan, Bancar, Senori, Tambakboyo, Singgahan, Kerek, Parengan, Montong, Soko, Jenu,
Merakurak, Rengel, Semanding, Tuban, Plumpang, Palang, Widang, Grabagan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82843'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82843',
            'Sejarah Lamongan',
            NULL,
            '959.82843 Sejarah Lamongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sukorame, Bluluk, Modo, Ngimbang, Babat, Kedungpring, Brondong, Laren, Sekaran, Maduran, Sambeng, Sugio,"},{"type":"note","text":"Pucuk, Paciran, Solokuro, Mantup, Sukodadi, Karanggeneng, Kembangbahu, Kalitengah, Turi, Lamongan, Tikung, Karangbinangun,"},{"type":"note","text":"Deket, Glagah, Sarirejo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":63,"raw_title":"959.82843 Sejarah Lamongan"}]'::jsonb,
            63,
            'Begitu juga sejarah Sukorame, Bluluk, Modo, Ngimbang, Babat, Kedungpring, Brondong, Laren, Sekaran, Maduran, Sambeng, Sugio,
Pucuk, Paciran, Solokuro, Mantup, Sukodadi, Karanggeneng, Kembangbahu, Kalitengah, Turi, Lamongan, Tikung, Karangbinangun,
Deket, Glagah, Sarirejo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82851'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82851',
            'Sejarah Kabupaten Mojokerto',
            NULL,
            '959.82851 Sejarah Kabupaten Mojokerto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Jatirejo, Gondang, Pacet, Trawas, Ngoro, Pungging, Kutorejo, Mojosari, Dlanggu, Bangsal, Puri, Trowulan, Sooko,"},{"type":"note","text":"Gedeg, Kemlagi, Jetis, Dawarblandong, Mojoanyar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":63,"raw_title":"959.82851 Sejarah Kabupaten Mojokerto"}]'::jsonb,
            63,
            'Begitu juga sejarah Jatirejo, Gondang, Pacet, Trawas, Ngoro, Pungging, Kutorejo, Mojosari, Dlanggu, Bangsal, Puri, Trowulan, Sooko,
Gedeg, Kemlagi, Jetis, Dawarblandong, Mojoanyar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82852',
            'Sejarah Kota Mojokerto',
            NULL,
            '959.82852 Sejarah Kota Mojokerto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Prajurit Kulon, Magersari."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":64,"raw_title":"959.82852 Sejarah Kota Mojokerto"}]'::jsonb,
            64,
            'Begitu juga sejarah Prajurit Kulon, Magersari.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82853'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82853',
            'Sejarah Jombang',
            NULL,
            '959.82853 Sejarah Jombang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Perak, Gudo, Ngoro, Bareng, Wonosalam, Mojoagung, Mojowarno, Diwek, Jombang, Peterongan, Sumobito,"},{"type":"note","text":"Kesamben, Tembelang, Ploso, Plandaan, Kabuh, Kudu, Bandarkedungmulyo, Jogoroto, Megaluh, Ngusikan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":64,"raw_title":"959.82853 Sejarah Jombang"}]'::jsonb,
            64,
            'Begitu juga sejarah Perak, Gudo, Ngoro, Bareng, Wonosalam, Mojoagung, Mojowarno, Diwek, Jombang, Peterongan, Sumobito,
Kesamben, Tembelang, Ploso, Plandaan, Kabuh, Kudu, Bandarkedungmulyo, Jogoroto, Megaluh, Ngusikan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82854'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82854',
            'Sejarah Gresik',
            NULL,
            '959.82854 Sejarah Gresik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Dukun, Balongpanggang, Panceng, Benjeng, Duduksampeyan, Wringinanom, Ujungpangkah, Kedamean, Sidayu,"},{"type":"note","text":"Manyar, Cerme, Bungah, Menganti, Kebomas, Driyorejo, Gresik, Sangkapura, Tambak."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":64,"raw_title":"959.82854 Sejarah Gresik"}]'::jsonb,
            64,
            'Begitu juga sejarah Dukun, Balongpanggang, Panceng, Benjeng, Duduksampeyan, Wringinanom, Ujungpangkah, Kedamean, Sidayu,
Manyar, Cerme, Bungah, Menganti, Kebomas, Driyorejo, Gresik, Sangkapura, Tambak.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82861'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82861',
            'Sejarah Surabaya',
            NULL,
            '959.82861 Sejarah Surabaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Karangpilang, Wonocolo, Rungkut, Wonokromo, Tegalsari, Sawahan, Genteng, Gubeng, Sukolilo, Tambaksari,"},{"type":"note","text":"Simokerto, Pabean Cantikan, Bubutan, Tandes, Krembangan, Semampir, Kenjeran, Lakarsantri, Benowo, Wiyung, Dukuh Pakis,"},{"type":"note","text":"Gayungan, Jambangan, Tenggilis Mejoyo, Gunung Anyar, Mulyorejo, Sukomanunggal, Asem Rowo, Bulak, Pakal, Sambikerep."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh sejarah Perang 10 November 1945 di Surabaya 959.8286103."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":65,"raw_title":"959.82861 Sejarah Surabaya"}]'::jsonb,
            65,
            'Begitu juga sejarah Karangpilang, Wonocolo, Rungkut, Wonokromo, Tegalsari, Sawahan, Genteng, Gubeng, Sukolilo, Tambaksari,
Simokerto, Pabean Cantikan, Bubutan, Tandes, Krembangan, Semampir, Kenjeran, Lakarsantri, Benowo, Wiyung, Dukuh Pakis,
Gayungan, Jambangan, Tenggilis Mejoyo, Gunung Anyar, Mulyorejo, Sukomanunggal, Asem Rowo, Bulak, Pakal, Sambikerep.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh sejarah Perang 10 November 1945 di Surabaya 959.8286103.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82862'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82862',
            'Sejarah Sidoarjo',
            NULL,
            '959.82862 Sejarah Sidoarjo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tarik, Prambon, Krembung, Porong, Jabon, Tanggulangin, Candi, Sidoarjo, Tulangan, Wonoayu, Krian,"},{"type":"note","text":"Balongbendo, Taman, Sukodono, Buduran, Gedangan, Sedati, Waru."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":65,"raw_title":"959.82862 Sejarah Sidoarjo"}]'::jsonb,
            65,
            'Begitu juga sejarah Tarik, Prambon, Krembung, Porong, Jabon, Tanggulangin, Candi, Sidoarjo, Tulangan, Wonoayu, Krian,
Balongbendo, Taman, Sukodono, Buduran, Gedangan, Sedati, Waru.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82863'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82863',
            'Sejarah Kabupaten Pasuruan',
            NULL,
            '959.82863 Sejarah Kabupaten Pasuruan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Purwodadi, Tutur, Puspo, Lumbang, Pasrepan, Kejayan, Wonorejo, Purwosari, Sukorejo, Prigen, Pandaan, Gempol,"},{"type":"note","text":"Beji, Bangil, Rembang, Kraton, Pohjentrek, Gondangwetan, Winongan, Grati, Nguling, Lekok, Rejoso, Tosari."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":65,"raw_title":"959.82863 Sejarah Kabupaten Pasuruan"}]'::jsonb,
            65,
            'Begitu juga sejarah Purwodadi, Tutur, Puspo, Lumbang, Pasrepan, Kejayan, Wonorejo, Purwosari, Sukorejo, Prigen, Pandaan, Gempol,
Beji, Bangil, Rembang, Kraton, Pohjentrek, Gondangwetan, Winongan, Grati, Nguling, Lekok, Rejoso, Tosari.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82864'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82864',
            'Sejarah Kota Pasuruan',
            NULL,
            '959.82864 Sejarah Kota Pasuruan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Gadingrejo, Purworejo, Bugul Kidul, Panggungrejo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":65,"raw_title":"959.82864 Sejarah Kota Pasuruan"}]'::jsonb,
            65,
            'Begitu juga sejarah Gadingrejo, Purworejo, Bugul Kidul, Panggungrejo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82871'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82871',
            'Sejarah Bondowoso',
            NULL,
            '959.82871 Sejarah Bondowoso',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Maesan, Tamanan, Tlogosari, Sukosari, Pujer, Grujugan, Curahdami, Tenggarang, Wonosari, Tapen, Bondowoso,"},{"type":"note","text":"Wringin, Tegalampel, Klabang, Cermee, Prajekan, Pakem, Sumberwringin, Sempol, Binakal, Taman Krocok, Botolinggo, Jambesari"},{"type":"note","text":"Darus Sholah."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":65,"raw_title":"959.82871 Sejarah Bondowoso"}]'::jsonb,
            65,
            'Begitu juga sejarah Maesan, Tamanan, Tlogosari, Sukosari, Pujer, Grujugan, Curahdami, Tenggarang, Wonosari, Tapen, Bondowoso,
Wringin, Tegalampel, Klabang, Cermee, Prajekan, Pakem, Sumberwringin, Sempol, Binakal, Taman Krocok, Botolinggo, Jambesari
Darus Sholah.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82872'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82872',
            'Sejarah Situbondo',
            NULL,
            '959.82872 Sejarah Situbondo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Jatibanteng, Besuki, Suboh, Mlandingan, Kendit, Panarukan, Situbondo, Panji, Mangaran, Kapongan, Arjasa,"},{"type":"note","text":"Jangkar, Asembagus, Banyuputih, Sumbermalang, Banyuglugur, Bungatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":66,"raw_title":"959.82872 Sejarah Situbondo"}]'::jsonb,
            66,
            'Begitu juga sejarah Jatibanteng, Besuki, Suboh, Mlandingan, Kendit, Panarukan, Situbondo, Panji, Mangaran, Kapongan, Arjasa,
Jangkar, Asembagus, Banyuputih, Sumbermalang, Banyuglugur, Bungatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82873'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82873',
            'Sejarah Kabupaten Probolinggo',
            NULL,
            '959.82873 Sejarah Kabupaten Probolinggo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sukapura, Sumber, Kuripan, Bantaran, Leces, Banyuanyar, Tiris, Krucil, Gading, Pakuniran, Kotaanyar, Paiton,"},{"type":"note","text":"Besuk, Kraksaan, Krejengan, Pejarakan, Maron, Gending, Dringu, Tegalsiwalan, Sumberasih, Wonomerto, Tongas, Lumbang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":66,"raw_title":"959.82873 Sejarah Kabupaten Probolinggo"}]'::jsonb,
            66,
            'Begitu juga sejarah Sukapura, Sumber, Kuripan, Bantaran, Leces, Banyuanyar, Tiris, Krucil, Gading, Pakuniran, Kotaanyar, Paiton,
Besuk, Kraksaan, Krejengan, Pejarakan, Maron, Gending, Dringu, Tegalsiwalan, Sumberasih, Wonomerto, Tongas, Lumbang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82874'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82874',
            'Sejarah Kota Probolinggo',
            NULL,
            '959.82874 Sejarah Kota Probolinggo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kademangan, Wonoasih, Mayangan, Kanigaran, Kedopak."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":66,"raw_title":"959.82874 Sejarah Kota Probolinggo"}]'::jsonb,
            66,
            'Begitu juga sejarah Kademangan, Wonoasih, Mayangan, Kanigaran, Kedopak.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82881'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82881',
            'Sejarah Jember',
            NULL,
            '959.82881 Sejarah Jember',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8288' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Jombang, Kencong, Sumberbaru, Gumukmas, Umbulsari, Tanggul, Semboro, Puger, Bangsalsari, Balung, Wuluhan,"},{"type":"note","text":"Ambulu, Rambipuji, Panti, Sukorambi, Jenggawah, Ajung, Tempurejo, Kaliwates, Patrang, Sumbersari, Arjasa, Mumbulsari, Pakusari,"},{"type":"note","text":"Jelbuk, Mayang, Kalisat, Ledokombo, Sukowono, Silo, Sumberjambe."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":66,"raw_title":"959.82881 Sejarah Jember"}]'::jsonb,
            66,
            'Begitu juga sejarah Jombang, Kencong, Sumberbaru, Gumukmas, Umbulsari, Tanggul, Semboro, Puger, Bangsalsari, Balung, Wuluhan,
Ambulu, Rambipuji, Panti, Sukorambi, Jenggawah, Ajung, Tempurejo, Kaliwates, Patrang, Sumbersari, Arjasa, Mumbulsari, Pakusari,
Jelbuk, Mayang, Kalisat, Ledokombo, Sukowono, Silo, Sumberjambe.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82882'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82882',
            'Sejarah Banyuwangi',
            NULL,
            '959.82882 Sejarah Banyuwangi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8288' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pesanggaran, Bangorejo, Purwoharjom Tegaldlimo, Muncar, Cluring, Gambiran, Srono, Genteng, Glenmore,"},{"type":"note","text":"Kalibaru, Singojuruh, Rogojampi, Kabat, Glagah, Banyuwangi, Giri, Wongsorejo, Songgon, Sempu, Kalipuro, Siliragung, Tegalsari, Licin."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":67,"raw_title":"959.82882 Sejarah Banyuwangi"}]'::jsonb,
            67,
            'Begitu juga sejarah Pesanggaran, Bangorejo, Purwoharjom Tegaldlimo, Muncar, Cluring, Gambiran, Srono, Genteng, Glenmore,
Kalibaru, Singojuruh, Rogojampi, Kabat, Glagah, Banyuwangi, Giri, Wongsorejo, Songgon, Sempu, Kalipuro, Siliragung, Tegalsari, Licin.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82891'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82891',
            'Sejarah Bangkalan',
            NULL,
            '959.82891 Sejarah Bangkalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bangkalan, Socah, Burneh, Kamal, Arosbaya, Geger, Klampis, Sepulu, Tanjung Bumi, Kokop, Kwanyar, Labang,"},{"type":"note","text":"Tanah Merah, Tragah, Blega, Modung, Konang, Galis."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":67,"raw_title":"959.82891 Sejarah Bangkalan"}]'::jsonb,
            67,
            'Begitu juga sejarah Bangkalan, Socah, Burneh, Kamal, Arosbaya, Geger, Klampis, Sepulu, Tanjung Bumi, Kokop, Kwanyar, Labang,
Tanah Merah, Tragah, Blega, Modung, Konang, Galis.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82892'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82892',
            'Sejarah Sampang',
            NULL,
            '959.82892 Sejarah Sampang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sreseh, Torjun, Sampang, Camplong, Omben, Kedungdung, Jrengik, Tambelangan, Banyuates, Robatal,"},{"type":"note","text":"Sokobanah, Ketapang, Pangarengan, Karangpenang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":67,"raw_title":"959.82892 Sejarah Sampang"}]'::jsonb,
            67,
            'Begitu juga sejarah Sreseh, Torjun, Sampang, Camplong, Omben, Kedungdung, Jrengik, Tambelangan, Banyuates, Robatal,
Sokobanah, Ketapang, Pangarengan, Karangpenang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82893'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82893',
            'Sejarah Pamekasan',
            NULL,
            '959.82893 Sejarah Pamekasan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tlanakan, Pademawu, Galis, Pamekasan, Proppo, Palenga\"an, Pegantenan, Larangan, Pakong, Waru,"},{"type":"note","text":"Batumarmar, Kadur, Pasean."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":67,"raw_title":"959.82893 Sejarah Pamekasan"}]'::jsonb,
            67,
            'Begitu juga sejarah Tlanakan, Pademawu, Galis, Pamekasan, Proppo, Palenga"an, Pegantenan, Larangan, Pakong, Waru,
Batumarmar, Kadur, Pasean.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.82894'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.82894',
            'Sejarah Sumenep',
            NULL,
            '959.82894 Sejarah Sumenep',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Sumenep, Kalianget, Manding, Talango, Bluto, Saronggi, Lenteng, Gili Ginting, Guluk- Guluk, Ganding,"},{"type":"note","text":"Pragaan, Ambunten, Pasongsongan, Dasuk, Rubaru, Batang Batang, Batu Putih, Dungkek, Gapura, Gayam, Nonggunong, Ra\"as,"},{"type":"note","text":"Masalembu, Arjasa, Sapeken, Batuan, Kangayan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Kalimantan"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":67,"raw_title":"959.82894 Sejarah Sumenep"}]'::jsonb,
            67,
            'Begitu juga sejarah Kota Sumenep, Kalianget, Manding, Talango, Bluto, Saronggi, Lenteng, Gili Ginting, Guluk- Guluk, Ganding,
Pragaan, Ambunten, Pasongsongan, Dasuk, Rubaru, Batang Batang, Batu Putih, Dungkek, Gapura, Gayam, Nonggunong, Ra"as,
Masalembu, Arjasa, Sapeken, Batuan, Kangayan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Kalimantan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83211',
            'Sejarah Sambas',
            NULL,
            '959.83211 Sejarah Sambas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sambas, Teluk Keramat, Jawai, Tebas, Pemangkat, Sejangkung, Selakau, Paloh, Sajingan Besar, Subah, Galing,"},{"type":"note","text":"Tekarang, Semparuk, Jawai Selatan, Sebawi, Sajad, Tangaran, Selakau Timur, Salatiga."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":68,"raw_title":"959.83211 Sejarah Sambas"}]'::jsonb,
            68,
            'Begitu juga sejarah Sambas, Teluk Keramat, Jawai, Tebas, Pemangkat, Sejangkung, Selakau, Paloh, Sajingan Besar, Subah, Galing,
Tekarang, Semparuk, Jawai Selatan, Sebawi, Sajad, Tangaran, Selakau Timur, Salatiga.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83212',
            'Sejarah Singkawang',
            NULL,
            '959.83212 Sejarah Singkawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Singkawang Tengah, Singkawang Barat, Singkawang Timur, Singkawang Utara, Singkawang Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":68,"raw_title":"959.83212 Sejarah Singkawang"}]'::jsonb,
            68,
            'Begitu juga sejarah Singkawang Tengah, Singkawang Barat, Singkawang Timur, Singkawang Utara, Singkawang Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83221',
            'Sejarah Bengkayang',
            NULL,
            '959.83221 Sejarah Bengkayang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sungai Raya, Samalantan, Ledo, Bengkayang, Seluas, Sanggau Ledo, Jagoi Babang, Monterado, Teriak, Suti"},{"type":"note","text":"Semarang, Capkala, Siding, Lumar, Sungai Betung, Sungai Raya Kepulauan, Lembah Bawang, Tujuh Belas."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":68,"raw_title":"959.83221 Sejarah Bengkayang"}]'::jsonb,
            68,
            'Begitu juga sejarah Sungai Raya, Samalantan, Ledo, Bengkayang, Seluas, Sanggau Ledo, Jagoi Babang, Monterado, Teriak, Suti
Semarang, Capkala, Siding, Lumar, Sungai Betung, Sungai Raya Kepulauan, Lembah Bawang, Tujuh Belas.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83222',
            'Sejarah Landak',
            NULL,
            '959.83222 Sejarah Landak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Ngabang, Mempawah Hulu, Menjalin, Mandor, Air Besar, Menyuke, Sengah Temila, Meranti, Kuala Behe, Sebangki,"},{"type":"note","text":"Jelimpo, Banyuke Hulu, Sompak."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":69,"raw_title":"959.83222 Sejarah Landak"}]'::jsonb,
            69,
            'Begitu juga sejarah Ngabang, Mempawah Hulu, Menjalin, Mandor, Air Besar, Menyuke, Sengah Temila, Meranti, Kuala Behe, Sebangki,
Jelimpo, Banyuke Hulu, Sompak.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [959.81436 … 959.83222] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
