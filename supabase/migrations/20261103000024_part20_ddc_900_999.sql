-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [923.6598 … 943.602] (Bagian 20 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.6598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.6598',
            'Biografi Tokoh Filantropi, Biografi Dermawan, Biografi Tokoh Humaniora, Biografi Reformis',
            NULL,
            '923.6598 Biografi Tokoh Filantropi, Biografi Dermawan, Biografi Tokoh Humaniora, Biografi Reformis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi tokoh gerakan reformasi dari Indonesia masuk ke kelas ini."},{"type":"example","text":"Contoh: biografi tokoh reformasi tahun 1998 M. Amien Rais."},{"type":"note","text":"Tambahkan pada nomor dasar 923.6 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi filantropis dari Kota Bandung 923.65982432 , biografi tokoh humaniora dari Medan 923.65981211 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":11,"raw_title":"923.6598 Biografi Tokoh Filantropi, Biografi Dermawan, Biografi Tokoh Humaniora, Biografi Reformis"}]'::jsonb,
            11,
            'Biografi tokoh gerakan reformasi dari Indonesia masuk ke kelas ini.
Contoh: biografi tokoh reformasi tahun 1998 M. Amien Rais.
Tambahkan pada nomor dasar 923.6 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi filantropis dari Kota Bandung 923.65982432 , biografi tokoh humaniora dari Medan 923.65981211 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.7598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.7598',
            'Biografi Ahli Pendidikan dan Tokoh Pendidikan dari Indonesia',
            NULL,
            '923.7598 Biografi Ahli Pendidikan dan Tokoh Pendidikan dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi pendidik, biografi guru dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 923.7 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi tokoh pendidikan dari Jawa Tengah 923.759826 , biografi guru dari Banyuwangi 923.75982882 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":12,"raw_title":"923.7598 Biografi Ahli Pendidikan dan Tokoh Pendidikan dari Indonesia"}]'::jsonb,
            12,
            'Biografi pendidik, biografi guru dari Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 923.7 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi tokoh pendidikan dari Jawa Tengah 923.759826 , biografi guru dari Banyuwangi 923.75982882 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.8598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.8598',
            'Biografi Ahli Perdagangan, Biografi Ahli Komunikasi, Biografi Ahli Transportasi dari Indonesia',
            NULL,
            '923.8598 Biografi Ahli Perdagangan, Biografi Ahli Komunikasi, Biografi Ahli Transportasi dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi tokoh perdagangan, komunikasi, dan transportasi dari Makassar 923.85984771 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":12,"raw_title":"923.8598 Biografi Ahli Perdagangan, Biografi Ahli Komunikasi, Biografi Ahli Transportasi dari Indonesia"}]'::jsonb,
            12,
            'Tambahkan pada nomor dasar notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi tokoh perdagangan, komunikasi, dan transportasi dari Makassar 923.85984771 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.9598',
            'Biografi Ahli Geografi, Biografi Penjelajah, Biografi Pionir, Biografi Petualang, Biografi Penakluk dari Indonesia',
            NULL,
            '923.9598 Biografi Ahli Geografi, Biografi Penjelajah, Biografi Pionir, Biografi Petualang, Biografi Penakluk dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi turis, wisatawan, pelancong dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 923.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi penjelajah dari Demak 923.95982662 , biografi ahli geografi dari Bantul Yogyakarta 923.9598272 , biografi pionir dari"},{"type":"note","text":"Manado 923.95984241 ."},{"type":"note","text":"Biografi Ahli Bahasa"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":12,"raw_title":"923.9598 Biografi Ahli Geografi, Biografi Penjelajah, Biografi Pionir, Biografi Petualang, Biografi Penakluk dari Indonesia"}]'::jsonb,
            12,
            'Biografi turis, wisatawan, pelancong dari Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 923.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi penjelajah dari Demak 923.95982662 , biografi ahli geografi dari Bantul Yogyakarta 923.9598272 , biografi pionir dari
Manado 923.95984241 .
Biografi Ahli Bahasa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.31598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.31598',
            'Biografi Pemimpin Buruh dari Indonesia',
            NULL,
            '923.31598 Biografi Pemimpin Buruh dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 923.31 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi pemimpin buruh dari Kota Tangerang 923.315982322 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":9,"raw_title":"923.31598 Biografi Pemimpin Buruh dari Indonesia"}]'::jsonb,
            9,
            'Tambahkan pada nomor dasar 923.31 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi pemimpin buruh dari Kota Tangerang 923.315982322 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.41598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.41598',
            'Biografi Pelaku Kejahatan dari Indonesia',
            NULL,
            '923.41598 Biografi Pelaku Kejahatan dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923.41' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi penjahat di Indonesia, biografi pelaku kriminal di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 923.41 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi penjahat di Bandar Lampung 923.415981833 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":10,"raw_title":"923.41598 Biografi Pelaku Kejahatan dari Indonesia"}]'::jsonb,
            10,
            'Biografi penjahat di Indonesia, biografi pelaku kriminal di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 923.41 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi penjahat di Bandar Lampung 923.415981833 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.1598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.1598',
            'Biografi Matematikawan dan Ahli Matematika dari Indonesia',
            NULL,
            '925.1598 Biografi Matematikawan dan Ahli Matematika dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 925.1 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi matematikawan dari Bukittinggi 925.15981381 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.1 dengan mengikuti angka 5 dalam 510 - 519 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli aljabar dari Indonesia 925.12598 , biografi ahli aljabar dari Belitung Timur 925.1259816332 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":14,"raw_title":"925.1598 Biografi Matematikawan dan Ahli Matematika dari Indonesia"}]'::jsonb,
            14,
            'Tambahkan pada nomor dasar 925.1 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi matematikawan dari Bukittinggi 925.15981381 .
Tambahkan pada nomor dasar 925.1 dengan mengikuti angka 5 dalam 510 - 519 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli aljabar dari Indonesia 925.12598 , biografi ahli aljabar dari Belitung Timur 925.1259816332 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.2598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.2598',
            'Biografi Astronom dan Ahli Astronomi dari Indonesia, Biografi Angkasawan dari Indonesia',
            NULL,
            '925.2598 Biografi Astronom dan Ahli Astronomi dari Indonesia, Biografi Angkasawan dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 925.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi astronom dari Lembang Jawa Barat 925.25982433 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.2 dengan mengikuti angka 5 dalam 520 - 529 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli astrofisika dari Indonesia 925.2301598 , biografi ahli astrofisika dari Kota Tangerang 925.23015982322 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":14,"raw_title":"925.2598 Biografi Astronom dan Ahli Astronomi dari Indonesia, Biografi Angkasawan dari Indonesia"}]'::jsonb,
            14,
            'Tambahkan pada nomor dasar 925.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi astronom dari Lembang Jawa Barat 925.25982433 .
Tambahkan pada nomor dasar 925.2 dengan mengikuti angka 5 dalam 520 - 529 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli astrofisika dari Indonesia 925.2301598 , biografi ahli astrofisika dari Kota Tangerang 925.23015982322 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.3598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.3598',
            'Biografi Fisikawan dan Ahli Fisika dari Indonesia',
            NULL,
            '925.3598 Biografi Fisikawan dan Ahli Fisika dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 925.3 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi fisikawan dari Kota Bogor 925.35982412 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.3 dengan mengikuti angka 5 dalam 530 - 539 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli mekanika fluida dari Indonesia 925.32598 , biografi ahli mekanika fluida dari Cilegon 925.325982333 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":15,"raw_title":"925.3598 Biografi Fisikawan dan Ahli Fisika dari Indonesia"}]'::jsonb,
            15,
            'Tambahkan pada nomor dasar 925.3 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi fisikawan dari Kota Bogor 925.35982412 .
Tambahkan pada nomor dasar 925.3 dengan mengikuti angka 5 dalam 530 - 539 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli mekanika fluida dari Indonesia 925.32598 , biografi ahli mekanika fluida dari Cilegon 925.325982333 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.4598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.4598',
            'Biografi Kimiawan dan Ahli Kimia dari Indonesia',
            NULL,
            '925.4598 Biografi Kimiawan dan Ahli Kimia dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 925.4 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli kimia dari Kota Depok 925.45982413 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.4 dengan mengikuti angka 5 dalam 540 - 549 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli mikrokimia dari Indonesia 925.4322598 , biografi ahli mikrokimia dari Gresik 925.43225982854 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":15,"raw_title":"925.4598 Biografi Kimiawan dan Ahli Kimia dari Indonesia"}]'::jsonb,
            15,
            'Tambahkan pada nomor dasar 925.4 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli kimia dari Kota Depok 925.45982413 .
Tambahkan pada nomor dasar 925.4 dengan mengikuti angka 5 dalam 540 - 549 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli mikrokimia dari Indonesia 925.4322598 , biografi ahli mikrokimia dari Gresik 925.43225982854 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.6598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.6598',
            'Biografi Ahli Paleontologi Paleozoologi dari Indonesia',
            NULL,
            '925.6598 Biografi Ahli Paleontologi Paleozoologi dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi ahli paleontologi dari Indonesia, biografi ahli paleozoologi dari Indonesia, biografi ahli paleologi dari Indonesia masuk ke kelas"},{"type":"note","text":"ini."},{"type":"note","text":"Tambahkan pada nomor dasar 925.6 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli paleontologi paleozoologi dari Denpasar 925.65986221 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.6 dengan mengikuti angka 5 dalam 560 - 569 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli paleobotani dari Indonesia 925.61598 , biografi ahli paleobotani dari Ngawi 925.615982833 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":16,"raw_title":"925.6598 Biografi Ahli Paleontologi Paleozoologi dari Indonesia"}]'::jsonb,
            16,
            'Biografi ahli paleontologi dari Indonesia, biografi ahli paleozoologi dari Indonesia, biografi ahli paleologi dari Indonesia masuk ke kelas
ini.
Tambahkan pada nomor dasar 925.6 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli paleontologi paleozoologi dari Denpasar 925.65986221 .
Tambahkan pada nomor dasar 925.6 dengan mengikuti angka 5 dalam 560 - 569 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli paleobotani dari Indonesia 925.61598 , biografi ahli paleobotani dari Ngawi 925.615982833 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.7598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.7598',
            'Biografi Ahli Biologi dari Indonesia',
            NULL,
            '925.7598 Biografi Ahli Biologi dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 925.7 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli biologi dari Palembang 925.759816162 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.7 dengan mengikuti angka 5 dalam 570 - 579 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli ekologi dari Indonesia 925.77598 , biografi ahli ekologi dari Kotabaru 925.775985983651 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":17,"raw_title":"925.7598 Biografi Ahli Biologi dari Indonesia"}]'::jsonb,
            17,
            'Tambahkan pada nomor dasar 925.7 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli biologi dari Palembang 925.759816162 .
Tambahkan pada nomor dasar 925.7 dengan mengikuti angka 5 dalam 570 - 579 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli ekologi dari Indonesia 925.77598 , biografi ahli ekologi dari Kotabaru 925.775985983651 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.8598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.8598',
            'Biografi Ahli Botani dan Ahli Ilmu tentang Tumbuhan dari Indonesia',
            NULL,
            '925.8598 Biografi Ahli Botani dan Ahli Ilmu tentang Tumbuhan dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 925.8 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli botani dari Kotawaringin Timur Kalimantan Tengah 925.85983422 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.8 dengan mengikuti angka 5 dalam 580 - 589 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli pteridofita dari Indonesia 925.87598 , biografi ahli pteridofita dari Enrekang 925.875984741 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":17,"raw_title":"925.8598 Biografi Ahli Botani dan Ahli Ilmu tentang Tumbuhan dari Indonesia"}]'::jsonb,
            17,
            'Tambahkan pada nomor dasar 925.8 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli botani dari Kotawaringin Timur Kalimantan Tengah 925.85983422 .
Tambahkan pada nomor dasar 925.8 dengan mengikuti angka 5 dalam 580 - 589 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli pteridofita dari Indonesia 925.87598 , biografi ahli pteridofita dari Enrekang 925.875984741 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.9598',
            'Biografi Ahli Zoologi dan Ahli Ilmu Hewan dari Indonesia',
            NULL,
            '925.9598 Biografi Ahli Zoologi dan Ahli Ilmu Hewan dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 925.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli zoologi Ponorogo Jawa Timur 925.95982811 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.9 dengan mengikuti angka 5 dalam 590 - 599 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli entomologi dari Indonesia 925.957598 , biografi ahli entomologi dari Kota Jayapura 925.9575988174 ."},{"type":"note","text":"Biografi Ahli Teknologi"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":18,"raw_title":"925.9598 Biografi Ahli Zoologi dan Ahli Ilmu Hewan dari Indonesia"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 925.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli zoologi Ponorogo Jawa Timur 925.95982811 .
Tambahkan pada nomor dasar 925.9 dengan mengikuti angka 5 dalam 590 - 599 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli entomologi dari Indonesia 925.957598 , biografi ahli entomologi dari Kota Jayapura 925.9575988174 .
Biografi Ahli Teknologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.51598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.51598',
            'Biografi Geologis dan Ahli Ilmu Bumi dari Indonesia, Biografi Ahli Geologi dari Indonesia',
            NULL,
            '925.51598 Biografi Geologis dan Ahli Ilmu Bumi dari Indonesia, Biografi Ahli Geologi dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 925.5 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli geologi dari Tarakan 925.55983911 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.5 dengan mengikuti angka 5 dalam 550 - 559 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli volkanologi dari Indonesia 925.5121598 , biografi ahli volkanologi dari Sumbawa 925.51215986521 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":16,"raw_title":"925.51598 Biografi Geologis dan Ahli Ilmu Bumi dari Indonesia, Biografi Ahli Geologi dari Indonesia"}]'::jsonb,
            16,
            'Tambahkan pada nomor dasar 925.5 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli geologi dari Tarakan 925.55983911 .
Tambahkan pada nomor dasar 925.5 dengan mengikuti angka 5 dalam 550 - 559 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli volkanologi dari Indonesia 925.5121598 , biografi ahli volkanologi dari Sumbawa 925.51215986521 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.151',
            '.',
            NULL,
            '926.151 .',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 926.1 dengan mengikuti angka 6 dalam 610 - 619 ."},{"type":"example","text":"Contoh: biografi dokter gigi 926.176 (bukan 926.6176)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":19,"raw_title":"926.151 ."}]'::jsonb,
            19,
            'Tambahkan pada nomor dasar 926.1 dengan mengikuti angka 6 dalam 610 - 619 .
Contoh: biografi dokter gigi 926.176 (bukan 926.6176).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.598',
            'Biografi Ahli Teknologi dari Indonesia',
            NULL,
            '926.598 Biografi Ahli Teknologi dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi teknokrat dari Indonesia, biografi penemu dari Indonesia, biografi pemilik hak paten dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 926 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi teknokrat dari Malang dan sekitarnya 926.598282 , biografi penemu dari Kota Tarakan 926.5983911 , biografi pemilik hak"},{"type":"note","text":"paten dari Jakarta Pusat 926.598221 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":19,"raw_title":"926.598 Biografi Ahli Teknologi dari Indonesia"}]'::jsonb,
            19,
            'Biografi teknokrat dari Indonesia, biografi penemu dari Indonesia, biografi pemilik hak paten dari Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 926 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi teknokrat dari Malang dan sekitarnya 926.598282 , biografi penemu dari Kota Tarakan 926.5983911 , biografi pemilik hak
paten dari Jakarta Pusat 926.598221 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.1598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.1598',
            'Biografi Ahli Medis dari Indonesia',
            NULL,
            '926.1598 Biografi Ahli Medis dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi ahli kedokteran dan kesehatan dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 926.1 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli kedokteran dan kesehatan dari Kota Gorontalo 926.15984312 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.1 dengan mengikuti angka 6 dalam 610 - 619 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi dokter gigi dari Indonesia 926.176598 , biografi dokter gigi dari Banjarnegara 926.1765982635 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":19,"raw_title":"926.1598 Biografi Ahli Medis dari Indonesia"}]'::jsonb,
            19,
            'Biografi ahli kedokteran dan kesehatan dari Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 926.1 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli kedokteran dan kesehatan dari Kota Gorontalo 926.15984312 .
Tambahkan pada nomor dasar 926.1 dengan mengikuti angka 6 dalam 610 - 619 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi dokter gigi dari Indonesia 926.176598 , biografi dokter gigi dari Banjarnegara 926.1765982635 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.2598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.2598',
            'Biografi Engineer dan Ahli Teknik dari Indonesia',
            NULL,
            '926.2598 Biografi Engineer dan Ahli Teknik dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi insinyur dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 926.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli teknik dari Nunukan 926.25983921 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.2 dengan mengikuti angka 6 dalam 620 - 629 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli otomotif dari Indonesia 926.292598 , biografi ahli otomotif dari Bontang 926.2925983833 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":20,"raw_title":"926.2598 Biografi Engineer dan Ahli Teknik dari Indonesia"}]'::jsonb,
            20,
            'Biografi insinyur dari Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 926.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli teknik dari Nunukan 926.25983921 .
Tambahkan pada nomor dasar 926.2 dengan mengikuti angka 6 dalam 620 - 629 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli otomotif dari Indonesia 926.292598 , biografi ahli otomotif dari Bontang 926.2925983833 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.3598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.3598',
            'Biografi Ahli Pertanian dan Perkebunan dari Indonesia',
            NULL,
            '926.3598 Biografi Ahli Pertanian dan Perkebunan dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 926.3 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli pertanian dan perkebunan dari Kabupaten Serang 926.35982331 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.3 dengan mengikuti angka 6 dalam 630 - 639 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi nelayan dari Indonesia 926.392598 , biografi nelayan dari Madura 926.392598289 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":20,"raw_title":"926.3598 Biografi Ahli Pertanian dan Perkebunan dari Indonesia"}]'::jsonb,
            20,
            'Tambahkan pada nomor dasar 926.3 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli pertanian dan perkebunan dari Kabupaten Serang 926.35982331 .
Tambahkan pada nomor dasar 926.3 dengan mengikuti angka 6 dalam 630 - 639 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi nelayan dari Indonesia 926.392598 , biografi nelayan dari Madura 926.392598289 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.4598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.4598',
            'Biografi Ahli Manajemen Rumah Tangga dari Indonesia',
            NULL,
            '926.4598 Biografi Ahli Manajemen Rumah Tangga dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi ahli masalah rumah tangga dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 926.4 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli manajemen rumah tangga dari Bukittinggi 926.45981381 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.4 dengan mengikuti angka 6 dalam 640 - 649 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli masakan dari Indonesia 926.415598 , biografi ahli masakan dari Minahasa 926.4155984251 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":21,"raw_title":"926.4598 Biografi Ahli Manajemen Rumah Tangga dari Indonesia"}]'::jsonb,
            21,
            'Biografi ahli masalah rumah tangga dari Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 926.4 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli manajemen rumah tangga dari Bukittinggi 926.45981381 .
Tambahkan pada nomor dasar 926.4 dengan mengikuti angka 6 dalam 640 - 649 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli masakan dari Indonesia 926.415598 , biografi ahli masakan dari Minahasa 926.4155984251 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.5598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.5598',
            'Biografi Ahli Manajemen dan Manajer dari Indonesia',
            NULL,
            '926.5598 Biografi Ahli Manajemen dan Manajer dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 926.5 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli manajemen dari Kota Madiun 926.55982832 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.5 dengan mengikuti angka 6 dalam 650 - 659 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi akuntan dari Indonesia 926.57598 , biografi akuntan dari Maros 926.575984772 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":21,"raw_title":"926.5598 Biografi Ahli Manajemen dan Manajer dari Indonesia"}]'::jsonb,
            21,
            'Tambahkan pada nomor dasar 926.5 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli manajemen dari Kota Madiun 926.55982832 .
Tambahkan pada nomor dasar 926.5 dengan mengikuti angka 6 dalam 650 - 659 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi akuntan dari Indonesia 926.57598 , biografi akuntan dari Maros 926.575984772 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.6598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.6598',
            'Biografi Ahli Teknologi Kimia dan Ahli Teknik Kimia dari Indonesia',
            NULL,
            '926.6598 Biografi Ahli Teknologi Kimia dan Ahli Teknik Kimia dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 926.6 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli teknologi kimia dari Kota Tenggarong 926.65983832 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.6 dengan mengikuti angka 6 dalam 660 - 669 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli metalurgi dari Indonesia 926.69598 , biografi ahli metalurgi dari Ambon 926.695985222 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":22,"raw_title":"926.6598 Biografi Ahli Teknologi Kimia dan Ahli Teknik Kimia dari Indonesia"}]'::jsonb,
            22,
            'Tambahkan pada nomor dasar 926.6 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli teknologi kimia dari Kota Tenggarong 926.65983832 .
Tambahkan pada nomor dasar 926.6 dengan mengikuti angka 6 dalam 660 - 669 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli metalurgi dari Indonesia 926.69598 , biografi ahli metalurgi dari Ambon 926.695985222 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.7598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.7598',
            'Biografi Ahli Manufaktur dan Ahli Perpabrikan dari Indonesia',
            NULL,
            '926.7598 Biografi Ahli Manufaktur dan Ahli Perpabrikan dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 926.7 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli manufaktur dari Surabaya 926.75982861 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.7 dengan mengikuti angka 6 dalam 670 - 679 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli tekstil dari Indonesia 926.77598 , biografi ahli tekstil dari Kota Solo 926.775982691 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":22,"raw_title":"926.7598 Biografi Ahli Manufaktur dan Ahli Perpabrikan dari Indonesia"}]'::jsonb,
            22,
            'Tambahkan pada nomor dasar 926.7 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli manufaktur dari Surabaya 926.75982861 .
Tambahkan pada nomor dasar 926.7 dengan mengikuti angka 6 dalam 670 - 679 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli tekstil dari Indonesia 926.77598 , biografi ahli tekstil dari Kota Solo 926.775982691 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.8598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.8598',
            'Biografi Ahli Produksi untuk Keperluan Khusus dari Indonesia',
            NULL,
            '926.8598 Biografi Ahli Produksi untuk Keperluan Khusus dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 926.8 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli produksi keperluan khusus dari Cilegon 926.85982333 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.8 dengan mengikuti angka 6 dalam 680 - 689 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi pandai besi dari Indonesia 926.82598 , biografi pandai besi dari Dompu 926.825986531 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":23,"raw_title":"926.8598 Biografi Ahli Produksi untuk Keperluan Khusus dari Indonesia"}]'::jsonb,
            23,
            'Tambahkan pada nomor dasar 926.8 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli produksi keperluan khusus dari Cilegon 926.85982333 .
Tambahkan pada nomor dasar 926.8 dengan mengikuti angka 6 dalam 680 - 689 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi pandai besi dari Indonesia 926.82598 , biografi pandai besi dari Dompu 926.825986531 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.9598',
            'Biografi Ahli Teknik Bangunan dari Indonesia',
            NULL,
            '926.9598 Biografi Ahli Teknik Bangunan dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 926.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli bangunan dari Pekanbaru 926.959814111 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.9 dengan mengikuti angka 6 dalam 690 - 699 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli ventilasi dari Indonesia 926.9792598 , biografi ahli ventilasi dari Nabire 926.97925988112 ."},{"type":"note","text":"Biografi Orang-orang dalam Bidang Seni dan Rekreasi"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":23,"raw_title":"926.9598 Biografi Ahli Teknik Bangunan dari Indonesia"}]'::jsonb,
            23,
            'Tambahkan pada nomor dasar 926.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli bangunan dari Pekanbaru 926.959814111 .
Tambahkan pada nomor dasar 926.9 dengan mengikuti angka 6 dalam 690 - 699 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli ventilasi dari Indonesia 926.9792598 , biografi ahli ventilasi dari Nabire 926.97925988112 .
Biografi Orang-orang dalam Bidang Seni dan Rekreasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.76',
            'Biografi Ahli Seni Komputer',
            NULL,
            '927.76 Biografi Ahli Seni Komputer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 776.092 ahli seni komputer."},{"type":"note","text":"Tambahkan pada nomor dasar 927.76 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli seni komputer dari Massachusetts 927.76744 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":27,"raw_title":"927.76 Biografi Ahli Seni Komputer"}]'::jsonb,
            27,
            'Nomor opsional: 776.092 ahli seni komputer.
Tambahkan pada nomor dasar 927.76 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli seni komputer dari Massachusetts 927.76744 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.77',
            'Biografi Ahli Sinematografi, Sineas, dan Videografi',
            NULL,
            '927.77 Biografi Ahli Sinematografi, Sineas, dan Videografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 777.092 biografi ahli sinematografi dan videografi."},{"type":"note","text":"Biografi sinematografer dan videografer, biografi sineas masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 927.77 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi sineas dari Hollywood Los Angeles 927.7779494 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":27,"raw_title":"927.77 Biografi Ahli Sinematografi, Sineas, dan Videografi"}]'::jsonb,
            27,
            'Nomor opsional: 777.092 biografi ahli sinematografi dan videografi.
Biografi sinematografer dan videografer, biografi sineas masuk ke kelas ini.
Tambahkan pada nomor dasar 927.77 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi sineas dari Hollywood Los Angeles 927.7779494 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.96',
            '(bukan 927.796), biografi pemain dan pelatih basket 927.96323 (bukan 927.796323), biografi pemain dan pelatih sepak bola',
            NULL,
            '927.96 (bukan 927.796), biografi pemain dan pelatih basket 927.96323 (bukan 927.796323), biografi pemain dan pelatih sepak bola',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":28,"raw_title":"927.96 (bukan 927.796), biografi pemain dan pelatih basket 927.96323 (bukan 927.796323), biografi pemain dan pelatih sepak bola"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.1598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.1598',
            'Biografi Ahli Arsitektur Perkotaan dan Pertamanan dari Indonesia',
            NULL,
            '927.1598 Biografi Ahli Arsitektur Perkotaan dan Pertamanan dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi ahli arsitektur perkotaan dari Indonesia, biografi ahli pertamanan dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga biografi ahli tata kota dari Indonesia."},{"type":"note","text":"Tambahkan pada nomor dasar 927.1 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli arsitektur perkotaan dan pertamanan dari Cimahi 927.15982434 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":24,"raw_title":"927.1598 Biografi Ahli Arsitektur Perkotaan dan Pertamanan dari Indonesia"}]'::jsonb,
            24,
            'Biografi ahli arsitektur perkotaan dari Indonesia, biografi ahli pertamanan dari Indonesia masuk ke kelas ini.
Begitu juga biografi ahli tata kota dari Indonesia.
Tambahkan pada nomor dasar 927.1 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli arsitektur perkotaan dan pertamanan dari Cimahi 927.15982434 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.2598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.2598',
            'Biografi Arsitek dan Ahli Arsitektur dari Indonesia',
            NULL,
            '927.2598 Biografi Arsitek dan Ahli Arsitektur dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 927.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi arsitek dari Deli Serdang 927.25981212 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":25,"raw_title":"927.2598 Biografi Arsitek dan Ahli Arsitektur dari Indonesia"}]'::jsonb,
            25,
            'Tambahkan pada nomor dasar 927.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi arsitek dari Deli Serdang 927.25981212 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.3598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.3598',
            'Biografi Ahli Seni Patung dan Seni Plastik dari Indonesia',
            NULL,
            '927.3598 Biografi Ahli Seni Patung dan Seni Plastik dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi pematung dari Indonesia, biografi pemahat dari Indonesia, biografi perupa dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 927.3 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi pematung dari Buleleng 927.35986212 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":25,"raw_title":"927.3598 Biografi Ahli Seni Patung dan Seni Plastik dari Indonesia"}]'::jsonb,
            25,
            'Biografi pematung dari Indonesia, biografi pemahat dari Indonesia, biografi perupa dari Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 927.3 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi pematung dari Buleleng 927.35986212 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.4598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.4598',
            'Biografi Ahli Seni Grafika dan Seni Dekoratif dari Indonesia',
            NULL,
            '927.4598 Biografi Ahli Seni Grafika dan Seni Dekoratif dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi ahli seni grafika saja, biografi ahli seni dekoratif saja, atau untuk keduanya masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 927.4 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli seni grafika dan seni dekoratif dari Tulungagung 927.45982814 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":26,"raw_title":"927.4598 Biografi Ahli Seni Grafika dan Seni Dekoratif dari Indonesia"}]'::jsonb,
            26,
            'Biografi ahli seni grafika saja, biografi ahli seni dekoratif saja, atau untuk keduanya masuk ke kelas ini.
Tambahkan pada nomor dasar 927.4 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli seni grafika dan seni dekoratif dari Tulungagung 927.45982814 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.5598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.5598',
            'Biografi Pelukis dan Ahli Seni Lukis dari Indonesia',
            NULL,
            '927.5598 Biografi Pelukis dan Ahli Seni Lukis dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 927.5 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi pelukis dari Tabanan 927.55986222 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":26,"raw_title":"927.5598 Biografi Pelukis dan Ahli Seni Lukis dari Indonesia"}]'::jsonb,
            26,
            'Tambahkan pada nomor dasar 927.5 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi pelukis dari Tabanan 927.55986222 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.6598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.6598',
            'Biografi Ahli Percetakan dan Ahli Mencetak dari Indonesia',
            NULL,
            '927.6598 Biografi Ahli Percetakan dan Ahli Mencetak dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 927.6 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi biografi ahli percetakan dari Kendari 927.65984831 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":26,"raw_title":"927.6598 Biografi Ahli Percetakan dan Ahli Mencetak dari Indonesia"}]'::jsonb,
            26,
            'Tambahkan pada nomor dasar 927.6 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi biografi ahli percetakan dari Kendari 927.65984831 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.7598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.7598',
            'Biografi Ahli Fotografi dan Fotografer dari Indonesia',
            NULL,
            '927.7598 Biografi Ahli Fotografi dan Fotografer dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi fotografer dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 927.7 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi fotografer dari Banjarnegara 927.75982635 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":27,"raw_title":"927.7598 Biografi Ahli Fotografi dan Fotografer dari Indonesia"}]'::jsonb,
            27,
            'Biografi fotografer dari Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 927.7 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi fotografer dari Banjarnegara 927.75982635 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.8598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.8598',
            'Biografi Musisi, Ahli Musik, dan Komposer dari Indonesia',
            NULL,
            '927.8598 Biografi Musisi, Ahli Musik, dan Komposer dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 927.8 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi musikus dari Kota Solo 927.85982691 ."},{"type":"note","text":"Tambahkan pada nomor dasar 927.8 dengan mengikuti angka 7 dalam 780 - 789 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi pemusik Rock dari Kota Bima 927.81665986532 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":28,"raw_title":"927.8598 Biografi Musisi, Ahli Musik, dan Komposer dari Indonesia"}]'::jsonb,
            28,
            'Tambahkan pada nomor dasar 927.8 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi musikus dari Kota Solo 927.85982691 .
Tambahkan pada nomor dasar 927.8 dengan mengikuti angka 7 dalam 780 - 789 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi pemusik Rock dari Kota Bima 927.81665986532 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.9598',
            'Biografi Tokoh Kegiatan Rekreasional dan Seni Pertunjukan dari Indonesia',
            NULL,
            '927.9598 Biografi Tokoh Kegiatan Rekreasional dan Seni Pertunjukan dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 927.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi olahragawan dari Bontang 927.95983833 , biografi tokoh seni pertunjukan dari Indramayu 927.95982453 ."},{"type":"note","text":"Tambahkan pada nomor dasar 927.9 dengan mengikuti angka 7 dalam 790 - 799 ."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi pemain film dari Indonesia 927.9143598 , biografi pemain teater dan drama dari Indonesia 927.92598 , biografi atlet dari"},{"type":"note","text":"Indonesia 927.96598 , biografi pemain basket dari Indonesia 927.96323598 , biografi pemain sepak bola dari Indonesia 927.96334598 ,"},{"type":"note","text":"biografi pemain baseball dari Indonesia 927.96357598 ."},{"type":"note","text":"Biografi Ahli Sastra, Sejarah, Biografi, Genealogi"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":28,"raw_title":"927.9598 Biografi Tokoh Kegiatan Rekreasional dan Seni Pertunjukan dari Indonesia"}]'::jsonb,
            28,
            'Tambahkan pada nomor dasar 927.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi olahragawan dari Bontang 927.95983833 , biografi tokoh seni pertunjukan dari Indramayu 927.95982453 .
Tambahkan pada nomor dasar 927.9 dengan mengikuti angka 7 dalam 790 - 799 .
Tambahkan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi pemain film dari Indonesia 927.9143598 , biografi pemain teater dan drama dari Indonesia 927.92598 , biografi atlet dari
Indonesia 927.96598 , biografi pemain basket dari Indonesia 927.96323598 , biografi pemain sepak bola dari Indonesia 927.96334598 ,
biografi pemain baseball dari Indonesia 927.96357598 .
Biografi Ahli Sastra, Sejarah, Biografi, Genealogi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.76598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.76598',
            'Biografi Ahli Seni Komputer dari Indonesia',
            NULL,
            '927.76598 Biografi Ahli Seni Komputer dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.76' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 927.76 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ahli seni komputer dari Kota Kediri 927.765982826 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":27,"raw_title":"927.76598 Biografi Ahli Seni Komputer dari Indonesia"}]'::jsonb,
            27,
            'Tambahkan pada nomor dasar 927.76 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ahli seni komputer dari Kota Kediri 927.765982826 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.77598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.77598',
            'Biografi Ahli Sinematografi, Sineas, dan Videografi dari Indonesia',
            NULL,
            '927.77598 Biografi Ahli Sinematografi, Sineas, dan Videografi dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.77' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 927.77 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi sineas dari DKI Jakarta 927.7759822 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":27,"raw_title":"927.77598 Biografi Ahli Sinematografi, Sineas, dan Videografi dari Indonesia"}]'::jsonb,
            27,
            'Tambahkan pada nomor dasar 927.77 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi sineas dari DKI Jakarta 927.7759822 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.96334'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.96334',
            '(bukan 927.796334), biografi pemain dan pelatih baseball 927.96357 (bukan 927.796357).',
            NULL,
            '927.96334 (bukan 927.796334), biografi pemain dan pelatih baseball 927.96357 (bukan 927.796357).',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927.96' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":28,"raw_title":"927.96334 (bukan 927.796334), biografi pemain dan pelatih baseball 927.96357 (bukan 927.796357)."}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.42',
            'Nama Keluarga',
            NULL,
            '929.42 Nama Keluarga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":31,"raw_title":"929.42 Nama Keluarga"}]'::jsonb,
            31,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.44',
            'Nama Kecil, Nama Panggilan',
            NULL,
            '929.44 Nama Kecil, Nama Panggilan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Buku daftar kumpulan nama untuk bayi masuk ke kelas ini."},{"type":"note","text":"Begitu juga nickname."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":31,"raw_title":"929.44 Nama Kecil, Nama Panggilan"}]'::jsonb,
            31,
            'Buku daftar kumpulan nama untuk bayi masuk ke kelas ini.
Begitu juga nickname.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.72',
            'Kebangsawanan di Britania Raya dan Irlandia',
            NULL,
            '929.72 Kebangsawanan di Britania Raya dan Irlandia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Anggota Kerajaan Inggris masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":32,"raw_title":"929.72 Kebangsawanan di Britania Raya dan Irlandia"}]'::jsonb,
            32,
            'Anggota Kerajaan Inggris masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.92',
            'Bendera dan Banner',
            NULL,
            '929.92 Bendera dan Banner',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Bendera negara, bendera nasional, bendera kebangsaan masuk ke kelas ini."},{"type":"note","text":"Begitu juga bendera kapal."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":32,"raw_title":"929.92 Bendera dan Banner"}]'::jsonb,
            32,
            'Bendera negara, bendera nasional, bendera kebangsaan masuk ke kelas ini.
Begitu juga bendera kapal.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.97',
            'Nama, Onomastik',
            NULL,
            '929.97 Nama, Onomastik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Onomastik: ilmu yang mempelajari tentang sejarah dan keaslian nama-nama."},{"type":"note","text":"Karya interdisipliner tentang nama masuk ke kelas ini."},{"type":"note","text":"Begitu juga nama rumah, nama kapal, nama hewan peliharaan."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":33,"raw_title":"929.97 Nama, Onomastik"}]'::jsonb,
            33,
            'Onomastik: ilmu yang mempelajari tentang sejarah dan keaslian nama-nama.
Karya interdisipliner tentang nama masuk ke kelas ini.
Begitu juga nama rumah, nama kapal, nama hewan peliharaan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.3598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.3598',
            'Sensus Penduduk di Indonesia',
            NULL,
            '929.3598 Sensus Penduduk di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 929.3 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: sensus penduduk di Polewali Mandar 929.35984632 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":31,"raw_title":"929.3598 Sensus Penduduk di Indonesia"}]'::jsonb,
            31,
            'Tambahkan pada nomor dasar 929.3 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: sensus penduduk di Polewali Mandar 929.35984632 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.81598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.81598',
            'Medali, Tanda Jasa, Anugerah, dan Penghargaan di Indonesia',
            NULL,
            '929.81598 Medali, Tanda Jasa, Anugerah, dan Penghargaan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 929.81 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: medali, lencana, dan tanda jasa di Kalimantan Utara 929.8159839 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":32,"raw_title":"929.81598 Medali, Tanda Jasa, Anugerah, dan Penghargaan di Indonesia"}]'::jsonb,
            32,
            'Tambahkan pada nomor dasar 929.81 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: medali, lencana, dan tanda jasa di Kalimantan Utara 929.8159839 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.609598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.609598',
            'Ilmu tentang Lambang dan Mahkota Indonesia',
            NULL,
            '929.609598 Ilmu tentang Lambang dan Mahkota Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Lambang negara Indonesia, lambang kebangsaan Indonesia masuk ke kelas ini."},{"type":"note","text":"Burung Garuda masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":31,"raw_title":"929.609598 Ilmu tentang Lambang dan Mahkota Indonesia"}]'::jsonb,
            31,
            'Lambang negara Indonesia, lambang kebangsaan Indonesia masuk ke kelas ini.
Burung Garuda masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.9209598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.9209598',
            'Bendera dan Banner Indonesia',
            NULL,
            '929.9209598 Bendera dan Banner Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Bendera negara, bendera nasional, bendera kebangsaan Indonesia masuk ke kelas ini."},{"type":"note","text":"Sang Saka Merah Putih masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":33,"raw_title":"929.9209598 Bendera dan Banner Indonesia"}]'::jsonb,
            33,
            'Bendera negara, bendera nasional, bendera kebangsaan Indonesia masuk ke kelas ini.
Sang Saka Merah Putih masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.10720598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.10720598',
            'Riset Penelitian Genealogi di Indonesia',
            NULL,
            '929.10720598 Riset Penelitian Genealogi di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 929.10720 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: riset genealogi di Riau 929.10720598141 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":30,"raw_title":"929.10720598 Riset Penelitian Genealogi di Indonesia"}]'::jsonb,
            30,
            'Tambahkan pada nomor dasar 929.10720 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: riset genealogi di Riau 929.10720598141 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.124',
            'Zaman Paleolitikum Awal, Zaman Eolitikum',
            NULL,
            '930.124 Zaman Paleolitikum Awal, Zaman Eolitikum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Zaman Acheulian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":3,"raw_title":"930.124 Zaman Paleolitikum Awal, Zaman Eolitikum"}]'::jsonb,
            3,
            'Zaman Acheulian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.126'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.126',
            'Zaman Paleolitikum Tengah',
            NULL,
            '930.126 Zaman Paleolitikum Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Zaman Mousterian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":3,"raw_title":"930.126 Zaman Paleolitikum Tengah"}]'::jsonb,
            3,
            'Zaman Mousterian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.128'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.128',
            'Zaman Paleolitikum Akhir',
            NULL,
            '930.128 Zaman Paleolitikum Akhir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Zaman Aurignacian, Solutrean masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":3,"raw_title":"930.128 Zaman Paleolitikum Akhir"}]'::jsonb,
            3,
            'Zaman Aurignacian, Solutrean masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.1028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.1028',
            'Teknik Arkeologi, Prosedur Arkeologi',
            NULL,
            '930.1028 Teknik Arkeologi, Prosedur Arkeologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.102' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Alat-alat, perlengkapan, dan bahan-bahan arkeologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":2,"raw_title":"930.1028 Teknik Arkeologi, Prosedur Arkeologi"}]'::jsonb,
            2,
            'Alat-alat, perlengkapan, dan bahan-bahan arkeologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.1072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.1072',
            'Riset Penelitian Arkeologi',
            NULL,
            '930.1072 Riset Penelitian Arkeologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.107' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":2,"raw_title":"930.1072 Riset Penelitian Arkeologi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.1092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.1092',
            'Ahli Arkeologi, Arkeolog',
            NULL,
            '930.1092 Ahli Arkeologi, Arkeolog',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.109' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":3,"raw_title":"930.1092 Ahli Arkeologi, Arkeolog"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.10282'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.10282',
            'Pencarian Arkeologi',
            NULL,
            '930.10282 Pencarian Arkeologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.1028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":2,"raw_title":"930.10282 Pencarian Arkeologi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.10283'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.10283',
            'Ekskavasi Arkeologi',
            NULL,
            '930.10283 Ekskavasi Arkeologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.1028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Penggalian arkeologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":2,"raw_title":"930.10283 Ekskavasi Arkeologi"}]'::jsonb,
            2,
            'Penggalian arkeologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.10285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.10285',
            'Interpretasi Arkeologi, Penafsiran Arkeologi',
            NULL,
            '930.10285 Interpretasi Arkeologi, Penafsiran Arkeologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.1028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":2,"raw_title":"930.10285 Interpretasi Arkeologi, Penafsiran Arkeologi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.102804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.102804',
            'Arkeologi Bawah Air',
            NULL,
            '930.102804 Arkeologi Bawah Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.1028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":2,"raw_title":"930.102804 Arkeologi Bawah Air"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '932.011'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '932.011',
            'Sejarah Mesir Zaman Prasejarah sampai Tahun 3100 SM',
            NULL,
            '932.011 Sejarah Mesir Zaman Prasejarah sampai Tahun 3100 SM',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '932.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":4,"raw_title":"932.011 Sejarah Mesir Zaman Prasejarah sampai Tahun 3100 SM"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '932.012'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '932.012',
            'Sejarah Mesir Kuno Periode Kerajaan Tua, Tahun 3100 - 2052 SM',
            NULL,
            '932.012 Sejarah Mesir Kuno Periode Kerajaan Tua, Tahun 3100 - 2052 SM',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '932.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Mesir kuno periode Dinasti Firaun ke-1 - 11 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":4,"raw_title":"932.012 Sejarah Mesir Kuno Periode Kerajaan Tua, Tahun 3100 - 2052 SM"}]'::jsonb,
            4,
            'Sejarah Mesir kuno periode Dinasti Firaun ke-1 - 11 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '932.013'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '932.013',
            'Sejarah Mesir Kuno Periode Kerajaan Tengah, Tahun 2052 - 1570 SM',
            NULL,
            '932.013 Sejarah Mesir Kuno Periode Kerajaan Tengah, Tahun 2052 - 1570 SM',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '932.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Mesir kuno periode Dinasti Firaun ke-12 - 17 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":4,"raw_title":"932.013 Sejarah Mesir Kuno Periode Kerajaan Tengah, Tahun 2052 - 1570 SM"}]'::jsonb,
            4,
            'Sejarah Mesir kuno periode Dinasti Firaun ke-12 - 17 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '932.014'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '932.014',
            'Sejarah Mesir Kuno Periode Kerajaan Baru, Tahun 1570 - 1075 SM',
            NULL,
            '932.014 Sejarah Mesir Kuno Periode Kerajaan Baru, Tahun 1570 - 1075 SM',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '932.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Mesir kuno periode Dinasti Firaun ke-18 - 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":5,"raw_title":"932.014 Sejarah Mesir Kuno Periode Kerajaan Baru, Tahun 1570 - 1075 SM"}]'::jsonb,
            5,
            'Sejarah Mesir kuno periode Dinasti Firaun ke-18 - 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '934.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '934.91',
            'Sejarah Pakistan Kuno sampai Tahun 647 M',
            NULL,
            '934.91 Sejarah Pakistan Kuno sampai Tahun 647 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '934.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":7,"raw_title":"934.91 Sejarah Pakistan Kuno sampai Tahun 647 M"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '934.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '934.92',
            'Sejarah Bangladesh Kuno sampai Tahun 647 M',
            NULL,
            '934.92 Sejarah Bangladesh Kuno sampai Tahun 647 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '934.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":7,"raw_title":"934.92 Sejarah Bangladesh Kuno sampai Tahun 647 M"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '935.062'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '935.062',
            'Sejarah Mesopotamia Periode Kerajaan Seleucid Tahun 332 - 250 SM',
            NULL,
            '935.062 Sejarah Mesopotamia Periode Kerajaan Seleucid Tahun 332 - 250 SM',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '935.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":8,"raw_title":"935.062 Sejarah Mesopotamia Periode Kerajaan Seleucid Tahun 332 - 250 SM"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '935.064'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '935.064',
            'Sejarah Mesopotamia Periode Kerajaan Parthia Tahun 250 SM - 226 M',
            NULL,
            '935.064 Sejarah Mesopotamia Periode Kerajaan Parthia Tahun 250 SM - 226 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '935.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":8,"raw_title":"935.064 Sejarah Mesopotamia Periode Kerajaan Parthia Tahun 250 SM - 226 M"},{"file":"Kelas 930-939.pdf","page":8,"raw_title":"935.064 Sejarah Mesopotamia Periode Kerajaan Sassania Tahun 226 - 637 M Kerajaan Sassanid, periode Kisra masuk ke kelas ini."}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '935.501'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '935.501',
            'Sejarah Awal Babilonia sampai Tahun 1900 SM',
            NULL,
            '935.501 Sejarah Awal Babilonia sampai Tahun 1900 SM',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '935.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Babilonia periode Akkadia, Sumeria, dan Ur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":8,"raw_title":"935.501 Sejarah Awal Babilonia sampai Tahun 1900 SM"}]'::jsonb,
            8,
            'Sejarah Babilonia periode Akkadia, Sumeria, dan Ur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '935.502'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '935.502',
            'Sejarah Babilonia Periode Raja Hammurabi, Tahun 1792 - 1750 SM',
            NULL,
            '935.502 Sejarah Babilonia Periode Raja Hammurabi, Tahun 1792 - 1750 SM',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '935.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":8,"raw_title":"935.502 Sejarah Babilonia Periode Raja Hammurabi, Tahun 1792 - 1750 SM"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.11',
            'Sejarah Skotlandia Kuno sampai Tahun 410 M',
            NULL,
            '936.11 Sejarah Skotlandia Kuno sampai Tahun 410 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":9,"raw_title":"936.11 Sejarah Skotlandia Kuno sampai Tahun 410 M"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.15',
            'Sejarah Irlandia Kuno sampai Tahun 433 M',
            NULL,
            '936.15 Sejarah Irlandia Kuno sampai Tahun 433 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":9,"raw_title":"936.15 Sejarah Irlandia Kuno sampai Tahun 433 M"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.16',
            'Sejarah Irlandia Utara Kuno sampai Tahun 433 M',
            NULL,
            '936.16 Sejarah Irlandia Utara Kuno sampai Tahun 433 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":9,"raw_title":"936.16 Sejarah Irlandia Utara Kuno sampai Tahun 433 M"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.17',
            'Sejarah Republik Irlandia Kuno sampai Tahun 433 M',
            NULL,
            '936.17 Sejarah Republik Irlandia Kuno sampai Tahun 433 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":9,"raw_title":"936.17 Sejarah Republik Irlandia Kuno sampai Tahun 433 M"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.18',
            'Sejarah Leinster Kuno sampai Tahun 433 M',
            NULL,
            '936.18 Sejarah Leinster Kuno sampai Tahun 433 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":9,"raw_title":"936.18 Sejarah Leinster Kuno sampai Tahun 433 M"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.19',
            'Sejarah Munster Kuno sampai Tahun 433 M',
            NULL,
            '936.19 Sejarah Munster Kuno sampai Tahun 433 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":9,"raw_title":"936.19 Sejarah Munster Kuno sampai Tahun 433 M"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.36',
            'Sejarah Austria Kuno sampai Tahun 476 M',
            NULL,
            '936.36 Sejarah Austria Kuno sampai Tahun 476 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Noricum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":9,"raw_title":"936.36 Sejarah Austria Kuno sampai Tahun 476 M"}]'::jsonb,
            9,
            'Noricum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.39',
            'Sejarah Pannonia',
            NULL,
            '936.39 Sejarah Pannonia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Hungaria sampai tahun 640 M masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":9,"raw_title":"936.39 Sejarah Pannonia"}]'::jsonb,
            9,
            'Sejarah Hungaria sampai tahun 640 M masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.69',
            'Sejarah Portugal Kuno sampai Tahun 415 M',
            NULL,
            '936.69 Sejarah Portugal Kuno sampai Tahun 415 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":10,"raw_title":"936.69 Sejarah Portugal Kuno sampai Tahun 415 M"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.81',
            'Sejarah Norwegia Kuno sampai Tahun 481 M',
            NULL,
            '936.81 Sejarah Norwegia Kuno sampai Tahun 481 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":10,"raw_title":"936.81 Sejarah Norwegia Kuno sampai Tahun 481 M"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.85',
            'Sejarah Swedia Kuno sampai Tahun 481 M',
            NULL,
            '936.85 Sejarah Swedia Kuno sampai Tahun 481 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":10,"raw_title":"936.85 Sejarah Swedia Kuno sampai Tahun 481 M"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.89',
            'Sejarah Denmark Kuno sampai Tahun 481 M',
            NULL,
            '936.89 Sejarah Denmark Kuno sampai Tahun 481 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":10,"raw_title":"936.89 Sejarah Denmark Kuno sampai Tahun 481 M"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.935'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.935',
            'Sejarah Luksemburg Kuno sampai Tahun 486 M',
            NULL,
            '936.935 Sejarah Luksemburg Kuno sampai Tahun 486 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":10,"raw_title":"936.935 Sejarah Luksemburg Kuno sampai Tahun 486 M"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.3648'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.3648',
            'Sejarah Leichtenstein Kuno sampai Tahun 476 M',
            NULL,
            '936.3648 Sejarah Leichtenstein Kuno sampai Tahun 476 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":9,"raw_title":"936.3648 Sejarah Leichtenstein Kuno sampai Tahun 476 M"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '937.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '937.99',
            'Sejarah Korsika Kuno sampai Tahun 453 M',
            NULL,
            '937.99 Sejarah Korsika Kuno sampai Tahun 453 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '937.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":11,"raw_title":"937.99 Sejarah Korsika Kuno sampai Tahun 453 M"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.43',
            'Sejarah Syria Kuno sampai Tahun 640 M',
            NULL,
            '939.43 Sejarah Syria Kuno sampai Tahun 640 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":13,"raw_title":"939.43 Sejarah Syria Kuno sampai Tahun 640 M"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.44',
            'Sejarah Lebanon Kuno sampai Tahun 640 M',
            NULL,
            '939.44 Sejarah Lebanon Kuno sampai Tahun 640 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Phoenicia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":13,"raw_title":"939.44 Sejarah Lebanon Kuno sampai Tahun 640 M"}]'::jsonb,
            13,
            'Sejarah Phoenicia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.46',
            'Sejarah Moab dan Edom',
            NULL,
            '939.46 Sejarah Moab dan Edom',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":13,"raw_title":"939.46 Sejarah Moab dan Edom"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.48',
            'Sejarah Semenanjung Sinai sampai Tahun 622 M',
            NULL,
            '939.48 Sejarah Semenanjung Sinai sampai Tahun 622 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Petra masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":13,"raw_title":"939.48 Sejarah Semenanjung Sinai sampai Tahun 622 M"}]'::jsonb,
            13,
            'Sejarah Petra masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.49',
            'Sejarah Semenanjung Arabia sampai Tahun 622 M',
            NULL,
            '939.49 Sejarah Semenanjung Arabia sampai Tahun 622 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":13,"raw_title":"939.49 Sejarah Semenanjung Arabia sampai Tahun 622 M"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.51',
            'Sejarah Scythia',
            NULL,
            '939.51 Sejarah Scythia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":13,"raw_title":"939.51 Sejarah Scythia"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.52',
            'Sejarah Sarmatia',
            NULL,
            '939.52 Sejarah Sarmatia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":13,"raw_title":"939.52 Sejarah Sarmatia"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.53',
            'Sejarah Kaukasia Kuno',
            NULL,
            '939.53 Sejarah Kaukasia Kuno',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":13,"raw_title":"939.53 Sejarah Kaukasia Kuno"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.55',
            'Sejarah Armenia Kuno',
            NULL,
            '939.55 Sejarah Armenia Kuno',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":14,"raw_title":"939.55 Sejarah Armenia Kuno"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.71',
            'Sejarah Mauritania Kuno',
            NULL,
            '939.71 Sejarah Mauritania Kuno',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":14,"raw_title":"939.71 Sejarah Mauritania Kuno"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.72',
            'Sejarah Numidia Kuno',
            NULL,
            '939.72 Sejarah Numidia Kuno',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":14,"raw_title":"939.72 Sejarah Numidia Kuno"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.73',
            'Sejarah Kartago',
            NULL,
            '939.73 Sejarah Kartago',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Tunisia kuno sampai tahun 647 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":14,"raw_title":"939.73 Sejarah Kartago"}]'::jsonb,
            14,
            'Sejarah Tunisia kuno sampai tahun 647 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.74',
            'Sejarah Tripolis',
            NULL,
            '939.74 Sejarah Tripolis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Libya kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":14,"raw_title":"939.74 Sejarah Tripolis"}]'::jsonb,
            14,
            'Sejarah Libya kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.75',
            'Sejarah Cyrenaica',
            NULL,
            '939.75 Sejarah Cyrenaica',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":14,"raw_title":"939.75 Sejarah Cyrenaica"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.76',
            'Sejarah Marmarica',
            NULL,
            '939.76 Sejarah Marmarica',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":15,"raw_title":"939.76 Sejarah Marmarica"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.77',
            'Sejarah Gaetulia',
            NULL,
            '939.77 Sejarah Gaetulia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":15,"raw_title":"939.77 Sejarah Gaetulia"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.78',
            'Sejarah Nubia',
            NULL,
            '939.78 Sejarah Nubia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Ethiopia kuno sampai tahun 500 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":15,"raw_title":"939.78 Sejarah Nubia"}]'::jsonb,
            15,
            'Sejarah Ethiopia kuno sampai tahun 500 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.87',
            'Sejarah Serbia, Kroasia, Slovenia, Bosnia Herzegovina, Montenegro, Macedonia Kuno sampai Tahun 640 M',
            NULL,
            '939.87 Sejarah Serbia, Kroasia, Slovenia, Bosnia Herzegovina, Montenegro, Macedonia Kuno sampai Tahun 640 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":15,"raw_title":"939.87 Sejarah Serbia, Kroasia, Slovenia, Bosnia Herzegovina, Montenegro, Macedonia Kuno sampai Tahun 640 M"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.88',
            'Sejarah Dacia, Sejarah Rumania Kuno sampai Tahun 640 M',
            NULL,
            '939.88 Sejarah Dacia, Sejarah Rumania Kuno sampai Tahun 640 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Moldova kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":15,"raw_title":"939.88 Sejarah Dacia, Sejarah Rumania Kuno sampai Tahun 640 M"}]'::jsonb,
            15,
            'Sejarah Moldova kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.89',
            'Sejarah Bulgaria Kuno sampai Tahun 640 M',
            NULL,
            '939.89 Sejarah Bulgaria Kuno sampai Tahun 640 M',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":15,"raw_title":"939.89 Sejarah Bulgaria Kuno sampai Tahun 640 M"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.534'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.534',
            'Sejarah Albania Kuno',
            NULL,
            '939.534 Sejarah Albania Kuno',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":13,"raw_title":"939.534 Sejarah Albania Kuno"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.536'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.536',
            'Sejarah Georgia Kuno',
            NULL,
            '939.536 Sejarah Georgia Kuno',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":14,"raw_title":"939.536 Sejarah Georgia Kuno"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.538'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.538',
            'Sejarah Colchis Kuno',
            NULL,
            '939.538 Sejarah Colchis Kuno',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":14,"raw_title":"939.538 Sejarah Colchis Kuno"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.712'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.712',
            'Sejarah Maroko Kuno sampai Tahun 647',
            NULL,
            '939.712 Sejarah Maroko Kuno sampai Tahun 647',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":14,"raw_title":"939.712 Sejarah Maroko Kuno sampai Tahun 647"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.714'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.714',
            'Sejarah Aljazair Kuno sampai Tahun 647',
            NULL,
            '939.714 Sejarah Aljazair Kuno sampai Tahun 647',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":14,"raw_title":"939.714 Sejarah Aljazair Kuno sampai Tahun 647"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.192'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.192',
            'Sejarah Eropa Modern Periode Wabah Kematian Besar',
            NULL,
            '940.192 Sejarah Eropa Modern Periode Wabah Kematian Besar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.19' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":2,"raw_title":"940.192 Sejarah Eropa Modern Periode Wabah Kematian Besar"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.426'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.426',
            'Perang Gallipoli Tahun 1915',
            NULL,
            '940.426 Perang Gallipoli Tahun 1915',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.42' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":4,"raw_title":"940.426 Perang Gallipoli Tahun 1915"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.532'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.532',
            'Sejarah Diplomasi pada Perang Dunia II',
            NULL,
            '940.532 Sejarah Diplomasi pada Perang Dunia II',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Blok Sekutu, Blok Sentral, dan negara-negara netral pada Perang Dunia II masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":5,"raw_title":"940.532 Sejarah Diplomasi pada Perang Dunia II"}]'::jsonb,
            5,
            'Blok Sekutu, Blok Sentral, dan negara-negara netral pada Perang Dunia II masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.541'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.541',
            'Operasi dan Unit pada Perang Dunia II',
            NULL,
            '940.541 Operasi dan Unit pada Perang Dunia II',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Operasi militer pada Perang Dunia II masuk ke kelas ini."},{"type":"note","text":"Begitu juga operasi darat dan pertempuran darat pada Perang Dunia II."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":5,"raw_title":"940.541 Operasi dan Unit pada Perang Dunia II"}]'::jsonb,
            5,
            'Operasi militer pada Perang Dunia II masuk ke kelas ini.
Begitu juga operasi darat dan pertempuran darat pada Perang Dunia II.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.542'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.542',
            'Pertempuran Darat pada Perang Dunia II',
            NULL,
            '940.542 Pertempuran Darat pada Perang Dunia II',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":5,"raw_title":"940.542 Pertempuran Darat pada Perang Dunia II"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.544'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.544',
            'Operasi Udara pada Perang Dunia II',
            NULL,
            '940.544 Operasi Udara pada Perang Dunia II',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Pertempuran udara dan pertahanan anti serangan udara pada Perang Dunia II masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk operasi laut saja; kelaskan di 940.545 ."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":6,"raw_title":"940.544 Operasi Udara pada Perang Dunia II"}]'::jsonb,
            6,
            'Pertempuran udara dan pertahanan anti serangan udara pada Perang Dunia II masuk ke kelas ini.
Jangan digunakan untuk operasi laut saja; kelaskan di 940.545 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.545'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.545',
            'Operasi Laut pada Perang Dunia II',
            NULL,
            '940.545 Operasi Laut pada Perang Dunia II',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Pertempuran laut pada Perang Dunia II masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":7,"raw_title":"940.545 Operasi Laut pada Perang Dunia II"}]'::jsonb,
            7,
            'Pertempuran laut pada Perang Dunia II masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.5318'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.5318',
            'Holocaust, Holokaus',
            NULL,
            '940.5318 Holocaust, Holokaus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Holocaust: pembantaian sistematis terhadap orang-orang Yahudi oleh rezim Nazi-Jerman."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":5,"raw_title":"940.5318 Holocaust, Holokaus"}]'::jsonb,
            5,
            'Holocaust: pembantaian sistematis terhadap orang-orang Yahudi oleh rezim Nazi-Jerman.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.5401'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.5401',
            'Strategi pada Perang Dunia II',
            NULL,
            '940.5401 Strategi pada Perang Dunia II',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":5,"raw_title":"940.5401 Strategi pada Perang Dunia II"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.5402'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.5402',
            'Mobilisasi pada Perang Dunia II',
            NULL,
            '940.5402 Mobilisasi pada Perang Dunia II',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":5,"raw_title":"940.5402 Mobilisasi pada Perang Dunia II"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.5421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.5421',
            'Medan Perang Dunia II di Eropa',
            NULL,
            '940.5421 Medan Perang Dunia II di Eropa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Tambahkan pada nomor dasar 940.5421 dengan mengikuti angka 4 notasi 41 - 49 dari Tabel 2 ."},{"type":"example","text":"Contoh: pertempuran di Prancis 940.54214 (bukan 940.542144)."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":5,"raw_title":"940.5421 Medan Perang Dunia II di Eropa"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 940.5421 dengan mengikuti angka 4 notasi 41 - 49 dari Tabel 2 .
Contoh: pertempuran di Prancis 940.54214 (bukan 940.542144).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.5423'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.5423',
            'Medan Perang Dunia II di Afrika',
            NULL,
            '940.5423 Medan Perang Dunia II di Afrika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Tambahkan pada nomor dasar 940.5423 dengan mengikuti angka 6 notasi 61 - 69 dari Tabel 2 ."},{"type":"example","text":"Contoh: pertempuran di Afrika Utara 940.54231 (bukan 940.542361)."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":6,"raw_title":"940.5423 Medan Perang Dunia II di Afrika"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 940.5423 dengan mengikuti angka 6 notasi 61 - 69 dari Tabel 2 .
Contoh: pertempuran di Afrika Utara 940.54231 (bukan 940.542361).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.5424'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.5424',
            'Medan Perang Dunia II di Timur Tengah',
            NULL,
            '940.5424 Medan Perang Dunia II di Timur Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":6,"raw_title":"940.5424 Medan Perang Dunia II di Timur Tengah"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.5426'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.5426',
            'Medan Perang Dunia II di Kawasan Pasifik',
            NULL,
            '940.5426 Medan Perang Dunia II di Kawasan Pasifik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Tambahkan pada nomor dasar 940.5426 dengan mengikuti angka 9 notasi 93 - 96 dari Tabel 2 ."},{"type":"example","text":"Contoh: pertempuran di Australia 940.54264 (bukan 940.542694)."},{"type":"exclusion_note","text":"Jangan digunakan untuk Perang Pasifik negara-negara Amerika Selatan; kelaskan di 983.0616 ."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":6,"raw_title":"940.5426 Medan Perang Dunia II di Kawasan Pasifik"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 940.5426 dengan mengikuti angka 9 notasi 93 - 96 dari Tabel 2 .
Contoh: pertempuran di Australia 940.54264 (bukan 940.542694).
Jangan digunakan untuk Perang Pasifik negara-negara Amerika Selatan; kelaskan di 983.0616 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.5472'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.5472',
            'Tawanan pada Perang Dunia II',
            NULL,
            '940.5472 Tawanan pada Perang Dunia II',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":7,"raw_title":"940.5472 Tawanan pada Perang Dunia II"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.5475'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.5475',
            'Layanan Medis dan Layanan Sosial pada Perang Dunia II',
            NULL,
            '940.5475 Layanan Medis dan Layanan Sosial pada Perang Dunia II',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":7,"raw_title":"940.5475 Layanan Medis dan Layanan Sosial pada Perang Dunia II"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.5488'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.5488',
            'Propaganda Perang Dunia II',
            NULL,
            '940.5488 Propaganda Perang Dunia II',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":7,"raw_title":"940.5488 Propaganda Perang Dunia II"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.53141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.53141',
            'Konferensi dan Pakta Perjanjian pada Perang Dunia II',
            NULL,
            '940.53141 Konferensi dan Pakta Perjanjian pada Perang Dunia II',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":4,"raw_title":"940.53141 Konferensi dan Pakta Perjanjian pada Perang Dunia II"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.54259'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.54259',
            'Medan Perang Dunia II di Asia Tenggara',
            NULL,
            '940.54259 Medan Perang Dunia II di Asia Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Tambahkan pada nomor dasar 940.54259 dengan mengikuti angka 59 notasi 591 - 599 dari Tabel 2 ."},{"type":"example","text":"Contoh: pertempuran di Filipina 940.542599 (bukan 940.5425599)."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":6,"raw_title":"940.54259 Medan Perang Dunia II di Asia Tenggara"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 940.54259 dengan mengikuti angka 59 notasi 591 - 599 dari Tabel 2 .
Contoh: pertempuran di Filipina 940.542599 (bukan 940.5425599).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.54292'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.54292',
            'Perang Atlantik Tahun 1939 - 1945',
            NULL,
            '940.54292 Perang Atlantik Tahun 1939 - 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":6,"raw_title":"940.54292 Perang Atlantik Tahun 1939 - 1945"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.542598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.542598',
            'Medan Perang Dunia II di Indonesia',
            NULL,
            '940.542598 Medan Perang Dunia II di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.54259' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":6,"raw_title":"940.542598 Medan Perang Dunia II di Indonesia"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.5421421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.5421421',
            'Invansi Normandia Tahun 1944',
            NULL,
            '940.5421421 Invansi Normandia Tahun 1944',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.5421' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"The D-Day masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":5,"raw_title":"940.5421421 Invansi Normandia Tahun 1944"}]'::jsonb,
            5,
            'The D-Day masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.5426693'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.5426693',
            'Serangan ke Pearl Harbor',
            NULL,
            '940.5426693 Serangan ke Pearl Harbor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.5426' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":6,"raw_title":"940.5426693 Serangan ke Pearl Harbor"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.54213155'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.54213155',
            'Perang Berlin Tahun 1945',
            NULL,
            '940.54213155 Perang Berlin Tahun 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.5421' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":5,"raw_title":"940.54213155 Perang Berlin Tahun 1945"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '941.102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '941.102',
            'Perang Bannockburn Tahun 1314',
            NULL,
            '941.102 Perang Bannockburn Tahun 1314',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '941.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":7,"raw_title":"941.102 Perang Bannockburn Tahun 1314"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '941.106'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '941.106',
            'Sejarah Skotlandia Periode Bergabung dengan Inggris mulai Tahun 1603',
            NULL,
            '941.106 Sejarah Skotlandia Periode Bergabung dengan Inggris mulai Tahun 1603',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '941.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Skotlandia periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":7,"raw_title":"941.106 Sejarah Skotlandia Periode Bergabung dengan Inggris mulai Tahun 1603"}]'::jsonb,
            7,
            'Sejarah Skotlandia periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '941.501'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '941.501',
            'Perang Clontarf Tahun 1014',
            NULL,
            '941.501 Perang Clontarf Tahun 1014',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '941.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Irlandia modern mulai tahun 1086 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":8,"raw_title":"941.501 Perang Clontarf Tahun 1014"}]'::jsonb,
            8,
            'Sejarah Irlandia modern mulai tahun 1086 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '941.508'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '941.508',
            'Sejarah Irlandia Periode mulai Tahun 1800',
            NULL,
            '941.508 Sejarah Irlandia Periode mulai Tahun 1800',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '941.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":8,"raw_title":"941.508 Sejarah Irlandia Periode mulai Tahun 1800"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '941.5083'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '941.5083',
            'Sejarah Irlandia mulai Tahun 2000',
            NULL,
            '941.5083 Sejarah Irlandia mulai Tahun 2000',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '941.508' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Irlandia periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":8,"raw_title":"941.5083 Sejarah Irlandia mulai Tahun 2000"}]'::jsonb,
            8,
            'Sejarah Irlandia periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '941.50821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '941.50821',
            'Pemberontakan Sinn Fein Tahun 1916, Perang Inggris - Irlandia Tahun 1919 - 1921',
            NULL,
            '941.50821 Pemberontakan Sinn Fein Tahun 1916, Perang Inggris - Irlandia Tahun 1919 - 1921',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '941.508' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":8,"raw_title":"941.50821 Pemberontakan Sinn Fein Tahun 1916, Perang Inggris - Irlandia Tahun 1919 - 1921"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '942.013'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '942.013',
            'Sejarah Inggris dan Wales Periode Sebelum Anglo-saxon',
            NULL,
            '942.013 Sejarah Inggris dan Wales Periode Sebelum Anglo-saxon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '942.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":9,"raw_title":"942.013 Sejarah Inggris dan Wales Periode Sebelum Anglo-saxon"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '942.014'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '942.014',
            'Sejarah Inggris dan Wales Periode Raja Arthur',
            NULL,
            '942.014 Sejarah Inggris dan Wales Periode Raja Arthur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '942.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":9,"raw_title":"942.014 Sejarah Inggris dan Wales Periode Raja Arthur"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '942.062'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '942.062',
            'Perang Saudara Inggris dan Wales tahun 1642 - 1649',
            NULL,
            '942.062 Perang Saudara Inggris dan Wales tahun 1642 - 1649',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '942.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":10,"raw_title":"942.062 Perang Saudara Inggris dan Wales tahun 1642 - 1649"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '942.086'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '942.086',
            'Inggris dan Wales mulai Tahun 2000',
            NULL,
            '942.086 Inggris dan Wales mulai Tahun 2000',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '942.08' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Inggris dan Wales periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":10,"raw_title":"942.086 Inggris dan Wales mulai Tahun 2000"}]'::jsonb,
            10,
            'Sejarah Inggris dan Wales periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.013'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.013',
            'Sejarah Jerman Periode Dinasti Merovingian Tahun 481 - 751',
            NULL,
            '943.013 Sejarah Jerman Periode Dinasti Merovingian Tahun 481 - 751',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Jerman abad 8 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":10,"raw_title":"943.013 Sejarah Jerman Periode Dinasti Merovingian Tahun 481 - 751"}]'::jsonb,
            10,
            'Sejarah Jerman abad 8 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.014'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.014',
            'Sejarah Jerman Periode Dinasti Carolingian Tahun 751 - 911, Sejarah Jerman Periode Charlemagne Tahun 768 - 814',
            NULL,
            '943.014 Sejarah Jerman Periode Dinasti Carolingian Tahun 751 - 911, Sejarah Jerman Periode Charlemagne Tahun 768 - 814',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":10,"raw_title":"943.014 Sejarah Jerman Periode Dinasti Carolingian Tahun 751 - 911, Sejarah Jerman Periode Charlemagne Tahun 768 - 814"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.054'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.054',
            'Perang Silesia Tahun 1740 - 1745',
            NULL,
            '943.054 Perang Silesia Tahun 1740 - 1745',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":11,"raw_title":"943.054 Perang Silesia Tahun 1740 - 1745"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.71',
            'Republik Ceko, Sejarah Republik Ceko',
            NULL,
            '943.71 Republik Ceko, Sejarah Republik Ceko',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Republik Ceko periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":14,"raw_title":"943.71 Republik Ceko, Sejarah Republik Ceko"}]'::jsonb,
            14,
            'Sejarah Republik Ceko periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.72',
            'Moravia, Sejarah Moravia',
            NULL,
            '943.72 Moravia, Sejarah Moravia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":14,"raw_title":"943.72 Moravia, Sejarah Moravia"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.73',
            'Slovakia, Sejarah Slovakia',
            NULL,
            '943.73 Slovakia, Sejarah Slovakia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":14,"raw_title":"943.73 Slovakia, Sejarah Slovakia"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.074'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.074',
            'Revolusi Jerman Tahun 1848 - 1849',
            NULL,
            '943.074 Revolusi Jerman Tahun 1848 - 1849',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":11,"raw_title":"943.074 Revolusi Jerman Tahun 1848 - 1849"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.076'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.076',
            'Perang Schleswig-Holstein Tahun 1864, Perang Austro-Prussia Tahun 1866',
            NULL,
            '943.076 Perang Schleswig-Holstein Tahun 1864, Perang Austro-Prussia Tahun 1866',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Perang Tujuh Minggu tahun 1866 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":11,"raw_title":"943.076 Perang Schleswig-Holstein Tahun 1864, Perang Austro-Prussia Tahun 1866"}]'::jsonb,
            11,
            'Perang Tujuh Minggu tahun 1866 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.082'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.082',
            'Perang Prancis-Jerman Tahun 1870 - 1871',
            NULL,
            '943.082 Perang Prancis-Jerman Tahun 1870 - 1871',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.08' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":11,"raw_title":"943.082 Perang Prancis-Jerman Tahun 1870 - 1871"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.083'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.083',
            'Kekaisaran Jerman Tahun 1871 - 1918',
            NULL,
            '943.083 Kekaisaran Jerman Tahun 1871 - 1918',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.08' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":11,"raw_title":"943.083 Kekaisaran Jerman Tahun 1871 - 1918"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.086'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.086',
            'Sejarah Jerman Periode Third Reich Tahun 1933 - 1945',
            NULL,
            '943.086 Sejarah Jerman Periode Third Reich Tahun 1933 - 1945',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.08' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Jerman periode Adolf Hitler dan Nazi-Jerman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":11,"raw_title":"943.086 Sejarah Jerman Periode Third Reich Tahun 1933 - 1945"}]'::jsonb,
            11,
            'Sejarah Jerman periode Adolf Hitler dan Nazi-Jerman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.087'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.087',
            'Sejarah Jerman Periode Tahun 1945 - 1990',
            NULL,
            '943.087 Sejarah Jerman Periode Tahun 1945 - 1990',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.08' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Jerman periode Republik Federal Jerman masuk ke kelas ini."},{"type":"note","text":"Sejarah Jerman periode Republik Federal Jerman dan Republik Demokratik Jerman masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Jerman Abad 20."},{"type":"exclusion_note","text":"Jangan digunakan untuk Republik Demokratik Jerman saja; kelaskan di 943.1087 ."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":12,"raw_title":"943.087 Sejarah Jerman Periode Tahun 1945 - 1990"}]'::jsonb,
            12,
            'Sejarah Jerman periode Republik Federal Jerman masuk ke kelas ini.
Sejarah Jerman periode Republik Federal Jerman dan Republik Demokratik Jerman masuk ke kelas ini.
Begitu juga sejarah Jerman Abad 20.
Jangan digunakan untuk Republik Demokratik Jerman saja; kelaskan di 943.1087 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.088'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.088',
            'Sejarah Jerman mulai Tahun 1990',
            NULL,
            '943.088 Sejarah Jerman mulai Tahun 1990',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.08' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Jerman periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":12,"raw_title":"943.088 Sejarah Jerman mulai Tahun 1990"}]'::jsonb,
            12,
            'Sejarah Jerman periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.101'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.101',
            'Sejarah Jerman Timur sampai tahun 1866',
            NULL,
            '943.101 Sejarah Jerman Timur sampai tahun 1866',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":12,"raw_title":"943.101 Sejarah Jerman Timur sampai tahun 1866"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.602'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.602',
            'Sejarah Austria pada Abad Pertengahan Tahun 476 - 1526',
            NULL,
            '943.602 Sejarah Austria pada Abad Pertengahan Tahun 476 - 1526',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":13,"raw_title":"943.602 Sejarah Austria pada Abad Pertengahan Tahun 476 - 1526"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [923.6598 … 943.602] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
