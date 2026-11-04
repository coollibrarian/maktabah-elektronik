-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [959.83231 … 959.86512] (Bagian 26 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83231',
            'Sejarah Kabupaten Pontianak',
            NULL,
            '959.83231 Sejarah Kabupaten Pontianak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mempawah Hilir, Toho, Sungai Pinyuh, Siantan, Sungai Kunyit, Mempawah Timur, Anjongan, Sadaniang, Segedong."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":69,"raw_title":"959.83231 Sejarah Kabupaten Pontianak"}]'::jsonb,
            69,
            'Begitu juga sejarah Mempawah Hilir, Toho, Sungai Pinyuh, Siantan, Sungai Kunyit, Mempawah Timur, Anjongan, Sadaniang, Segedong.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83232',
            'Sejarah Kota Pontianak',
            NULL,
            '959.83232 Sejarah Kota Pontianak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pontianak Selatan, Pontianak Timur, Pontianak Barat, Pontianak Utara, Pontianak Kota, Pontianak Tenggara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":69,"raw_title":"959.83232 Sejarah Kota Pontianak"}]'::jsonb,
            69,
            'Begitu juga sejarah Pontianak Selatan, Pontianak Timur, Pontianak Barat, Pontianak Utara, Pontianak Kota, Pontianak Tenggara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83233'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83233',
            'Sejarah Kubu Raya',
            NULL,
            '959.83233 Sejarah Kubu Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sungai Raya, Kuala Mandor-B, Sungai Ambawang, Terentang, Batu Ampar, Kubu, Rasau Jaya, Teluk Pakedai,"},{"type":"note","text":"Sungai Kakap."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":69,"raw_title":"959.83233 Sejarah Kubu Raya"}]'::jsonb,
            69,
            'Begitu juga sejarah Sungai Raya, Kuala Mandor-B, Sungai Ambawang, Terentang, Batu Ampar, Kubu, Rasau Jaya, Teluk Pakedai,
Sungai Kakap.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83241',
            'Sejarah Ketapang',
            NULL,
            '959.83241 Sejarah Ketapang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Matan Hilir Hulu, Marau, Manis Mata, Kendawangan, Sandai, Sungai Laur, Simpang Hulu, Nanga Tayap, Matan Hilir"},{"type":"note","text":"Selatan, Tumbang Titi, Jelai Hulu, Delta Pawan, Muara Pawan, Benua Kayong, Hulu Sungai, Simpang Dua, Air Upas, Singkup,"},{"type":"note","text":"Pemahan, Sungai Melayu Rayak."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":70,"raw_title":"959.83241 Sejarah Ketapang"}]'::jsonb,
            70,
            'Begitu juga sejarah Matan Hilir Hulu, Marau, Manis Mata, Kendawangan, Sandai, Sungai Laur, Simpang Hulu, Nanga Tayap, Matan Hilir
Selatan, Tumbang Titi, Jelai Hulu, Delta Pawan, Muara Pawan, Benua Kayong, Hulu Sungai, Simpang Dua, Air Upas, Singkup,
Pemahan, Sungai Melayu Rayak.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83242',
            'Sejarah Kayong Utara',
            NULL,
            '959.83242 Sejarah Kayong Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sukadana, Simpang Hilir, Teluk Batang, Seponti, Pulau Maya, Kepulauan Karimata."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":70,"raw_title":"959.83242 Sejarah Kayong Utara"}]'::jsonb,
            70,
            'Begitu juga sejarah Sukadana, Simpang Hilir, Teluk Batang, Seponti, Pulau Maya, Kepulauan Karimata.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83243',
            'Sejarah Melawi',
            NULL,
            '959.83243 Sejarah Melawi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Belimbing, Nanga Pinoh, Ella Hilir, Menukung, Sayan, Tanah Pinoh, Sokan, Pinoh Utara, Pinoh Selatan, Belimbing"},{"type":"note","text":"Hulu, Tanah Pinoh Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":70,"raw_title":"959.83243 Sejarah Melawi"}]'::jsonb,
            70,
            'Begitu juga sejarah Belimbing, Nanga Pinoh, Ella Hilir, Menukung, Sayan, Tanah Pinoh, Sokan, Pinoh Utara, Pinoh Selatan, Belimbing
Hulu, Tanah Pinoh Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83251'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83251',
            'Sejarah Sanggau',
            NULL,
            '959.83251 Sejarah Sanggau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kapuas, Mukok, Noyan, Jangkang, Bonti, Beduai, Sekayam, Kembayan, Parindu, Tayan Hulu, Tayan Hilir, Balai,"},{"type":"note","text":"Toba, Meliau, Entikong."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":70,"raw_title":"959.83251 Sejarah Sanggau"}]'::jsonb,
            70,
            'Begitu juga sejarah Kapuas, Mukok, Noyan, Jangkang, Bonti, Beduai, Sekayam, Kembayan, Parindu, Tayan Hulu, Tayan Hilir, Balai,
Toba, Meliau, Entikong.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83252',
            'Sejarah Sekadau',
            NULL,
            '959.83252 Sejarah Sekadau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sekadau Hilir, Sekadau Hulu, Nanga Taman, Nanga Mahap, Belitang Hilir, Belitang, Belitang Hulu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":70,"raw_title":"959.83252 Sejarah Sekadau"}]'::jsonb,
            70,
            'Begitu juga sejarah Sekadau Hilir, Sekadau Hulu, Nanga Taman, Nanga Mahap, Belitang Hilir, Belitang, Belitang Hulu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83261'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83261',
            'Sejarah Sintang',
            NULL,
            '959.83261 Sejarah Sintang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sintang, Tempunak, Sepauk, Ketaungu Hilir, Ketaungu Tengah, Ketaungu Hulu, Dedai, Kayan Hilir, Kayan Hulu,"},{"type":"note","text":"Serawai, Ambalau, Kelam Permai, Sungai Tebelian, Binjai Hulu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":71,"raw_title":"959.83261 Sejarah Sintang"}]'::jsonb,
            71,
            'Begitu juga sejarah Sintang, Tempunak, Sepauk, Ketaungu Hilir, Ketaungu Tengah, Ketaungu Hulu, Dedai, Kayan Hilir, Kayan Hulu,
Serawai, Ambalau, Kelam Permai, Sungai Tebelian, Binjai Hulu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83262',
            'Sejarah Kapuas Hulu',
            NULL,
            '959.83262 Sejarah Kapuas Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Putussibau Utara, Bika, Embaloh Hilir, Embaloh Hulu, Bunut Hilir, Bunut Hulu, Jongkong, Hulu Gunung, Selimbau,"},{"type":"note","text":"Semiatu, Seberuang, Batang Lupar, Empanang, Badau, Silat Hilir, Silat Hulu, Putussibau Selatan, Kalis, Boyan Tanjung, Mentebah,"},{"type":"note","text":"Pengkadan, Suhaid, Puring Kencana."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Kalimantan Tengah"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":71,"raw_title":"959.83262 Sejarah Kapuas Hulu"}]'::jsonb,
            71,
            'Begitu juga sejarah Putussibau Utara, Bika, Embaloh Hilir, Embaloh Hulu, Bunut Hilir, Bunut Hulu, Jongkong, Hulu Gunung, Selimbau,
Semiatu, Seberuang, Batang Lupar, Empanang, Badau, Silat Hilir, Silat Hulu, Putussibau Selatan, Kalis, Boyan Tanjung, Mentebah,
Pengkadan, Suhaid, Puring Kencana.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Kalimantan Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83411',
            'Sejarah Sukamara',
            NULL,
            '959.83411 Sejarah Sukamara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sukamara, Jelai, Balai Riam, Pantai Lunci, Permata Kecubung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":71,"raw_title":"959.83411 Sejarah Sukamara"}]'::jsonb,
            71,
            'Begitu juga sejarah Sukamara, Jelai, Balai Riam, Pantai Lunci, Permata Kecubung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83412',
            'Sejarah Kotawaringin Barat',
            NULL,
            '959.83412 Sejarah Kotawaringin Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kumai, Arut Selatan, Kotawaringin Lama, Arut Utara, Pangkalan Lada, Pangkalan Banteng."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":71,"raw_title":"959.83412 Sejarah Kotawaringin Barat"}]'::jsonb,
            71,
            'Begitu juga sejarah Kumai, Arut Selatan, Kotawaringin Lama, Arut Utara, Pangkalan Lada, Pangkalan Banteng.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83413'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83413',
            'Sejarah Lamandau',
            NULL,
            '959.83413 Sejarah Lamandau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lamandau, Delang, Bulik, Bulik Timur, Menthobi Raya, Sematu Jaya, Belantikan Raya, Batang Kawa."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":72,"raw_title":"959.83413 Sejarah Lamandau"}]'::jsonb,
            72,
            'Begitu juga sejarah Lamandau, Delang, Bulik, Bulik Timur, Menthobi Raya, Sematu Jaya, Belantikan Raya, Batang Kawa.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83421',
            'Sejarah Seruyan',
            NULL,
            '959.83421 Sejarah Seruyan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Seruyan Hilir, Seruyan Tengah, Danau Sembuluh, Hanau, Seruyan Hulu, Seruyan Hilir Timur, Seruyan Raya, Danau"},{"type":"note","text":"Seluluk, Batu Ampar, Suling Tambun, Sembuluh Raya, Natai Kelampai, Sepan Biha, Seruyan Hulu Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":72,"raw_title":"959.83421 Sejarah Seruyan"}]'::jsonb,
            72,
            'Begitu juga sejarah Seruyan Hilir, Seruyan Tengah, Danau Sembuluh, Hanau, Seruyan Hulu, Seruyan Hilir Timur, Seruyan Raya, Danau
Seluluk, Batu Ampar, Suling Tambun, Sembuluh Raya, Natai Kelampai, Sepan Biha, Seruyan Hulu Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83422',
            'Sejarah Kotawaringin Timur',
            NULL,
            '959.83422 Sejarah Kotawaringin Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8342' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Besi, Cempaga, Mentaya Hulu, Parenggean, Baamang, Mentawa Baru ketapang, Mentaya Hilir Utara,"},{"type":"note","text":"Mentaya Hilir Selatan, Pulau Hanaut, Antang Kalang, Teluk Sampit, Seranau, Cempaga Hulu, Telawang, Bukit Santuai, Tualan Hulu,"},{"type":"note","text":"Telaga Antang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":72,"raw_title":"959.83422 Sejarah Kotawaringin Timur"}]'::jsonb,
            72,
            'Begitu juga sejarah Kota Besi, Cempaga, Mentaya Hulu, Parenggean, Baamang, Mentawa Baru ketapang, Mentaya Hilir Utara,
Mentaya Hilir Selatan, Pulau Hanaut, Antang Kalang, Teluk Sampit, Seranau, Cempaga Hulu, Telawang, Bukit Santuai, Tualan Hulu,
Telaga Antang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83431',
            'Sejarah Katingan',
            NULL,
            '959.83431 Sejarah Katingan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8343' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kampiang, Katingan Hilir, Tewang Sangalang Garing, Pulau Malan, Katingan Tengah, Sanaman Mantikei, Marikit,"},{"type":"note","text":"Katingan Hulu, Mendawai, Katingan Kuala, Tasik Payawan, Petak Malai, Bukit Raya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":72,"raw_title":"959.83431 Sejarah Katingan"}]'::jsonb,
            72,
            'Begitu juga sejarah Kampiang, Katingan Hilir, Tewang Sangalang Garing, Pulau Malan, Katingan Tengah, Sanaman Mantikei, Marikit,
Katingan Hulu, Mendawai, Katingan Kuala, Tasik Payawan, Petak Malai, Bukit Raya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83432',
            'Sejarah Gunung Mas',
            NULL,
            '959.83432 Sejarah Gunung Mas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8343' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sepang Simin, Kurun, Tewah, Kahayan Hulu Utara, Rungan, Manuhing, Mihing Raya, Damang Batu, Miri Manasa,"},{"type":"note","text":"Rungan Hulu, Mahuning Raya, Rungan Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":73,"raw_title":"959.83432 Sejarah Gunung Mas"}]'::jsonb,
            73,
            'Begitu juga sejarah Sepang Simin, Kurun, Tewah, Kahayan Hulu Utara, Rungan, Manuhing, Mihing Raya, Damang Batu, Miri Manasa,
Rungan Hulu, Mahuning Raya, Rungan Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83441',
            'Sejarah Palangka Raya',
            NULL,
            '959.83441 Sejarah Palangka Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8344' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pahandut, Bukit Batu, Jekan Raya, Sabangau, Rakumpit."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":73,"raw_title":"959.83441 Sejarah Palangka Raya"}]'::jsonb,
            73,
            'Begitu juga sejarah Pahandut, Bukit Batu, Jekan Raya, Sabangau, Rakumpit.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83442',
            'Sejarah Pulang Pisau',
            NULL,
            '959.83442 Sejarah Pulang Pisau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8344' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pandih Batu, Kahayan Kuala, Kahayan Tengah, Banama Tingang, Kahayan Hilir, Maliku, Jabiren, Sebangau Kuala."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":73,"raw_title":"959.83442 Sejarah Pulang Pisau"}]'::jsonb,
            73,
            'Begitu juga sejarah Pandih Batu, Kahayan Kuala, Kahayan Tengah, Banama Tingang, Kahayan Hilir, Maliku, Jabiren, Sebangau Kuala.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83443',
            'Sejarah Kapuas',
            NULL,
            '959.83443 Sejarah Kapuas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8344' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Selat, Kapuas Hilir, Kapuas Timur, Kapuas Kuala, Kapuas Barat, Pulau Petak, Kapuas Murung, Basarang,"},{"type":"note","text":"Mantangai, Timpah, Kapuas Tengah, Kapuas Hulu, Tamban Catur, Pasak Talawang, Mandau Talawang, Dadahup, Bataguh."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":73,"raw_title":"959.83443 Sejarah Kapuas"}]'::jsonb,
            73,
            'Begitu juga sejarah Selat, Kapuas Hilir, Kapuas Timur, Kapuas Kuala, Kapuas Barat, Pulau Petak, Kapuas Murung, Basarang,
Mantangai, Timpah, Kapuas Tengah, Kapuas Hulu, Tamban Catur, Pasak Talawang, Mandau Talawang, Dadahup, Bataguh.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83451'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83451',
            'Sejarah Barito Selatan',
            NULL,
            '959.83451 Sejarah Barito Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Jenamas, Dusun Hilir, Karau Kuala, Dusun Utara, Gunung Bintang Awai, Dusun Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":73,"raw_title":"959.83451 Sejarah Barito Selatan"}]'::jsonb,
            73,
            'Begitu juga sejarah Jenamas, Dusun Hilir, Karau Kuala, Dusun Utara, Gunung Bintang Awai, Dusun Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83452',
            'Sejarah Barito Timur',
            NULL,
            '959.83452 Sejarah Barito Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Dusun Timur, Banua Lima, Patangkep Tutui, Awang, Dusun Tengah, Pematang Karau, Paju Epat, Raren Batuah,"},{"type":"note","text":"Paku, Karusen Janang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":74,"raw_title":"959.83452 Sejarah Barito Timur"}]'::jsonb,
            74,
            'Begitu juga sejarah Dusun Timur, Banua Lima, Patangkep Tutui, Awang, Dusun Tengah, Pematang Karau, Paju Epat, Raren Batuah,
Paku, Karusen Janang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83453'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83453',
            'Sejarah Barito Utara',
            NULL,
            '959.83453 Sejarah Barito Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Montalat, Gunung Timang, Gunung Purei, Teweh Timur, Teweh Tengah, Lahei, Teweh Baru, Teweh Selatan, Lahei"},{"type":"note","text":"Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":74,"raw_title":"959.83453 Sejarah Barito Utara"}]'::jsonb,
            74,
            'Begitu juga sejarah Montalat, Gunung Timang, Gunung Purei, Teweh Timur, Teweh Tengah, Lahei, Teweh Baru, Teweh Selatan, Lahei
Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83454'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83454',
            'Sejarah Murung Raya',
            NULL,
            '959.83454 Sejarah Murung Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Murung, Tanah Siang, Laung Tuhup, Permata Intan, Sumber Barito, Barito Tuhup Raya, Tanah Siang Selatan,"},{"type":"note","text":"Sungai Babuat, Seribu Riam, Uut Murung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Kalimantan Selatan"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":74,"raw_title":"959.83454 Sejarah Murung Raya"}]'::jsonb,
            74,
            'Begitu juga sejarah Murung, Tanah Siang, Laung Tuhup, Permata Intan, Sumber Barito, Barito Tuhup Raya, Tanah Siang Selatan,
Sungai Babuat, Seribu Riam, Uut Murung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Kalimantan Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83611'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83611',
            'Sejarah Banjarmasin',
            NULL,
            '959.83611 Sejarah Banjarmasin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Banjarmasin Selatan, Banjarmasin Timur, Banjarmasin Barat, Banjarmasin Utara, Banjarmasin Tengah."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":74,"raw_title":"959.83611 Sejarah Banjarmasin"}]'::jsonb,
            74,
            'Begitu juga sejarah Banjarmasin Selatan, Banjarmasin Timur, Banjarmasin Barat, Banjarmasin Utara, Banjarmasin Tengah.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83612'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83612',
            'Sejarah Tanah Laut',
            NULL,
            '959.83612 Sejarah Tanah Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Takisung, Jorong, Pelaihari, Kurau, Bati Bati, Panyipatan, Kintap, Tambang Ulang, Batu Ampar, Bajuin, Bumi"},{"type":"note","text":"Makmur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":75,"raw_title":"959.83612 Sejarah Tanah Laut"}]'::jsonb,
            75,
            'Begitu juga sejarah Takisung, Jorong, Pelaihari, Kurau, Bati Bati, Panyipatan, Kintap, Tambang Ulang, Batu Ampar, Bajuin, Bumi
Makmur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83613'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83613',
            'Sejarah Banjar Baru',
            NULL,
            '959.83613 Sejarah Banjar Baru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Landasan Ulin, Cempaka, Banjarbaru Utara, Banjarbaru Selatan, Liang Anggang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":75,"raw_title":"959.83613 Sejarah Banjar Baru"}]'::jsonb,
            75,
            'Begitu juga sejarah Landasan Ulin, Cempaka, Banjarbaru Utara, Banjarbaru Selatan, Liang Anggang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83614'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83614',
            'Sejarah Banjar',
            NULL,
            '959.83614 Sejarah Banjar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Aluh Aluh, Kertak Hanyar, Gambut, Sungai Tabuk, Martapura, Karang Intan, Astambul, Simpang Empat, Pengarom,"},{"type":"note","text":"Sungai Pinang, Aranio, Mataraman, Beruntung Baru, Martapura Barat, Martapura Timur, Sambung Makmur, Paramasan, Telaga"},{"type":"note","text":"Bauntung, Tatah Makmur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":75,"raw_title":"959.83614 Sejarah Banjar"}]'::jsonb,
            75,
            'Begitu juga sejarah Aluh Aluh, Kertak Hanyar, Gambut, Sungai Tabuk, Martapura, Karang Intan, Astambul, Simpang Empat, Pengarom,
Sungai Pinang, Aranio, Mataraman, Beruntung Baru, Martapura Barat, Martapura Timur, Sambung Makmur, Paramasan, Telaga
Bauntung, Tatah Makmur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83621',
            'Sejarah Barito Kuala',
            NULL,
            '959.83621 Sejarah Barito Kuala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tabunganen, Tamban, Anjir Pasar, Anjir Muara, Alalak, Mandastana, Rantau Badauh, Belawang, Cerbon, Bakumpai,"},{"type":"note","text":"Kuripan, Tabukan, Mekarsari, Barambai, Marabahan, Wanaraya, Jejangkit."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":75,"raw_title":"959.83621 Sejarah Barito Kuala"}]'::jsonb,
            75,
            'Begitu juga sejarah Tabunganen, Tamban, Anjir Pasar, Anjir Muara, Alalak, Mandastana, Rantau Badauh, Belawang, Cerbon, Bakumpai,
Kuripan, Tabukan, Mekarsari, Barambai, Marabahan, Wanaraya, Jejangkit.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83622',
            'Sejarah Tapin',
            NULL,
            '959.83622 Sejarah Tapin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Binuang, Tapin Selatan, Tapin Tengah, Tapin Utara, Candi Laras Selatan, Candi Laras Utara, Bakarangan, Piani,"},{"type":"note","text":"Bungur, Lokpaikat, Salam Babaris, Hatungun."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":75,"raw_title":"959.83622 Sejarah Tapin"}]'::jsonb,
            75,
            'Begitu juga sejarah Binuang, Tapin Selatan, Tapin Tengah, Tapin Utara, Candi Laras Selatan, Candi Laras Utara, Bakarangan, Piani,
Bungur, Lokpaikat, Salam Babaris, Hatungun.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83631'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83631',
            'Sejarah Hulu Sungai Selatan',
            NULL,
            '959.83631 Sejarah Hulu Sungai Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sungai Raya, Padang Batung, Telaga Langsat, Angkinang, Kandangan, Simpur, Daha Selatan, Daha Utara,"},{"type":"note","text":"Kalumpang, Loksado, Daha Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":76,"raw_title":"959.83631 Sejarah Hulu Sungai Selatan"}]'::jsonb,
            76,
            'Begitu juga sejarah Sungai Raya, Padang Batung, Telaga Langsat, Angkinang, Kandangan, Simpur, Daha Selatan, Daha Utara,
Kalumpang, Loksado, Daha Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83632',
            'Sejarah Hulu Sungai Tengah',
            NULL,
            '959.83632 Sejarah Hulu Sungai Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Haruyan, Batu Benawa, Labuan Amas Selatan, Labuan Amas Utara, Pandawan, Barabai, Batang Alai Selatan,"},{"type":"note","text":"Batang Alai Utara, Hantakan, Batang Alai Timur, Limpasu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":76,"raw_title":"959.83632 Sejarah Hulu Sungai Tengah"}]'::jsonb,
            76,
            'Begitu juga sejarah Haruyan, Batu Benawa, Labuan Amas Selatan, Labuan Amas Utara, Pandawan, Barabai, Batang Alai Selatan,
Batang Alai Utara, Hantakan, Batang Alai Timur, Limpasu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83633'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83633',
            'Sejarah Hulu Sungai Utara',
            NULL,
            '959.83633 Sejarah Hulu Sungai Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Danau Panggung, Babirik, Sungai Pandan, Amuntai Selatan, Amuntai Tengah, Amuntai Utara, Banjang, Haur"},{"type":"note","text":"Gading, Paminggir, Sungai Tabukan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":76,"raw_title":"959.83633 Sejarah Hulu Sungai Utara"}]'::jsonb,
            76,
            'Begitu juga sejarah Danau Panggung, Babirik, Sungai Pandan, Amuntai Selatan, Amuntai Tengah, Amuntai Utara, Banjang, Haur
Gading, Paminggir, Sungai Tabukan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83641'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83641',
            'Sejarah Tabalong',
            NULL,
            '959.83641 Sejarah Tabalong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Banua Lawas, Kelua, Tanta, Tanjung, Haruai, Murung Pudak, Muara Uya, Muara Harus, Pugaan, Upau, Jaro,"},{"type":"note","text":"Bintang Ara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":76,"raw_title":"959.83641 Sejarah Tabalong"}]'::jsonb,
            76,
            'Begitu juga sejarah Banua Lawas, Kelua, Tanta, Tanjung, Haruai, Murung Pudak, Muara Uya, Muara Harus, Pugaan, Upau, Jaro,
Bintang Ara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83642'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83642',
            'Sejarah Balangan',
            NULL,
            '959.83642 Sejarah Balangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Juai, Halong, Awayan, Batu Mandi, Lampihong, Paringin, Paringin Selatan, Tebing Tinggi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":77,"raw_title":"959.83642 Sejarah Balangan"}]'::jsonb,
            77,
            'Begitu juga sejarah Juai, Halong, Awayan, Batu Mandi, Lampihong, Paringin, Paringin Selatan, Tebing Tinggi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83651'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83651',
            'Sejarah Kotabaru',
            NULL,
            '959.83651 Sejarah Kotabaru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8365' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pulausembilan, Pulaulaut Barat, Pulaulaut Selatan, Pulaulaut Timur, Pulausebuku, Pulaulaut Utara, Kelumpang"},{"type":"note","text":"Selatan, Kelumpang Hulu, Kelumpang Tengah, Kelumpang Utara, Pamukan Selatan, Sampanahan, Pamukan Utara, Hampang,"},{"type":"note","text":"Sungaidurian, Pulaulaut Tengah, Kelumpang Hilir, Kelumpang Barat, Pamukan Barat, Pulaulaut Kepulauan, Pulaulaut Tanjung Selayar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":77,"raw_title":"959.83651 Sejarah Kotabaru"}]'::jsonb,
            77,
            'Begitu juga sejarah Pulausembilan, Pulaulaut Barat, Pulaulaut Selatan, Pulaulaut Timur, Pulausebuku, Pulaulaut Utara, Kelumpang
Selatan, Kelumpang Hulu, Kelumpang Tengah, Kelumpang Utara, Pamukan Selatan, Sampanahan, Pamukan Utara, Hampang,
Sungaidurian, Pulaulaut Tengah, Kelumpang Hilir, Kelumpang Barat, Pamukan Barat, Pulaulaut Kepulauan, Pulaulaut Tanjung Selayar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83652'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83652',
            'Sejarah Tanah Bumbu',
            NULL,
            '959.83652 Sejarah Tanah Bumbu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8365' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Batu Licin, Kusan Hilir, Sungai Loban, Satui, Kusan Hulu, Simpang Empat, Karang Bintang, Mantewe, Angsana,"},{"type":"note","text":"Kuranji."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Kalimantan Timur"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":77,"raw_title":"959.83652 Sejarah Tanah Bumbu"}]'::jsonb,
            77,
            'Begitu juga sejarah Batu Licin, Kusan Hilir, Sungai Loban, Satui, Kusan Hulu, Simpang Empat, Karang Bintang, Mantewe, Angsana,
Kuranji.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Kalimantan Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83811',
            'Sejarah Balikpapan',
            NULL,
            '959.83811 Sejarah Balikpapan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Balikpapan Timur, Balikpapan Barat, Balikpapan Utara, Balikpapan Tengah, Balikpapan Selatan, Balikpapan Kota."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":78,"raw_title":"959.83811 Sejarah Balikpapan"}]'::jsonb,
            78,
            'Begitu juga sejarah Balikpapan Timur, Balikpapan Barat, Balikpapan Utara, Balikpapan Tengah, Balikpapan Selatan, Balikpapan Kota.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83812',
            'Sejarah Paser',
            NULL,
            '959.83812 Sejarah Paser',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Batu Sopang, Tanjung Harapan, Pasir Balengkong, Tanah Grogot, Kuaro, Long Ikis, Muara Komam, Long Kali, Batu"},{"type":"note","text":"Engau, Muara Samu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":78,"raw_title":"959.83812 Sejarah Paser"}]'::jsonb,
            78,
            'Begitu juga sejarah Batu Sopang, Tanjung Harapan, Pasir Balengkong, Tanah Grogot, Kuaro, Long Ikis, Muara Komam, Long Kali, Batu
Engau, Muara Samu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83813',
            'Sejarah Penajam Paser Utara',
            NULL,
            '959.83813 Sejarah Penajam Paser Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8381' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Penajam, Waru, Babulu, Sepaku."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":78,"raw_title":"959.83813 Sejarah Penajam Paser Utara"}]'::jsonb,
            78,
            'Begitu juga sejarah Penajam, Waru, Babulu, Sepaku.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83821',
            'Sejarah Kutai Barat',
            NULL,
            '959.83821 Sejarah Kutai Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Iram, Melak, Barong Tongkok, Damai, Muara Lawa, Muara Pahu, Jempang, Bongan, Penyinggahan, Bentian Besar,"},{"type":"note","text":"Linggang Bigung, Nyuatan, Siluq Ngurai, Mook Manaar Bulam, Tering, Sekolaq Darat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":78,"raw_title":"959.83821 Sejarah Kutai Barat"}]'::jsonb,
            78,
            'Begitu juga sejarah Iram, Melak, Barong Tongkok, Damai, Muara Lawa, Muara Pahu, Jempang, Bongan, Penyinggahan, Bentian Besar,
Linggang Bigung, Nyuatan, Siluq Ngurai, Mook Manaar Bulam, Tering, Sekolaq Darat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83822',
            'Sejarah Mahakam Ulu',
            NULL,
            '959.83822 Sejarah Mahakam Ulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8382' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Long Bagun, Long Hubung, Laham, Long Apari, Long Pahangai."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":79,"raw_title":"959.83822 Sejarah Mahakam Ulu"}]'::jsonb,
            79,
            'Begitu juga sejarah Long Bagun, Long Hubung, Laham, Long Apari, Long Pahangai.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83831',
            'Sejarah Samarinda',
            NULL,
            '959.83831 Sejarah Samarinda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Palaran, Samarinda Seberang, Samarinda Ulu, Samarinda Ilir, Samarinda Utara, Sungai Kunjang, Sambutan,"},{"type":"note","text":"Sungai Pinang, Samarinda Kota, Loa Janan Ilir."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":79,"raw_title":"959.83831 Sejarah Samarinda"}]'::jsonb,
            79,
            'Begitu juga sejarah Palaran, Samarinda Seberang, Samarinda Ulu, Samarinda Ilir, Samarinda Utara, Sungai Kunjang, Sambutan,
Sungai Pinang, Samarinda Kota, Loa Janan Ilir.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83832',
            'Sejarah Kutai Kartanegara',
            NULL,
            '959.83832 Sejarah Kutai Kartanegara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Muara Muntai, Loa Kulu, Loa Janan, Anggana, Muara Badak, Tenggarong, Sebulu, Kota Bangun, Kenohan,"},{"type":"note","text":"Kembang Janggut, Muara Kaman, Tabang, Samboja, Muara Jawa, Sanga Sanga, Tenggarong Seberang, Marang Kayu, Muara Wis."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":79,"raw_title":"959.83832 Sejarah Kutai Kartanegara"}]'::jsonb,
            79,
            'Begitu juga sejarah Muara Muntai, Loa Kulu, Loa Janan, Anggana, Muara Badak, Tenggarong, Sebulu, Kota Bangun, Kenohan,
Kembang Janggut, Muara Kaman, Tabang, Samboja, Muara Jawa, Sanga Sanga, Tenggarong Seberang, Marang Kayu, Muara Wis.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83833',
            'Sejarah Bontang',
            NULL,
            '959.83833 Sejarah Bontang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8383' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bontang Utara, Bontang Selatan, Bontang Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":79,"raw_title":"959.83833 Sejarah Bontang"}]'::jsonb,
            79,
            'Begitu juga sejarah Bontang Utara, Bontang Selatan, Bontang Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83841',
            'Sejarah Kutai Timur',
            NULL,
            '959.83841 Sejarah Kutai Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8384' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Muara Ancalong, Muara Wahau, Muara Bengkal, Sangatta Utara, Sangkulirang, Busang, Telen, Kombeng,"},{"type":"note","text":"Bengalon, Kaliorang, Sandaran, Sangatta Selatan, Teluk Pandan, Rantau Pulung, Kaubun, Karangan, Batu Ampar, Long Mesangat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":79,"raw_title":"959.83841 Sejarah Kutai Timur"}]'::jsonb,
            79,
            'Begitu juga sejarah Muara Ancalong, Muara Wahau, Muara Bengkal, Sangatta Utara, Sangkulirang, Busang, Telen, Kombeng,
Bengalon, Kaliorang, Sandaran, Sangatta Selatan, Teluk Pandan, Rantau Pulung, Kaubun, Karangan, Batu Ampar, Long Mesangat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83842',
            'Sejarah Berau',
            NULL,
            '959.83842 Sejarah Berau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8384' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kelay, Talisayan, Sambaliung, Segah, Tanjung Redeb, Gunung Tabur, Pulau Derawan, Biduk-Biduk, Teluk Bayur,"},{"type":"note","text":"Tabalar, Maratua, Batu Putih, Biatam."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Kalimantan Utara"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":80,"raw_title":"959.83842 Sejarah Berau"}]'::jsonb,
            80,
            'Begitu juga sejarah Kelay, Talisayan, Sambaliung, Segah, Tanjung Redeb, Gunung Tabur, Pulau Derawan, Biduk-Biduk, Teluk Bayur,
Tabalar, Maratua, Batu Putih, Biatam.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Kalimantan Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83911'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83911',
            'Sejarah Tarakan',
            NULL,
            '959.83911 Sejarah Tarakan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tarakan Barat, Tarakan Timur, Tarakan Utara, Tarakan Tengah."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":80,"raw_title":"959.83911 Sejarah Tarakan"}]'::jsonb,
            80,
            'Begitu juga sejarah Tarakan Barat, Tarakan Timur, Tarakan Utara, Tarakan Tengah.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83912'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83912',
            'Sejarah Bulungan',
            NULL,
            '959.83912 Sejarah Bulungan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Peso, Peso Hilir, Pulau Bunyu, Sekatak, Tanjung Palas, Tanjung Palas Barat, Tanjung Palas Tengah, Tanjung Palas"},{"type":"note","text":"Timur, Tanjung Palas Utara, Tanjung Selor."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":80,"raw_title":"959.83912 Sejarah Bulungan"}]'::jsonb,
            80,
            'Begitu juga sejarah Peso, Peso Hilir, Pulau Bunyu, Sekatak, Tanjung Palas, Tanjung Palas Barat, Tanjung Palas Tengah, Tanjung Palas
Timur, Tanjung Palas Utara, Tanjung Selor.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83913'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83913',
            'Sejarah Tana Tidung',
            NULL,
            '959.83913 Sejarah Tana Tidung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tana Lia (Tanah Lia), Sesayap Hilir, Sesayap."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":81,"raw_title":"959.83913 Sejarah Tana Tidung"}]'::jsonb,
            81,
            'Begitu juga sejarah Tana Lia (Tanah Lia), Sesayap Hilir, Sesayap.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83921'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83921',
            'Sejarah Nunukan',
            NULL,
            '959.83921 Sejarah Nunukan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8392' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sembakung, Sebuku, Sebatik Barat, Sebatik, Nunukan, Lumbis, Krayan Selatan, Krayan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":81,"raw_title":"959.83921 Sejarah Nunukan"}]'::jsonb,
            81,
            'Begitu juga sejarah Sembakung, Sebuku, Sebatik Barat, Sebatik, Nunukan, Lumbis, Krayan Selatan, Krayan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.83932'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.83932',
            'Sejarah Malinau',
            NULL,
            '959.83932 Sejarah Malinau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sungai Boh, Pujungan, Mentarang Hulu, Mentarang, Malinau Utara, Malinau Selatan, Malinau Kota, Malinau Barat,"},{"type":"note","text":"Kayan Selatan, Kayan Hulu, Kayan Hilir, Bahau Hulu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Sulawesi"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":81,"raw_title":"959.83932 Sejarah Malinau"}]'::jsonb,
            81,
            'Begitu juga sejarah Sungai Boh, Pujungan, Mentarang Hulu, Mentarang, Malinau Utara, Malinau Selatan, Malinau Kota, Malinau Barat,
Kayan Selatan, Kayan Hulu, Kayan Hilir, Bahau Hulu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Sulawesi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84211',
            'Sejarah Kepulauan Sangihe',
            NULL,
            '959.84211 Sejarah Kepulauan Sangihe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8421' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tabukan Utara, Nusa Tabukan, Manganitu Selatan, Tatoareng, Tamako, Manganitu, Tabukan Tengah, Tabukan"},{"type":"note","text":"Selatan, Kendahe, Tahuna, Tabukan Selatan Tengah, Tabukan Selatan Tenggara, Tahuna Barat, Tahuna Timur. Kepulauan Marore."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":82,"raw_title":"959.84211 Sejarah Kepulauan Sangihe"}]'::jsonb,
            82,
            'Begitu juga sejarah Tabukan Utara, Nusa Tabukan, Manganitu Selatan, Tatoareng, Tamako, Manganitu, Tabukan Tengah, Tabukan
Selatan, Kendahe, Tahuna, Tabukan Selatan Tengah, Tabukan Selatan Tenggara, Tahuna Barat, Tahuna Timur. Kepulauan Marore.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84212',
            'Sejarah Kepulauan Talaud',
            NULL,
            '959.84212 Sejarah Kepulauan Talaud',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8421' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lirung, Beo, Rainis, Essang, Nanusa, Kabaruan, Melonguane, Gemeh, Damau, Tampan Amma, Salibabu,"},{"type":"note","text":"Kalongan, Miangas, Beo Utara, Pulutan, Melonguane Timur, Moronge, Beo Selatan, Essang Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":82,"raw_title":"959.84212 Sejarah Kepulauan Talaud"}]'::jsonb,
            82,
            'Begitu juga sejarah Lirung, Beo, Rainis, Essang, Nanusa, Kabaruan, Melonguane, Gemeh, Damau, Tampan Amma, Salibabu,
Kalongan, Miangas, Beo Utara, Pulutan, Melonguane Timur, Moronge, Beo Selatan, Essang Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84231',
            'Sejarah Minahasa Utara',
            NULL,
            '959.84231 Sejarah Minahasa Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8423' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kema, Kauditan, Airmadidi, Wori, Dimembe, Likupang Barat, Likupang Timur, Kalawat, Talawaan, Likupang Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":82,"raw_title":"959.84231 Sejarah Minahasa Utara"}]'::jsonb,
            82,
            'Begitu juga sejarah Kema, Kauditan, Airmadidi, Wori, Dimembe, Likupang Barat, Likupang Timur, Kalawat, Talawaan, Likupang Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84232',
            'Sejarah Bitung',
            NULL,
            '959.84232 Sejarah Bitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8423' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lembeh Selatan, Madidir, Ranowulu, Aertembaga, Matuari, Girian, Maesa, Lembeh Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":82,"raw_title":"959.84232 Sejarah Bitung"}]'::jsonb,
            82,
            'Begitu juga sejarah Lembeh Selatan, Madidir, Ranowulu, Aertembaga, Matuari, Girian, Maesa, Lembeh Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84241',
            'Sejarah Manado',
            NULL,
            '959.84241 Sejarah Manado',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8424' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bunaken, Tuminiting, Singkil, Wenang, Tikala, Sario, Wanea, Mapanget, Malalayang, Bunaken Kepulauan, Paal"},{"type":"note","text":"Dua."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":83,"raw_title":"959.84241 Sejarah Manado"}]'::jsonb,
            83,
            'Begitu juga sejarah Bunaken, Tuminiting, Singkil, Wenang, Tikala, Sario, Wanea, Mapanget, Malalayang, Bunaken Kepulauan, Paal
Dua.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84242',
            'Sejarah Tomohon',
            NULL,
            '959.84242 Sejarah Tomohon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8424' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tomohon Selatan, Tomohon Tengah, Tomohon Utara, Tomohon Barat, Tomohon Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":83,"raw_title":"959.84242 Sejarah Tomohon"}]'::jsonb,
            83,
            'Begitu juga sejarah Tomohon Selatan, Tomohon Tengah, Tomohon Utara, Tomohon Barat, Tomohon Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84251'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84251',
            'Sejarah Minahasa',
            NULL,
            '959.84251 Sejarah Minahasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tondano Barat, Tondano Timur, Eris, Kombi, Lembean Timur, Kakas, Tompaso, Remboken, Langowan Timur,"},{"type":"note","text":"Langowan Barat, Sonder, Kawangkoan, Pineleng, Tombulu, Tombariri, Tondano Utara, Langowan Selatan, Tondano Selatan, Langowan"},{"type":"note","text":"Utara, Kakas Barat, Kawangkoan Utara, Kawangkoan Barat, Mandolang, Tombariri Timur, Tompaso Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":83,"raw_title":"959.84251 Sejarah Minahasa"}]'::jsonb,
            83,
            'Begitu juga sejarah Tondano Barat, Tondano Timur, Eris, Kombi, Lembean Timur, Kakas, Tompaso, Remboken, Langowan Timur,
Langowan Barat, Sonder, Kawangkoan, Pineleng, Tombulu, Tombariri, Tondano Utara, Langowan Selatan, Tondano Selatan, Langowan
Utara, Kakas Barat, Kawangkoan Utara, Kawangkoan Barat, Mandolang, Tombariri Timur, Tompaso Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84252',
            'Sejarah Minahasa Selatan',
            NULL,
            '959.84252 Sejarah Minahasa Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Modoinding, Tompaso Baru, Ranoyapo, Motoling, Sinonsayang, Tenga, Amurang, Tumpaan, Kumelembuai,"},{"type":"note","text":"Maesaan, Amurang Barat, Amurang Timur, Tatapaan, Motoling Barat, Motoling Timur, Suluun Tareran."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":83,"raw_title":"959.84252 Sejarah Minahasa Selatan"}]'::jsonb,
            83,
            'Begitu juga sejarah Modoinding, Tompaso Baru, Ranoyapo, Motoling, Sinonsayang, Tenga, Amurang, Tumpaan, Kumelembuai,
Maesaan, Amurang Barat, Amurang Timur, Tatapaan, Motoling Barat, Motoling Timur, Suluun Tareran.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84253'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84253',
            'Sejarah Minahasa Tenggara',
            NULL,
            '959.84253 Sejarah Minahasa Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8425' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Ratahan, Pusomaen, Belang, Ratatotok, Tombatu, Touluaan, Touluaan Selatan, Silian Raya, Tombatu Timur,"},{"type":"note","text":"Tombatu Utara, Pasan, Ratahan Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":84,"raw_title":"959.84253 Sejarah Minahasa Tenggara"}]'::jsonb,
            84,
            'Begitu juga sejarah Ratahan, Pusomaen, Belang, Ratatotok, Tombatu, Touluaan, Touluaan Selatan, Silian Raya, Tombatu Timur,
Tombatu Utara, Pasan, Ratahan Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84261'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84261',
            'Sejarah Bolaang Mongondow',
            NULL,
            '959.84261 Sejarah Bolaang Mongondow',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8426' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sang Tombolang, Dumoga Barat, Dumoga Timur, Dumoga Utara, Lolak, Bolaang, Lolayan, Passi Barat, Poigar,"},{"type":"note","text":"Passi Timur, Bolaang Timur, Bilalang, Dumoga, Dumoga Tenggara, Dumoga Tengah."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":84,"raw_title":"959.84261 Sejarah Bolaang Mongondow"}]'::jsonb,
            84,
            'Begitu juga sejarah Sang Tombolang, Dumoga Barat, Dumoga Timur, Dumoga Utara, Lolak, Bolaang, Lolayan, Passi Barat, Poigar,
Passi Timur, Bolaang Timur, Bilalang, Dumoga, Dumoga Tenggara, Dumoga Tengah.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84262',
            'Sejarah Bolaang Mongondow Utara',
            NULL,
            '959.84262 Sejarah Bolaang Mongondow Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8426' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sangkub, Bintauna, Bolangitang Timur, Bolangitang Barat, Kaidipang, Pinogaluman."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":84,"raw_title":"959.84262 Sejarah Bolaang Mongondow Utara"}]'::jsonb,
            84,
            'Begitu juga sejarah Sangkub, Bintauna, Bolangitang Timur, Bolangitang Barat, Kaidipang, Pinogaluman.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84263'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84263',
            'Sejarah Bolaang Mongondow Timur',
            NULL,
            '959.84263 Sejarah Bolaang Mongondow Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8426' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tutuyan, Kotabunan, Nuangan, Modayag, Modayag Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":84,"raw_title":"959.84263 Sejarah Bolaang Mongondow Timur"}]'::jsonb,
            84,
            'Begitu juga sejarah Tutuyan, Kotabunan, Nuangan, Modayag, Modayag Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84264'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84264',
            'Sejarah Bolaang Mongondow Selatan',
            NULL,
            '959.84264 Sejarah Bolaang Mongondow Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8426' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bolaang Uki, Posigadan, Pinolosian, Pinolosian Tengah, Pinolosian Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":84,"raw_title":"959.84264 Sejarah Bolaang Mongondow Selatan"}]'::jsonb,
            84,
            'Begitu juga sejarah Bolaang Uki, Posigadan, Pinolosian, Pinolosian Tengah, Pinolosian Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84311',
            'Sejarah Bone Bolango',
            NULL,
            '959.84311 Sejarah Bone Bolango',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8431' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tapa, Kabila, Suwawa, Bonepantai, Bulango Utara, Tilongkabila, Botupingge, Kabila Bone, Bone, Bone Raya,"},{"type":"note","text":"Suwawa Timur, Suwawa Selatan, Suwawa Tengah, Bulango Ulu, Bulango Selatan, Bulango Timur, Bulawa, Pinogu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":85,"raw_title":"959.84311 Sejarah Bone Bolango"}]'::jsonb,
            85,
            'Begitu juga sejarah Tapa, Kabila, Suwawa, Bonepantai, Bulango Utara, Tilongkabila, Botupingge, Kabila Bone, Bone, Bone Raya,
Suwawa Timur, Suwawa Selatan, Suwawa Tengah, Bulango Ulu, Bulango Selatan, Bulango Timur, Bulawa, Pinogu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84312',
            'Sejarah Kota Gorontalo',
            NULL,
            '959.84312 Sejarah Kota Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8431' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Barat, Kota Selatan, Kota Utara, Dungingi, Kota Timur, Kota Tengah, Sipatana, Dumbo Raya, Hulonthalangi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":85,"raw_title":"959.84312 Sejarah Kota Gorontalo"}]'::jsonb,
            85,
            'Begitu juga sejarah Kota Barat, Kota Selatan, Kota Utara, Dungingi, Kota Timur, Kota Tengah, Sipatana, Dumbo Raya, Hulonthalangi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84321',
            'Sejarah Kabupaten Gorontalo',
            NULL,
            '959.84321 Sejarah Kabupaten Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8432' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Limboto, Telaga, Batudaa, Tibawa, Batudaa Pantai, Boliyohuto, Telaga Biru, Bongomeme, Tolangohula, Mootilango,"},{"type":"note","text":"Pulubala, Limboto Barat, Tilango, Tabongo, Biluhu, Asparaga, Talaga Jaya, Bilato, Dungaliyo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":85,"raw_title":"959.84321 Sejarah Kabupaten Gorontalo"}]'::jsonb,
            85,
            'Begitu juga sejarah Limboto, Telaga, Batudaa, Tibawa, Batudaa Pantai, Boliyohuto, Telaga Biru, Bongomeme, Tolangohula, Mootilango,
Pulubala, Limboto Barat, Tilango, Tabongo, Biluhu, Asparaga, Talaga Jaya, Bilato, Dungaliyo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84322',
            'Sejarah Gorontalo Utara',
            NULL,
            '959.84322 Sejarah Gorontalo Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8432' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Atinggola, Kwandang, Anggrek, Sumalata, Tolinggula, Gentuma Raya, Tomolito, Ponelo Kepulauan, Monano, Biau,"},{"type":"note","text":"Sumalata Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":86,"raw_title":"959.84322 Sejarah Gorontalo Utara"}]'::jsonb,
            86,
            'Begitu juga sejarah Atinggola, Kwandang, Anggrek, Sumalata, Tolinggula, Gentuma Raya, Tomolito, Ponelo Kepulauan, Monano, Biau,
Sumalata Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84331',
            'Sejarah Boalemo',
            NULL,
            '959.84331 Sejarah Boalemo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Paguyaman, Wonosari, Dulupi, Tilamuta, Mananggu, Botumoita, Paguyaman Pantai."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":86,"raw_title":"959.84331 Sejarah Boalemo"}]'::jsonb,
            86,
            'Begitu juga sejarah Paguyaman, Wonosari, Dulupi, Tilamuta, Mananggu, Botumoita, Paguyaman Pantai.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84332',
            'Sejarah Pohuwato',
            NULL,
            '959.84332 Sejarah Pohuwato',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8433' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Popayato, Lemito, Randangan, Marisa, Paguat, Patilanggio, Taluditi, Dengilo, Buntulia, Duhiadaa, Wanggarasi,"},{"type":"note","text":"Popayato Timur, Popayato Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Sulawesi Tengah"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":86,"raw_title":"959.84332 Sejarah Pohuwato"}]'::jsonb,
            86,
            'Begitu juga sejarah Popayato, Lemito, Randangan, Marisa, Paguat, Patilanggio, Taluditi, Dengilo, Buntulia, Duhiadaa, Wanggarasi,
Popayato Timur, Popayato Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Sulawesi Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84411',
            'Sejarah Buol',
            NULL,
            '959.84411 Sejarah Buol',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8441' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Momunu, Lakea, Bokat, Bunobogu, Paleleh, Biau, Tiloan, Bukal, Gadung, Karamat, Paleleh Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":87,"raw_title":"959.84411 Sejarah Buol"}]'::jsonb,
            87,
            'Begitu juga sejarah Momunu, Lakea, Bokat, Bunobogu, Paleleh, Biau, Tiloan, Bukal, Gadung, Karamat, Paleleh Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84412',
            'Sejarah Toli Toli',
            NULL,
            '959.84412 Sejarah Toli Toli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8441' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Dampal Selatan, Dampal Utara, Dondo, Basidondo, Ogodeide, Lampasio, Baolan, Galang, Toli Toli Utara, Dako"},{"type":"note","text":"Pemean."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":87,"raw_title":"959.84412 Sejarah Toli Toli"}]'::jsonb,
            87,
            'Begitu juga sejarah Dampal Selatan, Dampal Utara, Dondo, Basidondo, Ogodeide, Lampasio, Baolan, Galang, Toli Toli Utara, Dako
Pemean.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84421',
            'Sejarah Parigi Moutong',
            NULL,
            '959.84421 Sejarah Parigi Moutong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8442' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Parigi, Ampibabo, Tinombo, Moutong, Tomini, Sausu, Bolano Lambunu, Kasimbar, Torue, Tinombo Selatan, Parigi"},{"type":"note","text":"Selatan, Mepanga, Toribulu, Taopa, Balinggi, Parigi Barat, Siniu, Palasa, Parigi Utara, Parigi Tengah, Bolano, Ongka Malino."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":87,"raw_title":"959.84421 Sejarah Parigi Moutong"}]'::jsonb,
            87,
            'Begitu juga sejarah Parigi, Ampibabo, Tinombo, Moutong, Tomini, Sausu, Bolano Lambunu, Kasimbar, Torue, Tinombo Selatan, Parigi
Selatan, Mepanga, Toribulu, Taopa, Balinggi, Parigi Barat, Siniu, Palasa, Parigi Utara, Parigi Tengah, Bolano, Ongka Malino.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84422',
            'Sejarah Donggala',
            NULL,
            '959.84422 Sejarah Donggala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8442' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Rio Pakava, Dompelas Sojol, Banawa, Labuan, Sindue, Sirenja, Balaesang, Sojol, Banawa Selatan, Tanantovea,"},{"type":"note","text":"Panembani, Sindue Tombusabora, Sindue Tobata, Banawa Tengah, Balaesang Tanjung, Sojol Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":87,"raw_title":"959.84422 Sejarah Donggala"}]'::jsonb,
            87,
            'Begitu juga sejarah Rio Pakava, Dompelas Sojol, Banawa, Labuan, Sindue, Sirenja, Balaesang, Sojol, Banawa Selatan, Tanantovea,
Panembani, Sindue Tombusabora, Sindue Tobata, Banawa Tengah, Balaesang Tanjung, Sojol Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84431',
            'Sejarah Palu',
            NULL,
            '959.84431 Sejarah Palu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8443' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Palu Timur, Palu Barat, Palu Selatan, Palu Utara, Ulujadi, Tatanga, Tawaeli, Mantikulore."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":87,"raw_title":"959.84431 Sejarah Palu"}]'::jsonb,
            87,
            'Begitu juga sejarah Palu Timur, Palu Barat, Palu Selatan, Palu Utara, Ulujadi, Tatanga, Tawaeli, Mantikulore.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84432',
            'Sejarah Sigi',
            NULL,
            '959.84432 Sejarah Sigi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8443' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sigi Biromaru, Palolo, Nokilalaki, Lindu, Kulawi, Kulawi Selatan, Pipikoro, Gumbasa, Dolo Selatan, Tanambulava,"},{"type":"note","text":"Dolo Barat, Dolo, Kinovaro, Marawola, Marawola Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":88,"raw_title":"959.84432 Sejarah Sigi"}]'::jsonb,
            88,
            'Begitu juga sejarah Sigi Biromaru, Palolo, Nokilalaki, Lindu, Kulawi, Kulawi Selatan, Pipikoro, Gumbasa, Dolo Selatan, Tanambulava,
Dolo Barat, Dolo, Kinovaro, Marawola, Marawola Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84441',
            'Sejarah Poso',
            NULL,
            '959.84441 Sejarah Poso',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8444' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Poso Kota, Poso Pesisir, Lage, Pamona Puselemba, Pamona Timur, Pamona Selatan, Lore Utara, Lore Tengah,"},{"type":"note","text":"Lore Selatan, Poso Pesisir Utara, Poso Pesisir Selatan, Pamona Barat, Poso Kota Selatan, Poso Kota Utara, Lore Barat, Lore Timur,"},{"type":"note","text":"Lore Piore, Pamona Tenggara, Pamona Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":88,"raw_title":"959.84441 Sejarah Poso"}]'::jsonb,
            88,
            'Begitu juga sejarah Poso Kota, Poso Pesisir, Lage, Pamona Puselemba, Pamona Timur, Pamona Selatan, Lore Utara, Lore Tengah,
Lore Selatan, Poso Pesisir Utara, Poso Pesisir Selatan, Pamona Barat, Poso Kota Selatan, Poso Kota Utara, Lore Barat, Lore Timur,
Lore Piore, Pamona Tenggara, Pamona Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84442',
            'Sejarah Morowali',
            NULL,
            '959.84442 Sejarah Morowali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8444' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bungku Tengah, Bungku Selatan, Menui Kepulauan, Bungku Barat, Bumi Raya, Bahodopi, Wita Ponda, Bungku"},{"type":"note","text":"Pesisir, Bungku Timur, Petasia Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":88,"raw_title":"959.84442 Sejarah Morowali"}]'::jsonb,
            88,
            'Begitu juga sejarah Bungku Tengah, Bungku Selatan, Menui Kepulauan, Bungku Barat, Bumi Raya, Bahodopi, Wita Ponda, Bungku
Pesisir, Bungku Timur, Petasia Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84443',
            'Sejarah Morowali Utara',
            NULL,
            '959.84443 Sejarah Morowali Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8444' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Petasia, Petasia Timur, Lembo Raya, Lembo, Mori Atas, Mori Utara, Soyo Jaya, Bungku Utara, Mamosalato."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":88,"raw_title":"959.84443 Sejarah Morowali Utara"}]'::jsonb,
            88,
            'Begitu juga sejarah Petasia, Petasia Timur, Lembo Raya, Lembo, Mori Atas, Mori Utara, Soyo Jaya, Bungku Utara, Mamosalato.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84451'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84451',
            'Sejarah Banggai',
            NULL,
            '959.84451 Sejarah Banggai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Batui, Bunta, Kintom, Luwuk, Lamala, Balantak, Pagimana, Bualemo, Toili, Masama, Luwuk Timur, Toili Barat,"},{"type":"note","text":"Nuhon, Moilong, Batui Selatan, Lobu, Simpang Raya, Balantak Selatan, Balantak Utara, Luwuk Selatan, Luwuk Utara, Mantoh, Nambo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":89,"raw_title":"959.84451 Sejarah Banggai"}]'::jsonb,
            89,
            'Begitu juga sejarah Batui, Bunta, Kintom, Luwuk, Lamala, Balantak, Pagimana, Bualemo, Toili, Masama, Luwuk Timur, Toili Barat,
Nuhon, Moilong, Batui Selatan, Lobu, Simpang Raya, Balantak Selatan, Balantak Utara, Luwuk Selatan, Luwuk Utara, Mantoh, Nambo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84452',
            'Sejarah Banggai Kepulauan',
            NULL,
            '959.84452 Sejarah Banggai Kepulauan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Totikum, Tinangkung, Liang, Bulagi, Buko, Bulagi Selatan, Tinangkung Selatan, Totikum Selatan, Peling Tengah,"},{"type":"note","text":"Bulagi Utara, Buko Selatan, Tinangkung Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":89,"raw_title":"959.84452 Sejarah Banggai Kepulauan"}]'::jsonb,
            89,
            'Begitu juga sejarah Totikum, Tinangkung, Liang, Bulagi, Buko, Bulagi Selatan, Tinangkung Selatan, Totikum Selatan, Peling Tengah,
Bulagi Utara, Buko Selatan, Tinangkung Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84453'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84453',
            'Sejarah Banggai Laut',
            NULL,
            '959.84453 Sejarah Banggai Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Banggai, Banggai Utara, Bokan Kepulauan, Bangkurung, labobo, Banggai Selatan, Banggai Tengah."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":89,"raw_title":"959.84453 Sejarah Banggai Laut"}]'::jsonb,
            89,
            'Begitu juga sejarah Banggai, Banggai Utara, Bokan Kepulauan, Bangkurung, labobo, Banggai Selatan, Banggai Tengah.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84454'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84454',
            'Sejarah Tojo Una-Una',
            NULL,
            '959.84454 Sejarah Tojo Una-Una',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8445' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Una Una, Togean, Walea Kepulauan, Ampana Tete, Ampana Kota, Ulubongka, Tojo Barat, Tojo, Walea Besar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Sulawesi Barat"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":89,"raw_title":"959.84454 Sejarah Tojo Una-Una"}]'::jsonb,
            89,
            'Begitu juga sejarah Una Una, Togean, Walea Kepulauan, Ampana Tete, Ampana Kota, Ulubongka, Tojo Barat, Tojo, Walea Besar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Sulawesi Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84611'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84611',
            'Sejarah Mamuju Utara',
            NULL,
            '959.84611 Sejarah Mamuju Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8461' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bambalamotu, Pasangkayu, Baras, Sarudu, Dapurang, Duripoku, Bulu Taba, Tikke Raya, Pedongga, Bambaira,"},{"type":"note","text":"Sarjo, Lariang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":90,"raw_title":"959.84611 Sejarah Mamuju Utara"}]'::jsonb,
            90,
            'Begitu juga sejarah Bambalamotu, Pasangkayu, Baras, Sarudu, Dapurang, Duripoku, Bulu Taba, Tikke Raya, Pedongga, Bambaira,
Sarjo, Lariang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84612'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84612',
            'Sejarah Mamuju',
            NULL,
            '959.84612 Sejarah Mamuju',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8461' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mamuju, Tapalang, Kalukku, Kalumpang, Papalang, Sampaga, Tommo, Simboro dan Kepulauan, Tapalang Barat,"},{"type":"note","text":"Bonehau, Kepulauan Bala Balakang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":90,"raw_title":"959.84612 Sejarah Mamuju"}]'::jsonb,
            90,
            'Begitu juga sejarah Mamuju, Tapalang, Kalukku, Kalumpang, Papalang, Sampaga, Tommo, Simboro dan Kepulauan, Tapalang Barat,
Bonehau, Kepulauan Bala Balakang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84621',
            'Sejarah Mamasa',
            NULL,
            '959.84621 Sejarah Mamasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8462' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mambi, Aralle, Mamasa, Pana, Tabulahan, Sumarorong, Messawa, Sesenapadang, Tanduk Kalua, Tabang,"},{"type":"note","text":"Bambang, Balla, Nosu, Tawalian, Rantebulahan Timur, Buntumalangka, Mehalaan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":90,"raw_title":"959.84621 Sejarah Mamasa"}]'::jsonb,
            90,
            'Begitu juga sejarah Mambi, Aralle, Mamasa, Pana, Tabulahan, Sumarorong, Messawa, Sesenapadang, Tanduk Kalua, Tabang,
Bambang, Balla, Nosu, Tawalian, Rantebulahan Timur, Buntumalangka, Mehalaan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84622',
            'Sejarah Mamuju Tengah',
            NULL,
            '959.84622 Sejarah Mamuju Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8462' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tobadak, Pangale, Budong Budong, Topoyo, Karossa."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":90,"raw_title":"959.84622 Sejarah Mamuju Tengah"}]'::jsonb,
            90,
            'Begitu juga sejarah Tobadak, Pangale, Budong Budong, Topoyo, Karossa.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84631'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84631',
            'Sejarah Majene',
            NULL,
            '959.84631 Sejarah Majene',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8463' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Banggae, Pamboang, Sendana, Malunda, Ulumunda, Tammerodo Sendana, Tubo Sendana, Banggae Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":90,"raw_title":"959.84631 Sejarah Majene"}]'::jsonb,
            90,
            'Begitu juga sejarah Banggae, Pamboang, Sendana, Malunda, Ulumunda, Tammerodo Sendana, Tubo Sendana, Banggae Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84632',
            'Sejarah Polewali Mandar',
            NULL,
            '959.84632 Sejarah Polewali Mandar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8463' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tinambung, Campalagian, Wonomulyo, Polewali, Tutar, Binuang, Tapango, Mapilli, Matangnga, Luyo, Limboro,"},{"type":"note","text":"Balanipa, Anreapi, Matakali, Allu, Bulo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Sulawesi Selatan"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":91,"raw_title":"959.84632 Sejarah Polewali Mandar"}]'::jsonb,
            91,
            'Begitu juga sejarah Tinambung, Campalagian, Wonomulyo, Polewali, Tutar, Binuang, Tapango, Mapilli, Matangnga, Luyo, Limboro,
Balanipa, Anreapi, Matakali, Allu, Bulo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Sulawesi Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84711'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84711',
            'Sejarah Luwu Utara',
            NULL,
            '959.84711 Sejarah Luwu Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8471' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Malangke, Bone Bone, Masamba, Sabbang, Limbong, Sukamaju, Seko, Malangke Barat, Rampi, Mappedeceng,"},{"type":"note","text":"Baebunta, Tana Lili."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":91,"raw_title":"959.84711 Sejarah Luwu Utara"}]'::jsonb,
            91,
            'Begitu juga sejarah Malangke, Bone Bone, Masamba, Sabbang, Limbong, Sukamaju, Seko, Malangke Barat, Rampi, Mappedeceng,
Baebunta, Tana Lili.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84712'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84712',
            'Sejarah Luwu Timur',
            NULL,
            '959.84712 Sejarah Luwu Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8471' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mangkutana, Nuha, Towuti, Malili, Angkona, Wotu, Burau, Tomoni, Tomoni Timur, Kalaena, Wasuponda."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":91,"raw_title":"959.84712 Sejarah Luwu Timur"}]'::jsonb,
            91,
            'Begitu juga sejarah Mangkutana, Nuha, Towuti, Malili, Angkona, Wotu, Burau, Tomoni, Tomoni Timur, Kalaena, Wasuponda.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84721'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84721',
            'Sejarah Luwu',
            NULL,
            '959.84721 Sejarah Luwu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8472' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Basse Sangtempe, Larompong, Suli, Bajo, Bua Ponrang, Walenrang, Belopa, Bua, Lamasi, Larompong Selatan,"},{"type":"note","text":"Ponrang, Latimojong, Kamanre, Belopa Utara, Walenrang Barat, Walenrang Utara, Walenrang Timur, Lamasi Timur, Suli Barat, Bajo"},{"type":"note","text":"Barat, Ponrang Selatan, Basse Sangtempe Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":92,"raw_title":"959.84721 Sejarah Luwu"}]'::jsonb,
            92,
            'Begitu juga sejarah Basse Sangtempe, Larompong, Suli, Bajo, Bua Ponrang, Walenrang, Belopa, Bua, Lamasi, Larompong Selatan,
Ponrang, Latimojong, Kamanre, Belopa Utara, Walenrang Barat, Walenrang Utara, Walenrang Timur, Lamasi Timur, Suli Barat, Bajo
Barat, Ponrang Selatan, Basse Sangtempe Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84722'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84722',
            'Sejarah Palopo',
            NULL,
            '959.84722 Sejarah Palopo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8472' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Wara, Wara Utara, Wara Selatan, Telluwanua, Wara Timur, Wara Barat, Sendana, Mungkajang, Bara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":92,"raw_title":"959.84722 Sejarah Palopo"}]'::jsonb,
            92,
            'Begitu juga sejarah Wara, Wara Utara, Wara Selatan, Telluwanua, Wara Timur, Wara Barat, Sendana, Mungkajang, Bara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84731'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84731',
            'Sejarah Tana Toraja',
            NULL,
            '959.84731 Sejarah Tana Toraja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8473' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Saluputi, Bittuang, Bonggakaradeng, Makale, Simbuang, Rantetayo, Mengkendek, Sangalla, Gandangbatu Sillanan,"},{"type":"note","text":"Rembon, Makale Utara, Mappak, Makale Selatan, Masanda, Sanalla Selatan, Sangalla Utara, Malimbong Balepe, Rano, Kurra."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":92,"raw_title":"959.84731 Sejarah Tana Toraja"}]'::jsonb,
            92,
            'Begitu juga sejarah Saluputi, Bittuang, Bonggakaradeng, Makale, Simbuang, Rantetayo, Mengkendek, Sangalla, Gandangbatu Sillanan,
Rembon, Makale Utara, Mappak, Makale Selatan, Masanda, Sanalla Selatan, Sangalla Utara, Malimbong Balepe, Rano, Kurra.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84732'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84732',
            'Sejarah Toraja Utara',
            NULL,
            '959.84732 Sejarah Toraja Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8473' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Rantepao, Sasean, Nanggala, Rindingallo, Buntao, Sa''dan, Sanggalangi, Sopai, Tikala, Balusu, Tallunglipu, Dende''"},{"type":"note","text":"Piongan Napo, Buntu Pepasan, Baruppu, Kesu, Tondon, Bangkelekila, Rantebua, Sasean Suloara, Kapala Pitu, Awan Rante Karua."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":92,"raw_title":"959.84732 Sejarah Toraja Utara"}]'::jsonb,
            92,
            'Begitu juga sejarah Rantepao, Sasean, Nanggala, Rindingallo, Buntao, Sa''dan, Sanggalangi, Sopai, Tikala, Balusu, Tallunglipu, Dende''
Piongan Napo, Buntu Pepasan, Baruppu, Kesu, Tondon, Bangkelekila, Rantebua, Sasean Suloara, Kapala Pitu, Awan Rante Karua.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84741'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84741',
            'Sejarah Enrekang',
            NULL,
            '959.84741 Sejarah Enrekang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8474' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Maiwa, Enrekang, Baraka, Anggeraja, Alla, Bungin, Cendana, Curio, Malua, Buntu Batu, Masalle, Baroko."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":92,"raw_title":"959.84741 Sejarah Enrekang"}]'::jsonb,
            92,
            'Begitu juga sejarah Maiwa, Enrekang, Baraka, Anggeraja, Alla, Bungin, Cendana, Curio, Malua, Buntu Batu, Masalle, Baroko.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84742'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84742',
            'Sejarah Pinrang',
            NULL,
            '959.84742 Sejarah Pinrang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8474' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Matirro Sompe, Suppa, Mattiro Bulu, Watang Sawito, Patampanua, Duampanua, Lembang, Cempa, Tiroang,"},{"type":"note","text":"Lansirang, Paleteang, Batu Lappa."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":93,"raw_title":"959.84742 Sejarah Pinrang"}]'::jsonb,
            93,
            'Begitu juga sejarah Matirro Sompe, Suppa, Mattiro Bulu, Watang Sawito, Patampanua, Duampanua, Lembang, Cempa, Tiroang,
Lansirang, Paleteang, Batu Lappa.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84743'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84743',
            'Sejarah Sidenreng Rappang',
            NULL,
            '959.84743 Sejarah Sidenreng Rappang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8474' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Panca Lautan, Tellu Limpoe, Watang Pulu, Baranti, Panca Rijang, Kulo, Maritengngae, WT. Sidenreng, Dua Pitue,"},{"type":"note","text":"Pitu Riawa, Pitu Raise."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":93,"raw_title":"959.84743 Sejarah Sidenreng Rappang"}]'::jsonb,
            93,
            'Begitu juga sejarah Panca Lautan, Tellu Limpoe, Watang Pulu, Baranti, Panca Rijang, Kulo, Maritengngae, WT. Sidenreng, Dua Pitue,
Pitu Riawa, Pitu Raise.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84751'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84751',
            'Sejarah Barru',
            NULL,
            '959.84751 Sejarah Barru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tanete Riaja, Tanete Rilau, Barru, Soppeng Riaja, Mallusetasi, Pujananting, Balusu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":93,"raw_title":"959.84751 Sejarah Barru"}]'::jsonb,
            93,
            'Begitu juga sejarah Tanete Riaja, Tanete Rilau, Barru, Soppeng Riaja, Mallusetasi, Pujananting, Balusu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84752'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84752',
            'Sejarah Pare Pare',
            NULL,
            '959.84752 Sejarah Pare Pare',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bacukiki, Ujung, Soreang, Bacukiki Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":93,"raw_title":"959.84752 Sejarah Pare Pare"}]'::jsonb,
            93,
            'Begitu juga sejarah Bacukiki, Ujung, Soreang, Bacukiki Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84753'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84753',
            'Sejarah Soppeng',
            NULL,
            '959.84753 Sejarah Soppeng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Marioriwawo, Liliraja, Lilirilau, Lalabata, Marioriawa, Donri Donri, Ganra, Citta."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":93,"raw_title":"959.84753 Sejarah Soppeng"}]'::jsonb,
            93,
            'Begitu juga sejarah Marioriwawo, Liliraja, Lilirilau, Lalabata, Marioriawa, Donri Donri, Ganra, Citta.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84754'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84754',
            'Sejarah Pangkajene Kepulauan',
            NULL,
            '959.84754 Sejarah Pangkajene Kepulauan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8475' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Liukang Tangaya, Liukang Kalmas, Liukang Tupabbiring, Pangkajene, Balocci, Bungoro, Labakkang, Marang,"},{"type":"note","text":"Segeri, Minasa Tene, Mandalle, Tondong Tallasa, Liukang Tupabbiring Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":94,"raw_title":"959.84754 Sejarah Pangkajene Kepulauan"}]'::jsonb,
            94,
            'Begitu juga sejarah Liukang Tangaya, Liukang Kalmas, Liukang Tupabbiring, Pangkajene, Balocci, Bungoro, Labakkang, Marang,
Segeri, Minasa Tene, Mandalle, Tondong Tallasa, Liukang Tupabbiring Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84761'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84761',
            'Sejarah Wajo',
            NULL,
            '959.84761 Sejarah Wajo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8476' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sabangparu, Pammana, Takkalalla, Sajoanging, Majauleng, Tempe, Belawa, Tanasitolo, Maniangpajo, Pitumpanua,"},{"type":"note","text":"Bola, Penrang, Gilireng, Keera."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":94,"raw_title":"959.84761 Sejarah Wajo"}]'::jsonb,
            94,
            'Begitu juga sejarah Sabangparu, Pammana, Takkalalla, Sajoanging, Majauleng, Tempe, Belawa, Tanasitolo, Maniangpajo, Pitumpanua,
Bola, Penrang, Gilireng, Keera.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84762'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84762',
            'Sejarah Bone',
            NULL,
            '959.84762 Sejarah Bone',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8476' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bontocani, Kahu, Kajuara, Salomekko, Tonra, Libureng, Mare, Sibulue, Barebbo, Cina, Ponre, Lappariaja, Lamuru,"},{"type":"note","text":"Ulaweng, Palakka, Awangpone, Tellu Siattinge, Ajangale, Dua Boccoe, Cenrana, Tanete Riattang, Tanete Riattang Barat, Tanete"},{"type":"note","text":"Riattang Timur, Amali, Tellulimpoe, Bengo, Patimpeng."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":94,"raw_title":"959.84762 Sejarah Bone"}]'::jsonb,
            94,
            'Begitu juga sejarah Bontocani, Kahu, Kajuara, Salomekko, Tonra, Libureng, Mare, Sibulue, Barebbo, Cina, Ponre, Lappariaja, Lamuru,
Ulaweng, Palakka, Awangpone, Tellu Siattinge, Ajangale, Dua Boccoe, Cenrana, Tanete Riattang, Tanete Riattang Barat, Tanete
Riattang Timur, Amali, Tellulimpoe, Bengo, Patimpeng.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84771'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84771',
            'Sejarah Makassar',
            NULL,
            '959.84771 Sejarah Makassar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8477' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mariso, Mamajang, Makasar, Ujung Pandang, Wajo, Bontoala, Tallo, Ujun Tanah, Panakukkang, Tamalate,"},{"type":"note","text":"Biringkanaya, Manggala, Rappocini, Tamalanrea."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":94,"raw_title":"959.84771 Sejarah Makassar"}]'::jsonb,
            94,
            'Begitu juga sejarah Mariso, Mamajang, Makasar, Ujung Pandang, Wajo, Bontoala, Tallo, Ujun Tanah, Panakukkang, Tamalate,
Biringkanaya, Manggala, Rappocini, Tamalanrea.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84772'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84772',
            'Sejarah Maros',
            NULL,
            '959.84772 Sejarah Maros',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8477' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mandai, Camba, Bantimurung, Maros Baru, Bontoa, Mallawa, Tanralili, Marusu, Simbang, Cenrana, Tompobulu,"},{"type":"note","text":"Lau, Moncong Loe, Turikale."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":95,"raw_title":"959.84772 Sejarah Maros"}]'::jsonb,
            95,
            'Begitu juga sejarah Mandai, Camba, Bantimurung, Maros Baru, Bontoa, Mallawa, Tanralili, Marusu, Simbang, Cenrana, Tompobulu,
Lau, Moncong Loe, Turikale.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84773'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84773',
            'Sejarah Gowa',
            NULL,
            '959.84773 Sejarah Gowa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8477' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bontonompo, Bajeng, Tompobullu, Tinggimoncong, Parangloe, Bontomarannu, Palangga, Somba Upu, Bungaya,"},{"type":"note","text":"Tombolopao, Biringbulu, Barombong, Pattalasang, Manuju, Bontolempangang, Bontonompo Selatan, Parigi, Bajeng Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":95,"raw_title":"959.84773 Sejarah Gowa"}]'::jsonb,
            95,
            'Begitu juga sejarah Bontonompo, Bajeng, Tompobullu, Tinggimoncong, Parangloe, Bontomarannu, Palangga, Somba Upu, Bungaya,
Tombolopao, Biringbulu, Barombong, Pattalasang, Manuju, Bontolempangang, Bontonompo Selatan, Parigi, Bajeng Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84781'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84781',
            'Sejarah Takalar',
            NULL,
            '959.84781 Sejarah Takalar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8478' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mappakasunggu, Mangarabombang, Polombangkeng Selatan, Polombangkeng Utara, Galesong Selatan, Galesong"},{"type":"note","text":"Utara, Pattallassang, Sanrobone, Galesong."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":95,"raw_title":"959.84781 Sejarah Takalar"}]'::jsonb,
            95,
            'Begitu juga sejarah Mappakasunggu, Mangarabombang, Polombangkeng Selatan, Polombangkeng Utara, Galesong Selatan, Galesong
Utara, Pattallassang, Sanrobone, Galesong.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84782'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84782',
            'Sejarah Jeneponto',
            NULL,
            '959.84782 Sejarah Jeneponto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8478' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bangkala, Tamalatea, Binamu, Batang, Kelara, Bangkala Barat, Bontoramba, Turatea, Arungkeke, Rumbia,"},{"type":"note","text":"Tarowang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":95,"raw_title":"959.84782 Sejarah Jeneponto"}]'::jsonb,
            95,
            'Begitu juga sejarah Bangkala, Tamalatea, Binamu, Batang, Kelara, Bangkala Barat, Bontoramba, Turatea, Arungkeke, Rumbia,
Tarowang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84783'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84783',
            'Sejarah Bantaeng',
            NULL,
            '959.84783 Sejarah Bantaeng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8478' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bisappu, Bantaeng, Eremerasa, Tompo Bulu, Pajukukang, Uluere, Gantarang Keke, Sinoa."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":95,"raw_title":"959.84783 Sejarah Bantaeng"}]'::jsonb,
            95,
            'Begitu juga sejarah Bisappu, Bantaeng, Eremerasa, Tompo Bulu, Pajukukang, Uluere, Gantarang Keke, Sinoa.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84791'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84791',
            'Sejarah Sinjai',
            NULL,
            '959.84791 Sejarah Sinjai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8479' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sinjai Barat, Sinjai Selatan, Sinjai Timur, Sinjai Tengah, Sinjai Utara, Bulupoddo, Sinjai Borong, Tellu Limpoe, Pulau"},{"type":"note","text":"Sembilan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":96,"raw_title":"959.84791 Sejarah Sinjai"}]'::jsonb,
            96,
            'Begitu juga sejarah Sinjai Barat, Sinjai Selatan, Sinjai Timur, Sinjai Tengah, Sinjai Utara, Bulupoddo, Sinjai Borong, Tellu Limpoe, Pulau
Sembilan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84792'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84792',
            'Sejarah Bulukumba',
            NULL,
            '959.84792 Sejarah Bulukumba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8479' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Gantorang, Ujung Bulu, Bonto Bahari, Bonto Tiro, Herlang, Kajang, Bulukumpa, Kindang, Ujungloe, Rilauale."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":96,"raw_title":"959.84792 Sejarah Bulukumba"}]'::jsonb,
            96,
            'Begitu juga sejarah Gantorang, Ujung Bulu, Bonto Bahari, Bonto Tiro, Herlang, Kajang, Bulukumpa, Kindang, Ujungloe, Rilauale.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84793'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84793',
            'Sejarah Kepulauan Selayar',
            NULL,
            '959.84793 Sejarah Kepulauan Selayar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8479' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Benteng, Bontoharu, Bontomatene, Bontomanai, Bontosikuyu, Pasimasunggu, Pasimarannu, Taka Bonerate,"},{"type":"note","text":"Pasilambena, Pasimasunggu Timur, Buki."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Sulawesi Tenggara"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":96,"raw_title":"959.84793 Sejarah Kepulauan Selayar"}]'::jsonb,
            96,
            'Begitu juga sejarah Benteng, Bontoharu, Bontomatene, Bontomanai, Bontosikuyu, Pasimasunggu, Pasimarannu, Taka Bonerate,
Pasilambena, Pasimasunggu Timur, Buki.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Sulawesi Tenggara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84811',
            'Sejarah Kolaka Utara',
            NULL,
            '959.84811 Sejarah Kolaka Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8481' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lasusua, Pakue, Batu Putih, Rante Angin, Kodeoha, Ngapa, Wawo, Lambai, Watunohu, Pakue Tengah, Pakue"},{"type":"note","text":"Utara, Porehu, Tolala, Tiwu, Katoi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":97,"raw_title":"959.84811 Sejarah Kolaka Utara"}]'::jsonb,
            97,
            'Begitu juga sejarah Lasusua, Pakue, Batu Putih, Rante Angin, Kodeoha, Ngapa, Wawo, Lambai, Watunohu, Pakue Tengah, Pakue
Utara, Porehu, Tolala, Tiwu, Katoi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84812',
            'Sejarah Konawe Utara',
            NULL,
            '959.84812 Sejarah Konawe Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8481' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Asera, Wiwirano, Langgikima, Molawe, Lasolo, Lembo, Sawa, Oheo, Andowia, Motui."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":97,"raw_title":"959.84812 Sejarah Konawe Utara"}]'::jsonb,
            97,
            'Begitu juga sejarah Asera, Wiwirano, Langgikima, Molawe, Lasolo, Lembo, Sawa, Oheo, Andowia, Motui.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84821',
            'Sejarah Kolaka',
            NULL,
            '959.84821 Sejarah Kolaka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8482' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Wundulako, Kolaka, Pomalaa, Watubangga, Wolo, Baula, Latambaga, Tanggetada, Samaturu, Toari, Polinggona."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":97,"raw_title":"959.84821 Sejarah Kolaka"}]'::jsonb,
            97,
            'Begitu juga sejarah Wundulako, Kolaka, Pomalaa, Watubangga, Wolo, Baula, Latambaga, Tanggetada, Samaturu, Toari, Polinggona.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84822',
            'Sejarah Kolaka Timur',
            NULL,
            '959.84822 Sejarah Kolaka Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8482' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tirawuta, Loea, Ladongi, Poli Polia, Lambandia, Lalolae, Mowewe, Uluiwoi, Tinondo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":97,"raw_title":"959.84822 Sejarah Kolaka Timur"}]'::jsonb,
            97,
            'Begitu juga sejarah Tirawuta, Loea, Ladongi, Poli Polia, Lambandia, Lalolae, Mowewe, Uluiwoi, Tinondo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84823',
            'Sejarah Konawe',
            NULL,
            '959.84823 Sejarah Konawe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8482' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lambuya, Unaaha, Wawotobi, Pondidaha, Sampara, Abuki, Soropia, Tongauna, Latoma, Puriala, Uepai,"},{"type":"note","text":"Wonggeduku, Besulutu, Bondoala, Routa, Anggaberi, Meluhu, Amonggedo, Asinua, Konawe, Kapoiala, Lalonggasumeeto, Onembute."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":97,"raw_title":"959.84823 Sejarah Konawe"}]'::jsonb,
            97,
            'Begitu juga sejarah Lambuya, Unaaha, Wawotobi, Pondidaha, Sampara, Abuki, Soropia, Tongauna, Latoma, Puriala, Uepai,
Wonggeduku, Besulutu, Bondoala, Routa, Anggaberi, Meluhu, Amonggedo, Asinua, Konawe, Kapoiala, Lalonggasumeeto, Onembute.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84831',
            'Sejarah Kendari',
            NULL,
            '959.84831 Sejarah Kendari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mandonga, Kendari, Baruga, Poasia, Kendari Barat, Abeli, Wua-Wua, Kadia, Puuwatu, Kambu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":98,"raw_title":"959.84831 Sejarah Kendari"}]'::jsonb,
            98,
            'Begitu juga sejarah Mandonga, Kendari, Baruga, Poasia, Kendari Barat, Abeli, Wua-Wua, Kadia, Puuwatu, Kambu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84832',
            'Sejarah Konawe Selatan',
            NULL,
            '959.84832 Sejarah Konawe Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tinanggea, Angata, Andoolo, Palangga, Landono, Lainea, Konda, Ranomeeto, Kolono, Moramo, Laonti, Lalembuu,"},{"type":"note","text":"Benua, Palangga Selatan, Mowila, Moramo Utara, Buke, Wolasi, Laeya, Baito, Basala, Ranomeeta Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":98,"raw_title":"959.84832 Sejarah Konawe Selatan"}]'::jsonb,
            98,
            'Begitu juga sejarah Tinanggea, Angata, Andoolo, Palangga, Landono, Lainea, Konda, Ranomeeto, Kolono, Moramo, Laonti, Lalembuu,
Benua, Palangga Selatan, Mowila, Moramo Utara, Buke, Wolasi, Laeya, Baito, Basala, Ranomeeta Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84833',
            'Sejarah Bombana',
            NULL,
            '959.84833 Sejarah Bombana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Poleang, Poleang Timur, Rarowatu, Rumbia, Kabaena, Kabaena Timur, Poleang Barat, Mata Oleo, Rarowatu Utara,"},{"type":"note","text":"Poleang Utara, Poleang Selatan, Poleang Tenggara, Kabaena Selatan, Kabaena Barat, Kabaena Utara, Kabaena Tengah, Kep."},{"type":"note","text":"Masaloka Raya, Rumbia Tengah, Poleang Tengah, Tontonunu, Lantari Jaya, Mata Usu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":98,"raw_title":"959.84833 Sejarah Bombana"}]'::jsonb,
            98,
            'Begitu juga sejarah Poleang, Poleang Timur, Rarowatu, Rumbia, Kabaena, Kabaena Timur, Poleang Barat, Mata Oleo, Rarowatu Utara,
Poleang Utara, Poleang Selatan, Poleang Tenggara, Kabaena Selatan, Kabaena Barat, Kabaena Utara, Kabaena Tengah, Kep.
Masaloka Raya, Rumbia Tengah, Poleang Tengah, Tontonunu, Lantari Jaya, Mata Usu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84834',
            'Sejarah Konawe Kepulauan',
            NULL,
            '959.84834 Sejarah Konawe Kepulauan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Wawonii Barat, Wawonii Utara, Wawonii Timur Laut, Wawonii Timur, Wawonii Tenggara, Wawonii Selatan, Wawonii"},{"type":"note","text":"Tengah."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":98,"raw_title":"959.84834 Sejarah Konawe Kepulauan"}]'::jsonb,
            98,
            'Begitu juga sejarah Wawonii Barat, Wawonii Utara, Wawonii Timur Laut, Wawonii Timur, Wawonii Tenggara, Wawonii Selatan, Wawonii
Tengah.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84841',
            'Sejarah Muna',
            NULL,
            '959.84841 Sejarah Muna',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8484' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Maginti, Tiworo Tengah, Tiworo Kepulauan, Sewergadi, Kusambi, Napabalano, Maligano, Wakorumba Selatan,"},{"type":"note","text":"Lasalepa, Batalaiwaru, Katobu, Duruka, Lohia, Watopute, Kontunaga, Barangka, Lawa, Kabangka, Kabawo, Parigi, Bone, Tongkuno,"},{"type":"note","text":"Pasir Putih, Kontu Kowuna, Marobo, Tongkuno Selatan, Pasi Kolaga, Batukara, Wa Daga, Napano Kusambi, Towea, Tiworo Selatan,"},{"type":"note","text":"Tiworo Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":98,"raw_title":"959.84841 Sejarah Muna"}]'::jsonb,
            98,
            'Begitu juga sejarah Maginti, Tiworo Tengah, Tiworo Kepulauan, Sewergadi, Kusambi, Napabalano, Maligano, Wakorumba Selatan,
Lasalepa, Batalaiwaru, Katobu, Duruka, Lohia, Watopute, Kontunaga, Barangka, Lawa, Kabangka, Kabawo, Parigi, Bone, Tongkuno,
Pasir Putih, Kontu Kowuna, Marobo, Tongkuno Selatan, Pasi Kolaga, Batukara, Wa Daga, Napano Kusambi, Towea, Tiworo Selatan,
Tiworo Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84842',
            'Sejarah Buton Utara',
            NULL,
            '959.84842 Sejarah Buton Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8484' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kulisusu, Kambowa, Bonegunu, Kulisusu Barat, Kulisusu Utara, Wakorumba Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":99,"raw_title":"959.84842 Sejarah Buton Utara"}]'::jsonb,
            99,
            'Begitu juga sejarah Kulisusu, Kambowa, Bonegunu, Kulisusu Barat, Kulisusu Utara, Wakorumba Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84851'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84851',
            'Sejarah Buton',
            NULL,
            '959.84851 Sejarah Buton',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8485' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mawasangka, Mawasanga Timur, Lakudo, Gu, Batauga, Sampolawa, Pasarwajo, Telaga Raya, Kadatua, Siompu,"},{"type":"note","text":"Batu Atas, Kapontori, Lasalimu, Lasalimu Selatan, Mawasangka Tengah, Sangia Wambulu, Siotapina, Wolowa, Wabula, Lapandewa,"},{"type":"note","text":"Siompu Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":99,"raw_title":"959.84851 Sejarah Buton"}]'::jsonb,
            99,
            'Begitu juga sejarah Mawasangka, Mawasanga Timur, Lakudo, Gu, Batauga, Sampolawa, Pasarwajo, Telaga Raya, Kadatua, Siompu,
Batu Atas, Kapontori, Lasalimu, Lasalimu Selatan, Mawasangka Tengah, Sangia Wambulu, Siotapina, Wolowa, Wabula, Lapandewa,
Siompu Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84852',
            'Sejarah Bau Bau',
            NULL,
            '959.84852 Sejarah Bau Bau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8485' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Betoambiri, Wolio, Sora Walio, Bungi, Kokalukuna, Murhum, Lea-Lea, Batupoaro."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":99,"raw_title":"959.84852 Sejarah Bau Bau"}]'::jsonb,
            99,
            'Begitu juga sejarah Betoambiri, Wolio, Sora Walio, Bungi, Kokalukuna, Murhum, Lea-Lea, Batupoaro.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.84853'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.84853',
            'Sejarah Wakatobi',
            NULL,
            '959.84853 Sejarah Wakatobi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8485' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Wangi-Wangi, Kaledupa, Tomia, Binongko, Wangi Wangi Selatan, Kaledupa Selatan, Tomia Timur, Togo Binongko."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Kepulauan Maluku"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":99,"raw_title":"959.84853 Sejarah Wakatobi"}]'::jsonb,
            99,
            'Begitu juga sejarah Wangi-Wangi, Kaledupa, Tomia, Binongko, Wangi Wangi Selatan, Kaledupa Selatan, Tomia Timur, Togo Binongko.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Kepulauan Maluku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85211',
            'Sejarah Buru',
            NULL,
            '959.85211 Sejarah Buru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8521' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Namlea, Air Buaya, Waeapo, Waplau, Batabual, Lolong Guba, Waelata, Fena Leisela, Teluk Kaiely, Lilialy."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":100,"raw_title":"959.85211 Sejarah Buru"}]'::jsonb,
            100,
            'Begitu juga sejarah Namlea, Air Buaya, Waeapo, Waplau, Batabual, Lolong Guba, Waelata, Fena Leisela, Teluk Kaiely, Lilialy.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85212',
            'Sejarah Buru Selatan',
            NULL,
            '959.85212 Sejarah Buru Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8521' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Namrole, Waesama, Ambalau, Kepala Madan, Leksula, Fena Fafan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":100,"raw_title":"959.85212 Sejarah Buru Selatan"}]'::jsonb,
            100,
            'Begitu juga sejarah Namrole, Waesama, Ambalau, Kepala Madan, Leksula, Fena Fafan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85221',
            'Sejarah Seram Bagian Barat',
            NULL,
            '959.85221 Sejarah Seram Bagian Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kairatu, Seram Barat, Taniwel, Huamual Belakang, Amalatu, Inamosol, Kairatu Barat, Huamual, Kepulauan Manipa,"},{"type":"note","text":"Taniwel Timur, Elpaputih."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":101,"raw_title":"959.85221 Sejarah Seram Bagian Barat"}]'::jsonb,
            101,
            'Begitu juga sejarah Kairatu, Seram Barat, Taniwel, Huamual Belakang, Amalatu, Inamosol, Kairatu Barat, Huamual, Kepulauan Manipa,
Taniwel Timur, Elpaputih.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85222',
            'Sejarah Ambon',
            NULL,
            '959.85222 Sejarah Ambon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Nusaniwe, Sirimau, Baguala, Teluk Ambon, Leitimur Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":101,"raw_title":"959.85222 Sejarah Ambon"}]'::jsonb,
            101,
            'Begitu juga sejarah Nusaniwe, Sirimau, Baguala, Teluk Ambon, Leitimur Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85223'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85223',
            'Sejarah Maluku Tengah',
            NULL,
            '959.85223 Sejarah Maluku Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Amahai, Teon Nila Serua, Seram Utara, Banda, Tehoru, Saparua, Pulau Haruku, Salahutu, Leihitu, Nusa Laut, Kota"},{"type":"note","text":"Masohi, Seram Utara Barat, Teluk Elpaputih, Leihitu Barat, Telutih, Seram Utara Timur Seti, Seram Utara Timur Kobi, Saparua Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":101,"raw_title":"959.85223 Sejarah Maluku Tengah"}]'::jsonb,
            101,
            'Begitu juga sejarah Amahai, Teon Nila Serua, Seram Utara, Banda, Tehoru, Saparua, Pulau Haruku, Salahutu, Leihitu, Nusa Laut, Kota
Masohi, Seram Utara Barat, Teluk Elpaputih, Leihitu Barat, Telutih, Seram Utara Timur Seti, Seram Utara Timur Kobi, Saparua Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85224',
            'Sejarah Seram Bagian Timur',
            NULL,
            '959.85224 Sejarah Seram Bagian Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bula, Seram Timur, Werinama, Pulau Gorong, Wakate, Tutuk Tolu, Siwalalat, Kilmury, Pulau Panjang, Teor, Gorom"},{"type":"note","text":"Timur, Bula Barat, Kian Darat, Siriatun Wida Timur, Teluk Waru."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":101,"raw_title":"959.85224 Sejarah Seram Bagian Timur"}]'::jsonb,
            101,
            'Begitu juga sejarah Bula, Seram Timur, Werinama, Pulau Gorong, Wakate, Tutuk Tolu, Siwalalat, Kilmury, Pulau Panjang, Teor, Gorom
Timur, Bula Barat, Kian Darat, Siriatun Wida Timur, Teluk Waru.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85231',
            'Sejarah Maluku Barat Daya',
            NULL,
            '959.85231 Sejarah Maluku Barat Daya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8523' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Moa Lakor, Damer, Mndona Hiera, Pulau-Pulau Babar, Pulau-Pulau Babar Timur, Wetar, Pulau-pulau Terselatan,"},{"type":"note","text":"Pulau Leti, Pulau Masela, Dawelor Dawera, Pulau Wetang, Pulau Lakor, Wetar Utara, Wetar Barat, Wetar Timur, Kepulauan Romang,"},{"type":"note","text":"Kisar Utama."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":101,"raw_title":"959.85231 Sejarah Maluku Barat Daya"}]'::jsonb,
            101,
            'Begitu juga sejarah Moa Lakor, Damer, Mndona Hiera, Pulau-Pulau Babar, Pulau-Pulau Babar Timur, Wetar, Pulau-pulau Terselatan,
Pulau Leti, Pulau Masela, Dawelor Dawera, Pulau Wetang, Pulau Lakor, Wetar Utara, Wetar Barat, Wetar Timur, Kepulauan Romang,
Kisar Utama.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85232',
            'Sejarah Maluku Tenggara Barat',
            NULL,
            '959.85232 Sejarah Maluku Tenggara Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8523' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tanimbar Selatan, Selaru, Wer Tamrian, Wer Maktian, Tanimbar Utara, Yaru, Wuar Labobar, Kormomolin, Nirunmas,"},{"type":"note","text":"Molu Maru."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":102,"raw_title":"959.85232 Sejarah Maluku Tenggara Barat"}]'::jsonb,
            102,
            'Begitu juga sejarah Tanimbar Selatan, Selaru, Wer Tamrian, Wer Maktian, Tanimbar Utara, Yaru, Wuar Labobar, Kormomolin, Nirunmas,
Molu Maru.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85241',
            'Sejarah Maluku Tenggara',
            NULL,
            '959.85241 Sejarah Maluku Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8524' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kei Kecil, Kei Besar, Kei Besar Selatan, Kei Besar Utara Timur, Kei Kecil Timur, Kei Kecil Barat, Manyeuw, Hoat"},{"type":"note","text":"Sorbay, Kei Besar Utara Barat, Kei Besar Selatan Barat, Kei Kecil Timur Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":102,"raw_title":"959.85241 Sejarah Maluku Tenggara"}]'::jsonb,
            102,
            'Begitu juga sejarah Kei Kecil, Kei Besar, Kei Besar Selatan, Kei Besar Utara Timur, Kei Kecil Timur, Kei Kecil Barat, Manyeuw, Hoat
Sorbay, Kei Besar Utara Barat, Kei Besar Selatan Barat, Kei Kecil Timur Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85242',
            'Sejarah Tual',
            NULL,
            '959.85242 Sejarah Tual',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8524' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pulau Dullah Utara, Pulau Dullah Selatan, Tayando Tam, Pulau-Pulau Kur, Kur Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":102,"raw_title":"959.85242 Sejarah Tual"}]'::jsonb,
            102,
            'Begitu juga sejarah Pulau Dullah Utara, Pulau Dullah Selatan, Tayando Tam, Pulau-Pulau Kur, Kur Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85243',
            'Sejarah Kepulauan Aru',
            NULL,
            '959.85243 Sejarah Kepulauan Aru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8524' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pulau Aru, Aru Selatan, Aru Tengah, Aru Utara, Aru Utara Timur Batuley, Sir-Sir, Aru Tengah Timur, Aru Tengah"},{"type":"note","text":"Selatan, Aru Selatan Timur, Aru Selatan Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Maluku Utara"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":102,"raw_title":"959.85243 Sejarah Kepulauan Aru"}]'::jsonb,
            102,
            'Begitu juga sejarah Pulau Aru, Aru Selatan, Aru Tengah, Aru Utara, Aru Utara Timur Batuley, Sir-Sir, Aru Tengah Timur, Aru Tengah
Selatan, Aru Selatan Timur, Aru Selatan Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Maluku Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85411',
            'Sejarah Kepulauan Sula',
            NULL,
            '959.85411 Sejarah Kepulauan Sula',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8541' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mangoli Timur, Sanana, Sulabesi Barat, Mangoli Barat, Sulabesi Tengah, Sulabesi Timur, Sulabesi Selatan, Mangoli"},{"type":"note","text":"Utara Timur, Mangoli Tengah, Mangoli Selatan, Mangoli Utara, Taliabu Timur, Taliabu Selatan, Sanana Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":103,"raw_title":"959.85411 Sejarah Kepulauan Sula"}]'::jsonb,
            103,
            'Begitu juga sejarah Mangoli Timur, Sanana, Sulabesi Barat, Mangoli Barat, Sulabesi Tengah, Sulabesi Timur, Sulabesi Selatan, Mangoli
Utara Timur, Mangoli Tengah, Mangoli Selatan, Mangoli Utara, Taliabu Timur, Taliabu Selatan, Sanana Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85412',
            'Sejarah Pulau Taliabu',
            NULL,
            '959.85412 Sejarah Pulau Taliabu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8541' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Taliabu Barat, Taliabu Barat Laut, Lede, Taliabu Utara, Taliabu Timur Selatan, Taliabu, Tabona."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":103,"raw_title":"959.85412 Sejarah Pulau Taliabu"}]'::jsonb,
            103,
            'Begitu juga sejarah Taliabu Barat, Taliabu Barat Laut, Lede, Taliabu Utara, Taliabu Timur Selatan, Taliabu, Tabona.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85421',
            'Sejarah Halmahera Selatan',
            NULL,
            '959.85421 Sejarah Halmahera Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pulau Makian, Kayoa, Gane Timur, Gane Barat, Obi Selatan, Obi, Bacan Timur, Bacan, Bacan Barat, Makian Barat,"},{"type":"note","text":"Kayoa Barat, Kayoa Selatan, Kayoa Utara, Bacan Barat Utara, Kasiruta Barat, Kasiruta Timur, Bacan Selatan, Kepulauan"},{"type":"note","text":"Botanglomang, Mandioli Selatan, Mandioli Utara, Bacan Timur Selatan, Bacan Timur Tengah, Gane Barat Selatan, Gane Barat Utara,"},{"type":"note","text":"Kepulauan Jorongga, Gane Timur Selatan, Gane Timur Tengah, Obi Barat, Obi Timur, Obi Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":103,"raw_title":"959.85421 Sejarah Halmahera Selatan"}]'::jsonb,
            103,
            'Begitu juga sejarah Pulau Makian, Kayoa, Gane Timur, Gane Barat, Obi Selatan, Obi, Bacan Timur, Bacan, Bacan Barat, Makian Barat,
Kayoa Barat, Kayoa Selatan, Kayoa Utara, Bacan Barat Utara, Kasiruta Barat, Kasiruta Timur, Bacan Selatan, Kepulauan
Botanglomang, Mandioli Selatan, Mandioli Utara, Bacan Timur Selatan, Bacan Timur Tengah, Gane Barat Selatan, Gane Barat Utara,
Kepulauan Jorongga, Gane Timur Selatan, Gane Timur Tengah, Obi Barat, Obi Timur, Obi Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85422',
            'Sejarah Tidore',
            NULL,
            '959.85422 Sejarah Tidore',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tidore, Oba Utara, Oba, Tidore Selatan, Tidore Utara, Oba Tengah, Oba Selatan, Tidore Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":103,"raw_title":"959.85422 Sejarah Tidore"}]'::jsonb,
            103,
            'Begitu juga sejarah Tidore, Oba Utara, Oba, Tidore Selatan, Tidore Utara, Oba Tengah, Oba Selatan, Tidore Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85423'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85423',
            'Sejarah Ternate',
            NULL,
            '959.85423 Sejarah Ternate',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pulau Ternate, Kota Ternate Selatan, Kota Ternate Utara, Pulau Moti, Pulau Batang Dua, Kota Ternate Tengah,"},{"type":"note","text":"Pulau Hiri."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":104,"raw_title":"959.85423 Sejarah Ternate"}]'::jsonb,
            104,
            'Begitu juga sejarah Pulau Ternate, Kota Ternate Selatan, Kota Ternate Utara, Pulau Moti, Pulau Batang Dua, Kota Ternate Tengah,
Pulau Hiri.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85431',
            'Sejarah Halmahera Timur',
            NULL,
            '959.85431 Sejarah Halmahera Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8543' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Wasile, Maba, Maba Selatan, Wasile Selatan, Wasile Tengah, Wasile Utara, Wasile Timur, Maba Tengah, Maba"},{"type":"note","text":"Utara, Kota Maba."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":104,"raw_title":"959.85431 Sejarah Halmahera Timur"}]'::jsonb,
            104,
            'Begitu juga sejarah Wasile, Maba, Maba Selatan, Wasile Selatan, Wasile Tengah, Wasile Utara, Wasile Timur, Maba Tengah, Maba
Utara, Kota Maba.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85432',
            'Sejarah Halmahera Tengah',
            NULL,
            '959.85432 Sejarah Halmahera Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8543' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Weda, Patani, Pulau Gebe, Weda Utara, Weda Selatan, Patani Utara, Weda Tengah, Patani Barat."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":104,"raw_title":"959.85432 Sejarah Halmahera Tengah"}]'::jsonb,
            104,
            'Begitu juga sejarah Weda, Patani, Pulau Gebe, Weda Utara, Weda Selatan, Patani Utara, Weda Tengah, Patani Barat.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85441',
            'Sejarah Halmahera Barat',
            NULL,
            '959.85441 Sejarah Halmahera Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8544' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Jailolo, Loloda, Ibu, Sahu, Jailolo Selatan, Jailolo Timur, Ibu Utara, Ibu Selatan, Sahu Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":104,"raw_title":"959.85441 Sejarah Halmahera Barat"}]'::jsonb,
            104,
            'Begitu juga sejarah Jailolo, Loloda, Ibu, Sahu, Jailolo Selatan, Jailolo Timur, Ibu Utara, Ibu Selatan, Sahu Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85442',
            'Sejarah Halmahera Utara',
            NULL,
            '959.85442 Sejarah Halmahera Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8544' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Galela, Tobelo, Tobelo Selatan, Kao, Malifut, Loloda Utara, Tobelo Utara, Tobelo Tengah, Tobelo Timur, Tobelo"},{"type":"note","text":"Barat, Galela Barat, Galela Utara, Galela Selatan, Loloda Kepulauan, Kao Utara, Kao Barat, Kao Teluk."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":105,"raw_title":"959.85442 Sejarah Halmahera Utara"}]'::jsonb,
            105,
            'Begitu juga sejarah Galela, Tobelo, Tobelo Selatan, Kao, Malifut, Loloda Utara, Tobelo Utara, Tobelo Tengah, Tobelo Timur, Tobelo
Barat, Galela Barat, Galela Utara, Galela Selatan, Loloda Kepulauan, Kao Utara, Kao Barat, Kao Teluk.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.85443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.85443',
            'Sejarah Pulau Morotai',
            NULL,
            '959.85443 Sejarah Pulau Morotai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8544' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Morotai Selatan, Morotai Selatan Barat, Morotai Jaya, Morotai Utara, Morotai Timur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Bali dan Kepulauan Nusa Tenggara"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":105,"raw_title":"959.85443 Sejarah Pulau Morotai"}]'::jsonb,
            105,
            'Begitu juga sejarah Morotai Selatan, Morotai Selatan Barat, Morotai Jaya, Morotai Utara, Morotai Timur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Bali dan Kepulauan Nusa Tenggara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86211',
            'Sejarah Jembrana',
            NULL,
            '959.86211 Sejarah Jembrana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Negara, Mendoyo, Pekutatan, Melaya, Jembrana."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":106,"raw_title":"959.86211 Sejarah Jembrana"}]'::jsonb,
            106,
            'Begitu juga sejarah Negara, Mendoyo, Pekutatan, Melaya, Jembrana.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86212',
            'Sejarah Buleleng',
            NULL,
            '959.86212 Sejarah Buleleng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Gerokgak, Seririt, Busung biu, Banjar, Sukasada, Buleleng, Sawan, Kubutambahan, Tejakula."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":106,"raw_title":"959.86212 Sejarah Buleleng"}]'::jsonb,
            106,
            'Begitu juga sejarah Gerokgak, Seririt, Busung biu, Banjar, Sukasada, Buleleng, Sawan, Kubutambahan, Tejakula.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86221',
            'Sejarah Denpasar',
            NULL,
            '959.86221 Sejarah Denpasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Denpasar Selatan, Denpasar Timur, Denpasar Barat, Denpasar Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":106,"raw_title":"959.86221 Sejarah Denpasar"}]'::jsonb,
            106,
            'Begitu juga sejarah Denpasar Selatan, Denpasar Timur, Denpasar Barat, Denpasar Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86222',
            'Sejarah Tabanan',
            NULL,
            '959.86222 Sejarah Tabanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Selemadeg, Salamadeg Timur, Salemadeg Barat, Kerambitan, Tabanan, Kediri, Marga, Penebel, Baturiti, Pupuan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":106,"raw_title":"959.86222 Sejarah Tabanan"}]'::jsonb,
            106,
            'Begitu juga sejarah Selemadeg, Salamadeg Timur, Salemadeg Barat, Kerambitan, Tabanan, Kediri, Marga, Penebel, Baturiti, Pupuan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86231',
            'Sejarah Badung',
            NULL,
            '959.86231 Sejarah Badung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kuta, Mengwi, Abiansemal, Petang, KutaSelatan, Kuta Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":106,"raw_title":"959.86231 Sejarah Badung"}]'::jsonb,
            106,
            'Begitu juga sejarah Kuta, Mengwi, Abiansemal, Petang, KutaSelatan, Kuta Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86232',
            'Sejarah Gianyar',
            NULL,
            '959.86232 Sejarah Gianyar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sukawati, Blahbatuh, Gianyar, Tampaksiring, Ubud, Tegalallang, Payangan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":106,"raw_title":"959.86232 Sejarah Gianyar"}]'::jsonb,
            106,
            'Begitu juga sejarah Sukawati, Blahbatuh, Gianyar, Tampaksiring, Ubud, Tegalallang, Payangan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86241',
            'Sejarah Klungkung',
            NULL,
            '959.86241 Sejarah Klungkung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Nusa Penida, Banjarangkan, Klungkung, Dawan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":107,"raw_title":"959.86241 Sejarah Klungkung"}]'::jsonb,
            107,
            'Begitu juga sejarah Nusa Penida, Banjarangkan, Klungkung, Dawan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86242',
            'Sejarah Karangasem',
            NULL,
            '959.86242 Sejarah Karangasem',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Rendang, Sidemen, Manggis, Karangasem, Abang, Bebandem, Selat, Kubu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":107,"raw_title":"959.86242 Sejarah Karangasem"}]'::jsonb,
            107,
            'Begitu juga sejarah Rendang, Sidemen, Manggis, Karangasem, Abang, Bebandem, Selat, Kubu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86243',
            'Sejarah Bangli',
            NULL,
            '959.86243 Sejarah Bangli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Susut, Bangli, Tembuku, Kintamani."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Nusa Tenggara Barat"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":107,"raw_title":"959.86243 Sejarah Bangli"}]'::jsonb,
            107,
            'Begitu juga sejarah Susut, Bangli, Tembuku, Kintamani.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Nusa Tenggara Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86511'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86511',
            'Sejarah Mataram',
            NULL,
            '959.86511 Sejarah Mataram',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Ampenan, Mataram, Cakranegara, Sekarbela, Selaprang, Sandubaya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":108,"raw_title":"959.86511 Sejarah Mataram"}]'::jsonb,
            108,
            'Begitu juga sejarah Ampenan, Mataram, Cakranegara, Sekarbela, Selaprang, Sandubaya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.86512'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.86512',
            'Sejarah Lombok Barat',
            NULL,
            '959.86512 Sejarah Lombok Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Gerung, Kediri, Narmada, Sekotong, Labuapi, Gunungsari, Lingsar, Lembar, Batu Layar, Kuripan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":108,"raw_title":"959.86512 Sejarah Lombok Barat"}]'::jsonb,
            108,
            'Begitu juga sejarah Gerung, Kediri, Narmada, Sekotong, Labuapi, Gunungsari, Lingsar, Lembar, Batu Layar, Kuripan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [959.83231 … 959.86512] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
