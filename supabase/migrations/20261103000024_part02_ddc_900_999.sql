-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 3–4 [970.01 … 927.1] (Bagian 02 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.01',
            'Sejarah Awal Amerika Utara sampai Tahun 1599',
            NULL,
            '970.01 Sejarah Awal Amerika Utara sampai Tahun 1599',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Karya komprehensif tentang penjelajahan dan eksplorasi bangsa Eropa di Amerika Utara masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Amerika Utara sebelum periode Colombus 1492."},{"type":"note","text":"Begitu juga sejarah Amerika Utara periode kolonisasi bangsa Eropa, sejarah Amerika Utara periode penjajahan bangsa Eropa."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":1,"raw_title":"970.01 Sejarah Awal Amerika Utara sampai Tahun 1599"}]'::jsonb,
            1,
            'Karya komprehensif tentang penjelajahan dan eksplorasi bangsa Eropa di Amerika Utara masuk ke kelas ini.
Begitu juga sejarah Amerika Utara sebelum periode Colombus 1492.
Begitu juga sejarah Amerika Utara periode kolonisasi bangsa Eropa, sejarah Amerika Utara periode penjajahan bangsa Eropa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.1',
            'Penduduk Asli Amerika Utara, Masyarakat Asli Amerika Utara',
            NULL,
            '970.1 Penduduk Asli Amerika Utara, Masyarakat Asli Amerika Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Karya komprehensif tentang sejarah suku Indian Amerika Utara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":3,"raw_title":"970.1 Penduduk Asli Amerika Utara, Masyarakat Asli Amerika Utara"}]'::jsonb,
            3,
            'Karya komprehensif tentang sejarah suku Indian Amerika Utara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.001 - 970.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.001 - 970.009',
            'Tabel 1 Subdivisi Standar dari Sejarah Amerika Utara',
            NULL,
            '970.001 - 970.009 Tabel 1 Subdivisi Standar dari Sejarah Amerika Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":1,"raw_title":"970.001 - 970.009 Tabel 1 Subdivisi Standar dari Sejarah Amerika Utara"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.02',
            'Sejarah Amerika Utara Tahun 1600 - 1699',
            NULL,
            '970.02 Sejarah Amerika Utara Tahun 1600 - 1699',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Amerika Utara pada abad 17 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":2,"raw_title":"970.02 Sejarah Amerika Utara Tahun 1600 - 1699"}]'::jsonb,
            2,
            'Sejarah Amerika Utara pada abad 17 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.003',
            'Kamus Sejarah Amerika Utara, Ensiklopedia Sejarah Amerika Utara, Konkordans Sejarah Amerika Utara',
            NULL,
            '970.003 Kamus Sejarah Amerika Utara, Ensiklopedia Sejarah Amerika Utara, Konkordans Sejarah Amerika Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":1,"raw_title":"970.003 Kamus Sejarah Amerika Utara, Ensiklopedia Sejarah Amerika Utara, Konkordans Sejarah Amerika Utara"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.03',
            'Sejarah Amerika Utara Tahun 1700 - 1799',
            NULL,
            '970.03 Sejarah Amerika Utara Tahun 1700 - 1799',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Amerika Utara pada abad 18 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":2,"raw_title":"970.03 Sejarah Amerika Utara Tahun 1700 - 1799"}]'::jsonb,
            2,
            'Sejarah Amerika Utara pada abad 18 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.3',
            'Sejarah Khusus Penduduk Asli Amerika Utara',
            NULL,
            '970.3 Sejarah Khusus Penduduk Asli Amerika Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah suku Aleut, Apache, Cherokee, Cheyenne, Chinook, Chumash, Eskimo, Hopi, Inuit, Kiowa, Mohave, Mohican, Navajo, Sioux,"},{"type":"note","text":"Yupik, Zapotec, dan lain-lain masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang sejarah Aztec; kelaskan di nomor 972 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang sejarah Maya; kelaskan di nomor 972.81016 ."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":3,"raw_title":"970.3 Sejarah Khusus Penduduk Asli Amerika Utara"}]'::jsonb,
            3,
            'Sejarah suku Aleut, Apache, Cherokee, Cheyenne, Chinook, Chumash, Eskimo, Hopi, Inuit, Kiowa, Mohave, Mohican, Navajo, Sioux,
Yupik, Zapotec, dan lain-lain masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang sejarah Aztec; kelaskan di nomor 972 .
Jangan digunakan untuk karya komprehensif tentang sejarah Maya; kelaskan di nomor 972.81016 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.04',
            'Sejarah Amerika Utara Tahun 1800 - 1899',
            NULL,
            '970.04 Sejarah Amerika Utara Tahun 1800 - 1899',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Amerika Utara pada abad 19 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":2,"raw_title":"970.04 Sejarah Amerika Utara Tahun 1800 - 1899"}]'::jsonb,
            2,
            'Sejarah Amerika Utara pada abad 19 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.4',
            'Sejarah Penduduk Asli Amerika Utara di Lokasi Tertentu',
            NULL,
            '970.4 Sejarah Penduduk Asli Amerika Utara di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Tambahkan pada nomor dasar 970.4 dengan mengikuti angka 7 notasi 71 - 79 dari Tabel 2 ."},{"type":"example","text":"Contoh: sejarah penduduk asli Arizona 970.491 (bukan 970.4791 )."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":3,"raw_title":"970.4 Sejarah Penduduk Asli Amerika Utara di Lokasi Tertentu"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 970.4 dengan mengikuti angka 7 notasi 71 - 79 dari Tabel 2 .
Contoh: sejarah penduduk asli Arizona 970.491 (bukan 970.4791 ).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.005',
            'Terbitan Berseri Sejarah Amerika Utara, Terbitan Berkala Sejarah Amerika Utara',
            NULL,
            '970.005 Terbitan Berseri Sejarah Amerika Utara, Terbitan Berkala Sejarah Amerika Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Majalah sejarah Amerika Utara, jurnal sejarah Amerika Utara, buletin sejarah Amerika Utara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":1,"raw_title":"970.005 Terbitan Berseri Sejarah Amerika Utara, Terbitan Berkala Sejarah Amerika Utara"}]'::jsonb,
            1,
            'Majalah sejarah Amerika Utara, jurnal sejarah Amerika Utara, buletin sejarah Amerika Utara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.007',
            'Pendidikan Sejarah Amerika Utara, Pelatihan Sejarah Amerika Utara',
            NULL,
            '970.007 Pendidikan Sejarah Amerika Utara, Pelatihan Sejarah Amerika Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":1,"raw_title":"970.007 Pendidikan Sejarah Amerika Utara, Pelatihan Sejarah Amerika Utara"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.051'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.051',
            'Sejarah Amerika Utara Tahun 1900 - 1918',
            NULL,
            '970.051 Sejarah Amerika Utara Tahun 1900 - 1918',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":2,"raw_title":"970.051 Sejarah Amerika Utara Tahun 1900 - 1918"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.052'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.052',
            'Sejarah Amerika Utara Tahun 1918 - 1945',
            NULL,
            '970.052 Sejarah Amerika Utara Tahun 1918 - 1945',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":2,"raw_title":"970.052 Sejarah Amerika Utara Tahun 1918 - 1945"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.053'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.053',
            'Sejarah Amerika Utara Tahun 1945- 1999',
            NULL,
            '970.053 Sejarah Amerika Utara Tahun 1945- 1999',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Amerika Utara abad 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":2,"raw_title":"970.053 Sejarah Amerika Utara Tahun 1945- 1999"}]'::jsonb,
            2,
            'Sejarah Amerika Utara abad 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.054'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.054',
            'Sejarah Amerika Utara mulai Tahun 2000',
            NULL,
            '970.054 Sejarah Amerika Utara mulai Tahun 2000',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Sejarah Amerika Utara modern masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Amerika Utara periode sekarang."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":3,"raw_title":"970.054 Sejarah Amerika Utara mulai Tahun 2000"}]'::jsonb,
            3,
            'Sejarah Amerika Utara modern masuk ke kelas ini.
Begitu juga sejarah Amerika Utara periode sekarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '970.00409'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '970.00409',
            'Sejarah Umum dan Kebudayaan Keturunan Bangsa Eropa di Amerika Utara',
            NULL,
            '970.00409 Sejarah Umum dan Kebudayaan Keturunan Bangsa Eropa di Amerika Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":1,"raw_title":"970.00409 Sejarah Umum dan Kebudayaan Keturunan Bangsa Eropa di Amerika Utara"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '971'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '971',
            'Kanada, Sejarah Kanada',
            NULL,
            '971 Kanada, Sejarah Kanada',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":3,"raw_title":"971 Kanada, Sejarah Kanada"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '972'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '972',
            'Meksiko, Amerika Tengah, Hindia Barat, Bermuda',
            NULL,
            '972 Meksiko, Amerika Tengah, Hindia Barat, Bermuda',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Karya komprehensif tentang sejarah Meksiko masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Amerika Tengah saja; kelaskan di 972.8 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Hindia Barat dan Bermuda saja; kelaskan di 972.9 ."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":5,"raw_title":"972 Meksiko, Amerika Tengah, Hindia Barat, Bermuda"}]'::jsonb,
            5,
            'Karya komprehensif tentang sejarah Meksiko masuk ke kelas ini.
Jangan digunakan untuk sejarah Amerika Tengah saja; kelaskan di 972.8 .
Jangan digunakan untuk sejarah Hindia Barat dan Bermuda saja; kelaskan di 972.9 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '973'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '973',
            'Amerika Serikat, Sejarah Amerika Serikat',
            NULL,
            '973 Amerika Serikat, Sejarah Amerika Serikat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":18,"raw_title":"973 Amerika Serikat, Sejarah Amerika Serikat"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '974'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '974',
            'Amerika Serikat Bagian Timur Laut, Sejarah Amerika Serikat Bagian Timur Laut',
            NULL,
            '974 Amerika Serikat Bagian Timur Laut, Sejarah Amerika Serikat Bagian Timur Laut',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"New England dan negara-negara bagian pesisir Atlantik tengah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":19,"raw_title":"974 Amerika Serikat Bagian Timur Laut, Sejarah Amerika Serikat Bagian Timur Laut"}]'::jsonb,
            19,
            'New England dan negara-negara bagian pesisir Atlantik tengah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '975'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '975',
            'Amerika Serikat Bagian Tenggara, Sejarah Amerika Serikat Bagian Tenggara',
            NULL,
            '975 Amerika Serikat Bagian Tenggara, Sejarah Amerika Serikat Bagian Tenggara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"negara-negara bagian pesisir Atlantik tenggara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":20,"raw_title":"975 Amerika Serikat Bagian Tenggara, Sejarah Amerika Serikat Bagian Tenggara"}]'::jsonb,
            20,
            'negara-negara bagian pesisir Atlantik tenggara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '976'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '976',
            'Amerika Serikat Bagian Tengah-Utara, Sejarah Amerika Serikat Bagian Tengah-Selatan',
            NULL,
            '976 Amerika Serikat Bagian Tengah-Utara, Sejarah Amerika Serikat Bagian Tengah-Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":21,"raw_title":"976 Amerika Serikat Bagian Tengah-Utara, Sejarah Amerika Serikat Bagian Tengah-Selatan"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '977'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '977',
            'Amerika Serikat Bagian Tengah-Utara, Sejarah Amerika Serikat Bagian Tengah-Utara',
            NULL,
            '977 Amerika Serikat Bagian Tengah-Utara, Sejarah Amerika Serikat Bagian Tengah-Utara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":21,"raw_title":"977 Amerika Serikat Bagian Tengah-Utara, Sejarah Amerika Serikat Bagian Tengah-Utara"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '978'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '978',
            'Amerika Serikat Bagian Barat, Sejarah Amerika Serikat Bagian Barat',
            NULL,
            '978 Amerika Serikat Bagian Barat, Sejarah Amerika Serikat Bagian Barat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Daerah Barat Amerika Serikat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":22,"raw_title":"978 Amerika Serikat Bagian Barat, Sejarah Amerika Serikat Bagian Barat"}]'::jsonb,
            22,
            'Daerah Barat Amerika Serikat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '979'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '979',
            'Great Basin dan Amerika Serikat Bagian Pesisir Pantai Pasifik, Sejarah Great Basin dan Amerika Serikat Bagian Pesisir',
            NULL,
            '979 Great Basin dan Amerika Serikat Bagian Pesisir Pantai Pasifik, Sejarah Great Basin dan Amerika Serikat Bagian Pesisir',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '970' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Utara"},{"type":"note","text":"Pantai Pasifik"}]'::jsonb,
            '[{"file":"Kelas 970-979.pdf","page":23,"raw_title":"979 Great Basin dan Amerika Serikat Bagian Pesisir Pantai Pasifik, Sejarah Great Basin dan Amerika Serikat Bagian Pesisir"}]'::jsonb,
            23,
            'Pantai Pasifik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980.1',
            'Penduduk Asli Amerika Selatan, Masyarakat Asli Amerika Selatan',
            NULL,
            '980.1 Penduduk Asli Amerika Selatan, Masyarakat Asli Amerika Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Karya komprehensif tentang sejarah suku Indian Amerika Selatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":2,"raw_title":"980.1 Penduduk Asli Amerika Selatan, Masyarakat Asli Amerika Selatan"}]'::jsonb,
            2,
            'Karya komprehensif tentang sejarah suku Indian Amerika Selatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980.001 - 980.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980.001 - 980.009',
            'Tabel 1 Subdivisi Standar dari Sejarah Amerika Selatan',
            NULL,
            '980.001 - 980.009 Tabel 1 Subdivisi Standar dari Sejarah Amerika Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":1,"raw_title":"980.001 - 980.009 Tabel 1 Subdivisi Standar dari Sejarah Amerika Selatan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980.02',
            'Periode Perang Kemerdekaan Amerika Selatan Tahun 1806 - 1830',
            NULL,
            '980.02 Periode Perang Kemerdekaan Amerika Selatan Tahun 1806 - 1830',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah perjuangan Simon Bolivar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":2,"raw_title":"980.02 Periode Perang Kemerdekaan Amerika Selatan Tahun 1806 - 1830"}]'::jsonb,
            2,
            'Sejarah perjuangan Simon Bolivar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980.003',
            'Kamus Sejarah Amerika Selatan, Ensiklopedia Sejarah Amerika Selatan, Konkordans Sejarah Amerika Selatan',
            NULL,
            '980.003 Kamus Sejarah Amerika Selatan, Ensiklopedia Sejarah Amerika Selatan, Konkordans Sejarah Amerika Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":1,"raw_title":"980.003 Kamus Sejarah Amerika Selatan, Ensiklopedia Sejarah Amerika Selatan, Konkordans Sejarah Amerika Selatan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980.03',
            'Sejarah Amerika Selatan Tahun 1830 - 1999',
            NULL,
            '980.03 Sejarah Amerika Selatan Tahun 1830 - 1999',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Amerika Selatan pada abad 19 dan 20 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":2,"raw_title":"980.03 Sejarah Amerika Selatan Tahun 1830 - 1999"}]'::jsonb,
            2,
            'Sejarah Amerika Selatan pada abad 19 dan 20 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980.3',
            'Sejarah Khusus Penduduk Asli Amerika Selatan',
            NULL,
            '980.3 Sejarah Khusus Penduduk Asli Amerika Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah suku Aymara, Guarani, Goajiro, Mupache, Ona, Pachacamac, Quechua, Shuar, Tucano, Tupi, dan lain-lain masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang sejarah Inca; kelaskan di 985.019."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":2,"raw_title":"980.3 Sejarah Khusus Penduduk Asli Amerika Selatan"}]'::jsonb,
            2,
            'Sejarah suku Aymara, Guarani, Goajiro, Mupache, Ona, Pachacamac, Quechua, Shuar, Tucano, Tupi, dan lain-lain masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang sejarah Inca; kelaskan di 985.019.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980.04',
            'Sejarah Amerika Selatan mulai Tahun 2000',
            NULL,
            '980.04 Sejarah Amerika Selatan mulai Tahun 2000',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Amerika Selatan periode sekarang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":2,"raw_title":"980.04 Sejarah Amerika Selatan mulai Tahun 2000"}]'::jsonb,
            2,
            'Sejarah Amerika Selatan periode sekarang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980.4',
            'Sejarah Penduduk Asli Amerika Selatan di Lokasi Tertentu',
            NULL,
            '980.4 Sejarah Penduduk Asli Amerika Selatan di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Tambahkan pada nomor dasar 980.4 dengan mengikuti angka 8 notasi 81 - 89 dari Tabel 2 ."},{"type":"example","text":"Contoh: sejarah penduduk asli Brazil 980.41 (bukan 980.481)."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":2,"raw_title":"980.4 Sejarah Penduduk Asli Amerika Selatan di Lokasi Tertentu"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 980.4 dengan mengikuti angka 8 notasi 81 - 89 dari Tabel 2 .
Contoh: sejarah penduduk asli Brazil 980.41 (bukan 980.481).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980.005',
            'Terbitan Berseri Sejarah Amerika Selatan, Terbitan Berkala Sejarah Amerika Selatan',
            NULL,
            '980.005 Terbitan Berseri Sejarah Amerika Selatan, Terbitan Berkala Sejarah Amerika Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Majalah sejarah Amerika Selatan, jurnal sejarah Amerika Selatan, buletin sejarah Amerika Selatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":1,"raw_title":"980.005 Terbitan Berseri Sejarah Amerika Selatan, Terbitan Berkala Sejarah Amerika Selatan"}]'::jsonb,
            1,
            'Majalah sejarah Amerika Selatan, jurnal sejarah Amerika Selatan, buletin sejarah Amerika Selatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980.007',
            'Pendidikan Sejarah Amerika Selatan, Pelatihan Sejarah Amerika Selatan',
            NULL,
            '980.007 Pendidikan Sejarah Amerika Selatan, Pelatihan Sejarah Amerika Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":1,"raw_title":"980.007 Pendidikan Sejarah Amerika Selatan, Pelatihan Sejarah Amerika Selatan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980.012'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980.012',
            'Sejarah Awal Amerika Selatan sampai Tahun 1498',
            NULL,
            '980.012 Sejarah Awal Amerika Selatan sampai Tahun 1498',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":1,"raw_title":"980.012 Sejarah Awal Amerika Selatan sampai Tahun 1498"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980.013'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980.013',
            'Sejarah Amerika Selatan Periode Penjelajahan, Eksplorasi, dan Kolonisasi Bangsa Eropa Tahun 1498 - 1806',
            NULL,
            '980.013 Sejarah Amerika Selatan Periode Penjelajahan, Eksplorasi, dan Kolonisasi Bangsa Eropa Tahun 1498 - 1806',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"note","text":"Sejarah Amerika Selatan periode penjajahan bangsa Eropa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":1,"raw_title":"980.013 Sejarah Amerika Selatan Periode Penjelajahan, Eksplorasi, dan Kolonisasi Bangsa Eropa Tahun 1498 - 1806"}]'::jsonb,
            1,
            'Sejarah Amerika Selatan periode penjajahan bangsa Eropa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '980.00409'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '980.00409',
            'Sejarah Umum dan Kebudayaan Keturunan Bangsa Eropa di Amerika Selatan',
            NULL,
            '980.00409 Sejarah Umum dan Kebudayaan Keturunan Bangsa Eropa di Amerika Selatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":1,"raw_title":"980.00409 Sejarah Umum dan Kebudayaan Keturunan Bangsa Eropa di Amerika Selatan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '981'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '981',
            'Brazil',
            NULL,
            '981 Brazil',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":2,"raw_title":"981 Brazil"},{"file":"Kelas 980-989.pdf","page":2,"raw_title":"981 Brazil, Sejarah Brazil"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '982'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '982',
            'Argentina',
            NULL,
            '982 Argentina',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":3,"raw_title":"982 Argentina"},{"file":"Kelas 980-989.pdf","page":3,"raw_title":"982 Argentina, Sejarah Argentina"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '983'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '983',
            'Cile',
            NULL,
            '983 Cile',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":4,"raw_title":"983 Cile"},{"file":"Kelas 980-989.pdf","page":4,"raw_title":"983 Cile, Sejarah Cile"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '984'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '984',
            'Bolivia',
            NULL,
            '984 Bolivia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":5,"raw_title":"984 Bolivia"},{"file":"Kelas 980-989.pdf","page":5,"raw_title":"984 Bolivia, Sejarah Bolivia"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '985'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '985',
            'Peru',
            NULL,
            '985 Peru',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":6,"raw_title":"985 Peru"},{"file":"Kelas 980-989.pdf","page":6,"raw_title":"985 Peru, Sejarah Peru"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '986'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '986',
            'Kolombia dan Ekuador',
            NULL,
            '986 Kolombia dan Ekuador',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kolombia saja; kelaskan di 986.1."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Ekuador saja; kelaskan di 986.6."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":7,"raw_title":"986 Kolombia dan Ekuador"},{"file":"Kelas 980-989.pdf","page":7,"raw_title":"986 Kolombia dan Ekuador, Sejarah Kolombia dan Ekuador"}]'::jsonb,
            7,
            'Jangan digunakan untuk sejarah Kolombia saja; kelaskan di 986.1.
Jangan digunakan untuk sejarah Ekuador saja; kelaskan di 986.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '987'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '987',
            'Venezuela',
            NULL,
            '987 Venezuela',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":9,"raw_title":"987 Venezuela"},{"file":"Kelas 980-989.pdf","page":9,"raw_title":"987 Venezuela, Sejarah Venezuela"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '988'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '988',
            'Guiana',
            NULL,
            '988 Guiana',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":10,"raw_title":"988 Guiana"},{"file":"Kelas 980-989.pdf","page":10,"raw_title":"988 Guiana, Sejarah Guiana"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '989'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '989',
            'Paraguay dan Uruguay',
            NULL,
            '989 Paraguay dan Uruguay',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '980' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Amerika Selatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Paraguay saja; kelaskan di 989.2."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Uruguay saja; kelaskan di 989.5."}]'::jsonb,
            '[{"file":"Kelas 980-989.pdf","page":11,"raw_title":"989 Paraguay dan Uruguay"},{"file":"Kelas 980-989.pdf","page":11,"raw_title":"989 Paraguay dan Uruguay, Sejarah Paraguay dan Uruguay"}]'::jsonb,
            11,
            'Jangan digunakan untuk sejarah Paraguay saja; kelaskan di 989.2.
Jangan digunakan untuk sejarah Uruguay saja; kelaskan di 989.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '990.01 - 990.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '990.01 - 990.09',
            'Tabel 1 Subdivisi Standar dari Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik,',
            NULL,
            '990.01 - 990.09 Tabel 1 Subdivisi Standar dari Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik,',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '990' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Kepulauan Antarktika, Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":1,"raw_title":"990.01 - 990.09 Tabel 1 Subdivisi Standar dari Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik,"}]'::jsonb,
            1,
            'Kepulauan Antarktika, Dunia Extraterrestrial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '990.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '990.03',
            'Kamus Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika, Dunia',
            NULL,
            '990.03 Kamus Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika, Dunia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '990' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Extraterrestrial; Ensiklopedia Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan"},{"type":"note","text":"Antarktika, Dunia Extraterrestrial; Konkordans Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik,"},{"type":"note","text":"Kepulauan Antarktika, Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":1,"raw_title":"990.03 Kamus Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika, Dunia"}]'::jsonb,
            1,
            'Extraterrestrial; Ensiklopedia Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan
Antarktika, Dunia Extraterrestrial; Konkordans Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik,
Kepulauan Antarktika, Dunia Extraterrestrial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '990.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '990.05',
            'Terbitan Berseri Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika,',
            NULL,
            '990.05 Terbitan Berseri Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika,',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '990' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Dunia Extraterrestrial; Terbitan Berkala Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik,"},{"type":"note","text":"Kepulauan Antarktika, Dunia Extraterrestrial Majalah sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik,"},{"type":"note","text":"Kepulauan Antarktika, Dunia Extraterrestrial; jurnal sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik,"},{"type":"note","text":"Kepulauan Antarktika, Dunia Extraterrestrial; buletin sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik,"},{"type":"note","text":"Kepulauan Antarktika, Dunia Extraterrestrial masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":1,"raw_title":"990.05 Terbitan Berseri Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika,"}]'::jsonb,
            1,
            'Dunia Extraterrestrial; Terbitan Berkala Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik,
Kepulauan Antarktika, Dunia Extraterrestrial Majalah sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik,
Kepulauan Antarktika, Dunia Extraterrestrial; jurnal sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik,
Kepulauan Antarktika, Dunia Extraterrestrial; buletin sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik,
Kepulauan Antarktika, Dunia Extraterrestrial masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '990.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '990.07',
            'Pendidikan Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika, Dunia',
            NULL,
            '990.07 Pendidikan Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika, Dunia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '990' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Extraterrestrial, Pelatihan Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika,"},{"type":"note","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":2,"raw_title":"990.07 Pendidikan Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika, Dunia"}]'::jsonb,
            2,
            'Extraterrestrial, Pelatihan Sejarah Australasia, Kepulauan Pasifik, Kepulauan Atlantik, Kepulauan Arktik, Kepulauan Antarktika,
Dunia Extraterrestrial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '991'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '991',
            'Tidak digunakan',
            NULL,
            '991 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '990' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":2,"raw_title":"991 Tidak digunakan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '992'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '992',
            'Tidak digunakan',
            NULL,
            '992 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '990' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Selandia Baru"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":2,"raw_title":"992 Tidak digunakan"}]'::jsonb,
            2,
            'Selandia Baru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '993'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '993',
            'Sejarah Selandia Baru',
            NULL,
            '993 Sejarah Selandia Baru',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '990' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":2,"raw_title":"993 Sejarah Selandia Baru"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '994'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '994',
            'Sejarah Australia',
            NULL,
            '994 Sejarah Australia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '990' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":3,"raw_title":"994 Sejarah Australia"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '995'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '995',
            'Sejarah Papua Nugini dan Negara-negara Melanesia',
            NULL,
            '995 Sejarah Papua Nugini dan Negara-negara Melanesia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '990' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Sejarah Oseania masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Papua Nugini saja; kelaskan di nomor 995.3."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah negara-negara Melanesia saja; kelaskan di nomor 995.9."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":4,"raw_title":"995 Sejarah Papua Nugini dan Negara-negara Melanesia"}]'::jsonb,
            4,
            'Sejarah Oseania masuk ke kelas ini.
Jangan digunakan untuk sejarah Papua Nugini saja; kelaskan di nomor 995.3.
Jangan digunakan untuk sejarah negara-negara Melanesia saja; kelaskan di nomor 995.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '996'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '996',
            'Sejarah Polinesia dan Negara-negara Kepulauan Pasifik',
            NULL,
            '996 Sejarah Polinesia dan Negara-negara Kepulauan Pasifik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '990' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Sejarah Polinesia dan negara-negara Kepulauan Pasifik atau sejarah Polinesia saja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":5,"raw_title":"996 Sejarah Polinesia dan Negara-negara Kepulauan Pasifik"}]'::jsonb,
            5,
            'Sejarah Polinesia dan negara-negara Kepulauan Pasifik atau sejarah Polinesia saja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '997'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '997',
            'Sejarah Negara-negara Kepulauan Atlantik',
            NULL,
            '997 Sejarah Negara-negara Kepulauan Atlantik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '990' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":8,"raw_title":"997 Sejarah Negara-negara Kepulauan Atlantik"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '998'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '998',
            'Sejarah Kepulauan Arktik dan Antarktika',
            NULL,
            '998 Sejarah Kepulauan Arktik dan Antarktika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '990' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Kepulauan di kawasan Arktik dan Antarktika masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 990-999.pdf","page":9,"raw_title":"998 Sejarah Kepulauan Arktik dan Antarktika"}]'::jsonb,
            9,
            'Kepulauan di kawasan Arktik dan Antarktika masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '999'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '999',
            '- 1 SM masuk ke kelas ini.',
            NULL,
            '999 - 1 SM masuk ke kelas ini.',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '990' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"group_header","text":"Dunia Extraterrestrial"},{"type":"note","text":"Sejarah dunia lain bukan bagian dari Bumi, sejarah peradaban di luar Bumi, sejarah peradaban extraterrestrial masuk ke kelas ini."},{"type":"note","text":"Begitu juga Search for Extraterrestrial Intelligence/SETI."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":3,"raw_title":"999 - 1 SM masuk ke kelas ini."},{"file":"Kelas 990-999.pdf","page":9,"raw_title":"999 Sejarah Dunia Extraterrestrial"}]'::jsonb,
            3,
            'Sejarah dunia lain bukan bagian dari Bumi, sejarah peradaban di luar Bumi, sejarah peradaban extraterrestrial masuk ke kelas ini.
Begitu juga Search for Extraterrestrial Intelligence/SETI.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.25',
            'Direktori Orang, Direktori Personal, Direktori Organisasi',
            NULL,
            '910.25 Direktori Orang, Direktori Personal, Direktori Organisasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Direktori kota, buku telepon, yellow pages masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":2,"raw_title":"910.25 Direktori Orang, Direktori Personal, Direktori Organisasi"}]'::jsonb,
            2,
            'Direktori kota, buku telepon, yellow pages masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.41',
            'Perjalanan Keliling Dunia',
            NULL,
            '910.41 Perjalanan Keliling Dunia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Ekspedisi keliling dunia, kisah penjelajahan, kisah penaklukan, dan lain-lain masuk ke kelas ini."},{"type":"example","text":"Contoh: ekspedisi Ibnu Bathutah, ekspedisi Marco Polo, dan lain-lain."},{"type":"exclusion_note","text":"Jangan digunakan untuk penjelajahan oleh negara tertentu; kelaskan di 910.93 - 910.99 ."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":2,"raw_title":"910.41 Perjalanan Keliling Dunia"}]'::jsonb,
            2,
            'Ekspedisi keliling dunia, kisah penjelajahan, kisah penaklukan, dan lain-lain masuk ke kelas ini.
Contoh: ekspedisi Ibnu Bathutah, ekspedisi Marco Polo, dan lain-lain.
Jangan digunakan untuk penjelajahan oleh negara tertentu; kelaskan di 910.93 - 910.99 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.45',
            'Perjalanan dan Petualangan di Lautan',
            NULL,
            '910.45 Perjalanan dan Petualangan di Lautan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Kisah perompak dan bajak laut masuk ke kelas ini."},{"type":"example","text":"Contoh: ekspedisi Laksamana Cheng Ho, ekspedisi Colombus, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":3,"raw_title":"910.45 Perjalanan dan Petualangan di Lautan"}]'::jsonb,
            3,
            'Kisah perompak dan bajak laut masuk ke kelas ini.
Contoh: ekspedisi Laksamana Cheng Ho, ekspedisi Colombus, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.46',
            'Fasilitas untuk Wisatawan, Fasilitas Traveling, Hotel',
            NULL,
            '910.46 Fasilitas untuk Wisatawan, Fasilitas Traveling, Hotel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Karya interdisipliner tantang hotel, motel, penginapan, resort, peristirahatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":3,"raw_title":"910.46 Fasilitas untuk Wisatawan, Fasilitas Traveling, Hotel"}]'::jsonb,
            3,
            'Karya interdisipliner tantang hotel, motel, penginapan, resort, peristirahatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.72',
            'Riset Penelitian Geografi',
            NULL,
            '910.72 Riset Penelitian Geografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Riset penelitian pariwisata masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":3,"raw_title":"910.72 Riset Penelitian Geografi"}]'::jsonb,
            3,
            'Riset penelitian pariwisata masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.92',
            'Geografer, Ahli Geografi, Penjelajah, Pionir, Petualang, Penakluk',
            NULL,
            '910.92 Geografer, Ahli Geografi, Penjelajah, Pionir, Petualang, Penakluk',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Nomor opsional: 923.9 biografi ahli geografi, penjelajah, pionir, petualang, penakluk."},{"type":"note","text":"Turis, wisatawan, pelancong masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":3,"raw_title":"910.92 Geografer, Ahli Geografi, Penjelajah, Pionir, Petualang, Penakluk"}]'::jsonb,
            3,
            'Nomor opsional: 923.9 biografi ahli geografi, penjelajah, pionir, petualang, penakluk.
Turis, wisatawan, pelancong masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.202'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.202',
            'Buku Panduan Perjalanan Wisata Dunia',
            NULL,
            '910.202 Buku Panduan Perjalanan Wisata Dunia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"exclusion_note","text":"Jangan digunakan untuk perjalanan wisata ke lokasi tertentu; kelaskan di 913 - 919 ."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":2,"raw_title":"910.202 Buku Panduan Perjalanan Wisata Dunia"}]'::jsonb,
            2,
            'Jangan digunakan untuk perjalanan wisata ke lokasi tertentu; kelaskan di 913 - 919 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.285',
            'Penerapan Komputer untuk Traveling, Sistem Informasi Geografis, SIG',
            NULL,
            '910.285 Penerapan Komputer untuk Traveling, Sistem Informasi Geografis, SIG',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Global Positioning Systems/GPS, Real-time Locating Systems/RTLS masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":2,"raw_title":"910.285 Penerapan Komputer untuk Traveling, Sistem Informasi Geografis, SIG"}]'::jsonb,
            2,
            'Global Positioning Systems/GPS, Real-time Locating Systems/RTLS masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '910.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '910.9598',
            'Perjalanan dan Eksplorasi oleh Indonesia',
            NULL,
            '910.9598 Perjalanan dan Eksplorasi oleh Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '910.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"example","text":"Contoh: kisah perjalanan KRI Dewa Ruci."},{"type":"note","text":"Geografi Historis"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":4,"raw_title":"910.9598 Perjalanan dan Eksplorasi oleh Indonesia"}]'::jsonb,
            4,
            'Contoh: kisah perjalanan KRI Dewa Ruci.
Geografi Historis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '911.1 - 911.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '911.1 - 911.9',
            'Geografi Historis di Lokasi Tertentu',
            NULL,
            '911.1 - 911.9 Geografi Historis di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '911' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Tambahkan pada nomor dasar 911 notasi 1- 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: atlas sejarah Amerika Serikat 911.73 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk atlas sejarah Islam; kelaskan di 297.6, 297.99, atau 2X9.9 ."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":4,"raw_title":"911.1 - 911.9 Geografi Historis di Lokasi Tertentu"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 911 notasi 1- 9 dari Tabel 2 .
Contoh: atlas sejarah Amerika Serikat 911.73 .
Jangan digunakan untuk atlas sejarah Islam; kelaskan di 297.6, 297.99, atau 2X9.9 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '911.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '911.598',
            'Geografi Historis Indonesia',
            NULL,
            '911.598 Geografi Historis Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '911' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Atlas sejarah Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 911 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: geografi historis kota Sabang 911.5981113 , atlas sejarah kota Banajrmasin 911.5983611 ."},{"type":"note","text":"Representasi Grafis Permukaan Bumi, Atlas"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":4,"raw_title":"911.598 Geografi Historis Indonesia"}]'::jsonb,
            4,
            'Atlas sejarah Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 911 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: geografi historis kota Sabang 911.5981113 , atlas sejarah kota Banajrmasin 911.5983611 .
Representasi Grafis Permukaan Bumi, Atlas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.3 - 912.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.3 - 912.9',
            'Peta Lokasi Tertentu',
            NULL,
            '912.3 - 912.9 Peta Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Tambahkan pada nomor dasar 912 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: peta Benua Eropa 912.4 ; peta Benua Asia 912.5 ; peta Benua Afrika 912.6 ; peta Benua Amerika 912.7 ; peta Benua Australia"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":5,"raw_title":"912.3 - 912.9 Peta Lokasi Tertentu"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 912 notasi 3 - 9 dari Tabel 2 .
Contoh: peta Benua Eropa 912.4 ; peta Benua Asia 912.5 ; peta Benua Afrika 912.6 ; peta Benua Amerika 912.7 ; peta Benua Australia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.09',
            'Sejarah Pembuatan Peta, Sejarah Pembuatan Atlas',
            NULL,
            '912.09 Sejarah Pembuatan Peta, Sejarah Pembuatan Atlas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sejarah pembuatan peta di Indonesia 912.09598 , sejarah pembuatan atlas di Indonesia 912.09598 ."},{"type":"note","text":"Peta Lokasi Tertentu"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":5,"raw_title":"912.09 Sejarah Pembuatan Peta, Sejarah Pembuatan Atlas"}]'::jsonb,
            5,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sejarah pembuatan peta di Indonesia 912.09598 , sejarah pembuatan atlas di Indonesia 912.09598 .
Peta Lokasi Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.9',
            '.',
            NULL,
            '912.9 .',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"example","text":"Contoh: peta negara Amerika Serikat 912.73 ; peta negara bagian Illinois USA 912.773 ."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":5,"raw_title":"912.9 ."}]'::jsonb,
            5,
            'Contoh: peta negara Amerika Serikat 912.73 ; peta negara bagian Illinois USA 912.773 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.014'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.014',
            'Pembacaan Peta, Teknik Membaca Peta',
            NULL,
            '912.014 Pembacaan Peta, Teknik Membaca Peta',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Simbol-simbol peta, skala peta masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":5,"raw_title":"912.014 Pembacaan Peta, Teknik Membaca Peta"}]'::jsonb,
            5,
            'Simbol-simbol peta, skala peta masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.0284'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.0284',
            'Kompas',
            NULL,
            '912.0284 Kompas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":5,"raw_title":"912.0284 Kompas"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.598',
            'Peta Indonesia, Atlas Indonesia',
            NULL,
            '912.598 Peta Indonesia, Atlas Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Gunakan nomor 912.5981 - 912.5988332 untuk peta/atlas pulau, provinsi, kabupaten, dan kota-kota tertentu di Indonesia."},{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 3 halaman 873: tambahkan nomor dasar 912 notasi 598 - 59868 dari Tabel 2 atau"},{"type":"note","text":"598 - 5988332 dari Tabel 2 Perluasan Wilayah Indonesia untuk peta/atlas pulau, provinsi, kabupaten, dan kota-kota tertentu di"},{"type":"note","text":"Indonesia."},{"type":"note","text":"Keterangan: lebih direkomendasikan menggunakan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"note","text":"Peta Sumatera"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":5,"raw_title":"912.598 Peta Indonesia, Atlas Indonesia"},{"file":"Kelas 912.598.pdf","page":1,"raw_title":"912.598 Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"}]'::jsonb,
            5,
            'Gunakan nomor 912.5981 - 912.5988332 untuk peta/atlas pulau, provinsi, kabupaten, dan kota-kota tertentu di Indonesia.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 3 halaman 873: tambahkan nomor dasar 912 notasi 598 - 59868 dari Tabel 2 atau
598 - 5988332 dari Tabel 2 Perluasan Wilayah Indonesia untuk peta/atlas pulau, provinsi, kabupaten, dan kota-kota tertentu di
Indonesia.
Keterangan: lebih direkomendasikan menggunakan notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Peta Sumatera'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '913.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '913.01',
            'Geografi Prasejarah',
            NULL,
            '913.01 Geografi Prasejarah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '913' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":6,"raw_title":"913.01 Geografi Prasejarah"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '913.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '913.02',
            'Bumi pada Masa Prasejarah',
            NULL,
            '913.02 Bumi pada Masa Prasejarah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '913' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":6,"raw_title":"913.02 Bumi pada Masa Prasejarah"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '913.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '913.04',
            'Perjalanan Wisata di Dunia Kuno',
            NULL,
            '913.04 Perjalanan Wisata di Dunia Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '913' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"exclusion_note","text":"Jangan digunakan untuk perjalanan wisata di lokasi tertentu di dunia modern; kelaskan di 914.04 - 919.904 ."},{"type":"note","text":"Geografi dan Perjalanan Wisata di Eropa"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":6,"raw_title":"913.04 Perjalanan Wisata di Dunia Kuno"}]'::jsonb,
            6,
            'Jangan digunakan untuk perjalanan wisata di lokasi tertentu di dunia modern; kelaskan di 914.04 - 919.904 .
Geografi dan Perjalanan Wisata di Eropa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '914.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '914.04',
            'Perjalanan Wisata di Eropa',
            NULL,
            '914.04 Perjalanan Wisata di Eropa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '914' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Tempat wisata/pariwisata Eropa masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 3 halaman 875: tambahkan pada nomor dasar 91 notasi 4 - 49 dari Tabel 2 dan"},{"type":"note","text":"tambahkan dengan notasi -04."},{"type":"example","text":"Contoh: pariwisata Inggris 914.204 , pariwisata Jerman 914.304 , pariwisata Prancis 914.404 , pariwisata Italia 914.504 , pariwisata"},{"type":"note","text":"Belanda 914.9204 , dan lain-lain."},{"type":"note","text":"Geografi dan Perjalanan Wisata di Asia"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":6,"raw_title":"914.04 Perjalanan Wisata di Eropa"}]'::jsonb,
            6,
            'Tempat wisata/pariwisata Eropa masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 3 halaman 875: tambahkan pada nomor dasar 91 notasi 4 - 49 dari Tabel 2 dan
tambahkan dengan notasi -04.
Contoh: pariwisata Inggris 914.204 , pariwisata Jerman 914.304 , pariwisata Prancis 914.404 , pariwisata Italia 914.504 , pariwisata
Belanda 914.9204 , dan lain-lain.
Geografi dan Perjalanan Wisata di Asia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.04',
            'Perjalanan Wisata di Asia',
            NULL,
            '915.04 Perjalanan Wisata di Asia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Tempat wisata/pariwisata di Asia masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 3 halaman 875: tambahkan pada nomor dasar 91 notasi 5 - 59 dari Tabel 2 dan"},{"type":"note","text":"tambahkan dengan notasi -04."},{"type":"example","text":"Contoh: pariwisata Cina 915.104 , pariwisata Jepang 915.204 , pariwisata Saudi Arabia 915.3804 , pariwisata Malaysia 915.95104 , dan"},{"type":"note","text":"lain-lain."},{"type":"note","text":"Geografi dan Perjalanan Wisata di Indonesia dan di Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":7,"raw_title":"915.04 Perjalanan Wisata di Asia"}]'::jsonb,
            7,
            'Tempat wisata/pariwisata di Asia masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 3 halaman 875: tambahkan pada nomor dasar 91 notasi 5 - 59 dari Tabel 2 dan
tambahkan dengan notasi -04.
Contoh: pariwisata Cina 915.104 , pariwisata Jepang 915.204 , pariwisata Saudi Arabia 915.3804 , pariwisata Malaysia 915.95104 , dan
lain-lain.
Geografi dan Perjalanan Wisata di Indonesia dan di Daerah-daerah di Indonesia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98',
            'Geografi Indonesia',
            NULL,
            '915.98 Geografi Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Situs dan bangunan bersejarah di Indonesia masuk ke kelas ini."},{"type":"note","text":"Gunakan nomor 915.981 - 915.988332 untuk geografi pulau, provinsi, kabupaten, dan kota-kota tertentu di Indonesia."},{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Tambahkan pada nomor dasar 91 dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: situs dan bangunan bersejarah di Jakarta 915.9822 ."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":7,"raw_title":"915.98 Geografi Indonesia"},{"file":"Kelas 915.98.pdf","page":1,"raw_title":"915.98 Geografi Indonesia"}]'::jsonb,
            7,
            'Situs dan bangunan bersejarah di Indonesia masuk ke kelas ini.
Gunakan nomor 915.981 - 915.988332 untuk geografi pulau, provinsi, kabupaten, dan kota-kota tertentu di Indonesia.
Tambahkan pada nomor dasar 91 dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: situs dan bangunan bersejarah di Jakarta 915.9822 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.5983231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.5983231',
            'Geografi Kabupaten Pontianak',
            NULL,
            '915.5983231 Geografi Kabupaten Pontianak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mempawah Hilir, Toho, Sungai Pinyuh, Siantan, Sungai Kunyit, Mempawah Timur, Anjongan, Sadaniang, Segedong"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":103,"raw_title":"915.5983231 Geografi Kabupaten Pontianak"}]'::jsonb,
            103,
            'Begitu juga geografi Mempawah Hilir, Toho, Sungai Pinyuh, Siantan, Sungai Kunyit, Mempawah Timur, Anjongan, Sadaniang, Segedong'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '916.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '916.04',
            'Perjalanan Wisata di Afrika',
            NULL,
            '916.04 Perjalanan Wisata di Afrika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '916' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Tempat wisata/pariwisata di Afrika masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 3 halaman 875: tambahkan pada nomor dasar 91 notasi 6 - 69 dari Tabel 2 dan"},{"type":"note","text":"tambahkan dengan notasi -04."},{"type":"example","text":"Contoh: pariwisata Mesir 916.204 , pariwisata Republik Afrika Selatan 916.8204 , dan lain-lain."},{"type":"note","text":"Geografi dan Perjalanan Wisata di Amerika Utara"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":8,"raw_title":"916.04 Perjalanan Wisata di Afrika"}]'::jsonb,
            8,
            'Tempat wisata/pariwisata di Afrika masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 3 halaman 875: tambahkan pada nomor dasar 91 notasi 6 - 69 dari Tabel 2 dan
tambahkan dengan notasi -04.
Contoh: pariwisata Mesir 916.204 , pariwisata Republik Afrika Selatan 916.8204 , dan lain-lain.
Geografi dan Perjalanan Wisata di Amerika Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '917.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '917.3',
            'Geografi Amerika Serikat',
            NULL,
            '917.3 Geografi Amerika Serikat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '917' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":9,"raw_title":"917.3 Geografi Amerika Serikat"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '917.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '917.04',
            'Perjalanan Wisata di Amerika Utara',
            NULL,
            '917.04 Perjalanan Wisata di Amerika Utara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '917' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Tempat wisata/pariwisata di Amerika Utara masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 3 halaman 875: tambahkan pada nomor dasar 91 notasi 7 - 79 dari Tabel 2 dan"},{"type":"note","text":"tambahkan dengan notasi -04."},{"type":"example","text":"Contoh: pariwisata Kanada 917.104 , pariwisata Meksiko 917.204 , pariwisata Amerika Serikat 917.304 , dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":9,"raw_title":"917.04 Perjalanan Wisata di Amerika Utara"}]'::jsonb,
            9,
            'Tempat wisata/pariwisata di Amerika Utara masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 3 halaman 875: tambahkan pada nomor dasar 91 notasi 7 - 79 dari Tabel 2 dan
tambahkan dengan notasi -04.
Contoh: pariwisata Kanada 917.104 , pariwisata Meksiko 917.204 , pariwisata Amerika Serikat 917.304 , dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '917.4 - 917.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '917.4 - 917.98',
            'Geografi dan Perjalanan Wisata di Wilayah Tertentu di Amerika Serikat',
            NULL,
            '917.4 - 917.98 Geografi dan Perjalanan Wisata di Wilayah Tertentu di Amerika Serikat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '917' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Tambahkan pada nomor dasar 91 notasi 74 - 798 dari Tabel 2 ."},{"type":"example","text":"Contoh: geografi New York 917.47 (bukan 917.747); geografi Kalifornia 917.94 (bukan 917.794); dan lain-lain."},{"type":"note","text":"Tambahkan pada nomor dasar 91 notasi 74 - 798 dari Tabel 2 dan tambahkan dengan notasi -04 untuk perjalanan dan pariwisata."},{"type":"example","text":"Contoh: pariwisata New York 917.4704 ; pariwisata Kalifornia 917.9404 ; dan lain-lain."},{"type":"note","text":"Geografi dan Perjalanan Wisata di Amerika Selatan"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":9,"raw_title":"917.4 - 917.98 Geografi dan Perjalanan Wisata di Wilayah Tertentu di Amerika Serikat"}]'::jsonb,
            9,
            'Tambahkan pada nomor dasar 91 notasi 74 - 798 dari Tabel 2 .
Contoh: geografi New York 917.47 (bukan 917.747); geografi Kalifornia 917.94 (bukan 917.794); dan lain-lain.
Tambahkan pada nomor dasar 91 notasi 74 - 798 dari Tabel 2 dan tambahkan dengan notasi -04 untuk perjalanan dan pariwisata.
Contoh: pariwisata New York 917.4704 ; pariwisata Kalifornia 917.9404 ; dan lain-lain.
Geografi dan Perjalanan Wisata di Amerika Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '918.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '918.04',
            'Perjalanan di Amerika Selatan',
            NULL,
            '918.04 Perjalanan di Amerika Selatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '918' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Tempat wisata/pariwisata di Amerika Selatan masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 3 halaman 875: tambahkan pada nomor dasar 91 notasi 8 - 89 dari Tabel 2 dan"},{"type":"note","text":"tambahkan dengan notasi -04."},{"type":"example","text":"Contoh: pariwisata Brazil 918.104 , pariwisata Argentina 918.204 , dan lain-lain."},{"type":"note","text":"Geografi dan Perjalanan Wisata di Bagian Dunia Lainnya"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":9,"raw_title":"918.04 Perjalanan di Amerika Selatan"}]'::jsonb,
            9,
            'Tempat wisata/pariwisata di Amerika Selatan masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 3 halaman 875: tambahkan pada nomor dasar 91 notasi 8 - 89 dari Tabel 2 dan
tambahkan dengan notasi -04.
Contoh: pariwisata Brazil 918.104 , pariwisata Argentina 918.204 , dan lain-lain.
Geografi dan Perjalanan Wisata di Bagian Dunia Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '919.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '919.9',
            'Geografi Dunia Extraterrestrial',
            NULL,
            '919.9 Geografi Dunia Extraterrestrial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '919' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Geografi luar angkasa, geografi dunia lain bukan bagian dari Bumi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":10,"raw_title":"919.9 Geografi Dunia Extraterrestrial"}]'::jsonb,
            10,
            'Geografi luar angkasa, geografi dunia lain bukan bagian dari Bumi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.0091'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.0091',
            'Biografi dari Lokasi pada Umumnya',
            NULL,
            '920.0091 Biografi dari Lokasi pada Umumnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920.009' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 920.0091 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi dari negara-negara berkembang 920.0091724 (bukan 920.00911724)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":2,"raw_title":"920.0091 Biografi dari Lokasi pada Umumnya"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 920.0091 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 .
Contoh: biografi dari negara-negara berkembang 920.0091724 (bukan 920.00911724).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.209598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.209598',
            'Biografi Pustakawan dan Kolektor Buku dari Indonesia',
            NULL,
            '920.209598 Biografi Pustakawan dan Kolektor Buku dari Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi arsiparis dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 920.20 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi pustakawan dari Kabupaten Magetan 920.2095982835 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":3,"raw_title":"920.209598 Biografi Pustakawan dan Kolektor Buku dari Indonesia"}]'::jsonb,
            3,
            'Biografi arsiparis dari Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 920.20 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi pustakawan dari Kabupaten Magetan 920.2095982835 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '920.00929922'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '920.00929922',
            'Biografi Orang-orang Indonesia',
            NULL,
            '920.00929922 Biografi Orang-orang Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '920.009' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 920.00921 biografi orang-orang Indonesia."},{"type":"note","text":"Berdasarkan instruksi Tabel 5 DDC Edisi 23 Volume 1 halaman 694 notasi -1 dapat digunakan untuk etnis dan ras tertentu termasuk"},{"type":"note","text":"etnis dan ras Indonesia dan apabila notasi -1 digunakan untuk etnis dan ras Indonesia maka gunakan notasi -2 untuk etnis dan ras"},{"type":"note","text":"Amerika Utara."},{"type":"exclusion_note","text":"Jangan digunakan untuk koleksi biografi tokoh-tokoh dari Indonesia; kelaskan di 920.0598 ."},{"type":"note","text":"Koleksi Umum Biografi"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":2,"raw_title":"920.00929922 Biografi Orang-orang Indonesia"}]'::jsonb,
            2,
            'Nomor opsional: 920.00921 biografi orang-orang Indonesia.
Berdasarkan instruksi Tabel 5 DDC Edisi 23 Volume 1 halaman 694 notasi -1 dapat digunakan untuk etnis dan ras tertentu termasuk
etnis dan ras Indonesia dan apabila notasi -1 digunakan untuk etnis dan ras Indonesia maka gunakan notasi -2 untuk etnis dan ras
Amerika Utara.
Jangan digunakan untuk koleksi biografi tokoh-tokoh dari Indonesia; kelaskan di 920.0598 .
Koleksi Umum Biografi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '921.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '921.1',
            'Biografi Filsuf dan Psikolog dari Amerika Serikat dan Kanada',
            NULL,
            '921.1 Biografi Filsuf dan Psikolog dari Amerika Serikat dan Kanada',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '921' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":4,"raw_title":"921.1 Biografi Filsuf dan Psikolog dari Amerika Serikat dan Kanada"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '921.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '921.2',
            'Biografi Filsuf dan Psikolog dari Britania Raya',
            NULL,
            '921.2 Biografi Filsuf dan Psikolog dari Britania Raya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '921' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi filsuf dan psikolog dari Inggris, Skotlandia, Irlandia, dan Wales masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":4,"raw_title":"921.2 Biografi Filsuf dan Psikolog dari Britania Raya"}]'::jsonb,
            4,
            'Biografi filsuf dan psikolog dari Inggris, Skotlandia, Irlandia, dan Wales masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '921.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '921.3',
            'Biografi Filsuf dan Psikolog dari Jerman dan Austria',
            NULL,
            '921.3 Biografi Filsuf dan Psikolog dari Jerman dan Austria',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '921' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":5,"raw_title":"921.3 Biografi Filsuf dan Psikolog dari Jerman dan Austria"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '921.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '921.4',
            'Biografi Filsuf dan Psikolog dari Prancis',
            NULL,
            '921.4 Biografi Filsuf dan Psikolog dari Prancis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '921' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":5,"raw_title":"921.4 Biografi Filsuf dan Psikolog dari Prancis"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '921.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '921.5',
            'Biografi Filsuf dan Psikolog dari Italia',
            NULL,
            '921.5 Biografi Filsuf dan Psikolog dari Italia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '921' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":5,"raw_title":"921.5 Biografi Filsuf dan Psikolog dari Italia"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '921.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '921.6',
            'Biografi Filsuf dan Psikolog dari Spanyol dan Portugal',
            NULL,
            '921.6 Biografi Filsuf dan Psikolog dari Spanyol dan Portugal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '921' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":5,"raw_title":"921.6 Biografi Filsuf dan Psikolog dari Spanyol dan Portugal"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '921.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '921.7',
            'Biografi Filsuf dan Psikolog dari Rusia',
            NULL,
            '921.7 Biografi Filsuf dan Psikolog dari Rusia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '921' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":5,"raw_title":"921.7 Biografi Filsuf dan Psikolog dari Rusia"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '921.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '921.8',
            'Biografi Filsuf dan Psikolog dari Negara Barat Lainnya',
            NULL,
            '921.8 Biografi Filsuf dan Psikolog dari Negara Barat Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '921' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":5,"raw_title":"921.8 Biografi Filsuf dan Psikolog dari Negara Barat Lainnya"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '921.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '921.9',
            'Biografi Filsuf dan Psikolog Kuno, Biografi Filsuf dan Psikolog Abad Pertengahan, Biografi Filsuf dan Psikolog Timur',
            NULL,
            '921.9 Biografi Filsuf dan Psikolog Kuno, Biografi Filsuf dan Psikolog Abad Pertengahan, Biografi Filsuf dan Psikolog Timur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '921' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 921.9 dengan mengikuti angka 18 dalam 181 - 189 ."},{"type":"example","text":"Contoh: biografi ahli filsafat Tao 921.91114 (bukan 921.91811114); biografi ahli filsafat Aristoteles 921.95 (bukan 921.9185)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":5,"raw_title":"921.9 Biografi Filsuf dan Psikolog Kuno, Biografi Filsuf dan Psikolog Abad Pertengahan, Biografi Filsuf dan Psikolog Timur"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 921.9 dengan mengikuti angka 18 dalam 181 - 189 .
Contoh: biografi ahli filsafat Tao 921.91114 (bukan 921.91811114); biografi ahli filsafat Aristoteles 921.95 (bukan 921.9185).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.1',
            'Biografi Tokoh Gereja Masa Awal Kristen dan Biografi Tokoh Gereja-gereja Timur',
            NULL,
            '922.1 Biografi Tokoh Gereja Masa Awal Kristen dan Biografi Tokoh Gereja-gereja Timur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":5,"raw_title":"922.1 Biografi Tokoh Gereja Masa Awal Kristen dan Biografi Tokoh Gereja-gereja Timur"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.2',
            'Biografi Tokoh Katolik Roma',
            NULL,
            '922.2 Biografi Tokoh Katolik Roma',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":6,"raw_title":"922.2 Biografi Tokoh Katolik Roma"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.3',
            'Biografi Tokoh Anglikan',
            NULL,
            '922.3 Biografi Tokoh Anglikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":6,"raw_title":"922.3 Biografi Tokoh Anglikan"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.4',
            'Biografi Tokoh Lutheran, Biografi Tokoh Huguenots, Biografi Tokoh Protestan',
            NULL,
            '922.4 Biografi Tokoh Lutheran, Biografi Tokoh Huguenots, Biografi Tokoh Protestan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":6,"raw_title":"922.4 Biografi Tokoh Lutheran, Biografi Tokoh Huguenots, Biografi Tokoh Protestan"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.5',
            'Biografi Tokoh Presbiterian, Biografi Tokoh Kongregasionalis, Biografi Tokoh Gereja Reformasi Amerika',
            NULL,
            '922.5 Biografi Tokoh Presbiterian, Biografi Tokoh Kongregasionalis, Biografi Tokoh Gereja Reformasi Amerika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":6,"raw_title":"922.5 Biografi Tokoh Presbiterian, Biografi Tokoh Kongregasionalis, Biografi Tokoh Gereja Reformasi Amerika"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.6',
            'Biografi Tokoh Gereja Baptis, Biografi Tokoh Advent',
            NULL,
            '922.6 Biografi Tokoh Gereja Baptis, Biografi Tokoh Advent',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":6,"raw_title":"922.6 Biografi Tokoh Gereja Baptis, Biografi Tokoh Advent"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.7',
            'Biografi Tokoh Gereja Metodis',
            NULL,
            '922.7 Biografi Tokoh Gereja Metodis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":6,"raw_title":"922.7 Biografi Tokoh Gereja Metodis"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.24 - 922.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.24 - 922.29',
            'Biografi Tokoh Katolik Roma dari Lokasi Tertentu di Dunia Modern',
            NULL,
            '922.24 - 922.29 Biografi Tokoh Katolik Roma dari Lokasi Tertentu di Dunia Modern',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 922.2 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi tokoh Katolik Roma dari Kanada 922.271 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":6,"raw_title":"922.24 - 922.29 Biografi Tokoh Katolik Roma dari Lokasi Tertentu di Dunia Modern"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 922.2 notasi 4 - 9 dari Tabel 2 .
Contoh: biografi tokoh Katolik Roma dari Kanada 922.271 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.81',
            'Biografi Tokoh Gereja Unitarian dan Universalis',
            NULL,
            '922.81 Biografi Tokoh Gereja Unitarian dan Universalis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":6,"raw_title":"922.81 Biografi Tokoh Gereja Unitarian dan Universalis"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.83',
            'Biografi Tokoh Gereja Mormons',
            NULL,
            '922.83 Biografi Tokoh Gereja Mormons',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":6,"raw_title":"922.83 Biografi Tokoh Gereja Mormons"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.84',
            'Biografi Tokoh Swedenborgianisme',
            NULL,
            '922.84 Biografi Tokoh Swedenborgianisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":7,"raw_title":"922.84 Biografi Tokoh Swedenborgianisme"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.85',
            'Biografi Tokoh Gereja Saintis',
            NULL,
            '922.85 Biografi Tokoh Gereja Saintis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":7,"raw_title":"922.85 Biografi Tokoh Gereja Saintis"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.86',
            'Biografi Tokoh Gereja Quaker',
            NULL,
            '922.86 Biografi Tokoh Gereja Quaker',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":7,"raw_title":"922.86 Biografi Tokoh Gereja Quaker"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.87',
            'Biografi Tokoh Gereja Mennonit',
            NULL,
            '922.87 Biografi Tokoh Gereja Mennonit',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":7,"raw_title":"922.87 Biografi Tokoh Gereja Mennonit"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.88',
            'Biografi Tokoh Gereja Shaker',
            NULL,
            '922.88 Biografi Tokoh Gereja Shaker',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":7,"raw_title":"922.88 Biografi Tokoh Gereja Shaker"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.89',
            'Biografi Tokoh Denominasi dan Sekte Kristen Lainnya',
            NULL,
            '922.89 Biografi Tokoh Denominasi dan Sekte Kristen Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":7,"raw_title":"922.89 Biografi Tokoh Denominasi dan Sekte Kristen Lainnya"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.91',
            'Biografi Tokoh Ateis',
            NULL,
            '922.91 Biografi Tokoh Ateis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":7,"raw_title":"922.91 Biografi Tokoh Ateis"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.95',
            'Biografi Tokoh Agama Zoroaster',
            NULL,
            '922.95 Biografi Tokoh Agama Zoroaster',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":7,"raw_title":"922.95 Biografi Tokoh Agama Zoroaster"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.96',
            'Biografi Tokoh Agama Yahudi',
            NULL,
            '922.96 Biografi Tokoh Agama Yahudi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":7,"raw_title":"922.96 Biografi Tokoh Agama Yahudi"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.97',
            'Biografi Tokoh Agama Islam',
            NULL,
            '922.97 Biografi Tokoh Agama Islam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 297.092, 297.98, atau 2X9.8 biografi tokoh agama Islam."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":7,"raw_title":"922.97 Biografi Tokoh Agama Islam"}]'::jsonb,
            7,
            'Nomor opsional: 297.092, 297.98, atau 2X9.8 biografi tokoh agama Islam.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.99',
            'Biografi Tokoh Agama-agama Lainnya',
            NULL,
            '922.99 Biografi Tokoh Agama-agama Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi tokoh-tokoh Konfusiunisme, Kong Hu Chu, Taoisme, Shinto, dan lain-lain masuk ke kelas ini."},{"type":"note","text":"Begitu juga biografi tokoh Aliran Kepercayaan kepada Tuhan Yang Maha Esa."},{"type":"note","text":"Biografi Ahli Ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":8,"raw_title":"922.99 Biografi Tokoh Agama-agama Lainnya"}]'::jsonb,
            8,
            'Biografi tokoh-tokoh Konfusiunisme, Kong Hu Chu, Taoisme, Shinto, dan lain-lain masuk ke kelas ini.
Begitu juga biografi tokoh Aliran Kepercayaan kepada Tuhan Yang Maha Esa.
Biografi Ahli Ilmu Sosial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.943'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.943',
            'Biografi Tokoh Agama Buddha',
            NULL,
            '922.943 Biografi Tokoh Agama Buddha',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":7,"raw_title":"922.943 Biografi Tokoh Agama Buddha"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.944'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.944',
            'Biografi Tokoh Agama Jaini',
            NULL,
            '922.944 Biografi Tokoh Agama Jaini',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":7,"raw_title":"922.944 Biografi Tokoh Agama Jaini"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.945'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.945',
            'Biografi Tokoh Agama Hindu',
            NULL,
            '922.945 Biografi Tokoh Agama Hindu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":7,"raw_title":"922.945 Biografi Tokoh Agama Hindu"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '922.946'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '922.946',
            'Biografi Tokoh Agama Sikh',
            NULL,
            '922.946 Biografi Tokoh Agama Sikh',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":7,"raw_title":"922.946 Biografi Tokoh Agama Sikh"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.1',
            'Biografi Kepala Negara',
            NULL,
            '923.1 Biografi Kepala Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi presiden, biografi raja dan ratu, biografi kaisar, biografi sultan, biografi perdana menteri masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 923.1 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi Kanselir Jerman 923.143 , biografi Presiden Prancis 923.144 , biografi Kaisar Jepang 923.152 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":8,"raw_title":"923.1 Biografi Kepala Negara"}]'::jsonb,
            8,
            'Biografi presiden, biografi raja dan ratu, biografi kaisar, biografi sultan, biografi perdana menteri masuk ke kelas ini.
Tambahkan pada nomor dasar 923.1 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi Kanselir Jerman 923.143 , biografi Presiden Prancis 923.144 , biografi Kaisar Jepang 923.152 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.2',
            'Biografi Politikus, Biografi Politisi, Biogragi Ahli Politik, Biografi Ahli Pemerintahan',
            NULL,
            '923.2 Biografi Politikus, Biografi Politisi, Biogragi Ahli Politik, Biografi Ahli Pemerintahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi negarawan, biografi legislator, biografi senator, biografi anggota dewan, biografi duta, biografi diplomat, biografi gubernur,"},{"type":"note","text":"biografi walikota, biografi bupati masuk ke kelas ini."},{"type":"note","text":"Begitu juga biografi wakil presiden."},{"type":"note","text":"Tambahkan pada nomor dasar 923.2 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi anggota senat di Kalifornia 923.2794 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":8,"raw_title":"923.2 Biografi Politikus, Biografi Politisi, Biogragi Ahli Politik, Biografi Ahli Pemerintahan"}]'::jsonb,
            8,
            'Biografi negarawan, biografi legislator, biografi senator, biografi anggota dewan, biografi duta, biografi diplomat, biografi gubernur,
biografi walikota, biografi bupati masuk ke kelas ini.
Begitu juga biografi wakil presiden.
Tambahkan pada nomor dasar 923.2 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi anggota senat di Kalifornia 923.2794 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.3',
            'Biografi Ekonom, Biografi Ahli Ekonomi',
            NULL,
            '923.3 Biografi Ekonom, Biografi Ahli Ekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 330.092 ekonom, ahli ekonomi."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":9,"raw_title":"923.3 Biografi Ekonom, Biografi Ahli Ekonomi"}]'::jsonb,
            9,
            'Nomor opsional: 330.092 ekonom, ahli ekonomi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.5',
            'Biografi Ahli Administrasi Negara, Biografi Ahli Militer',
            NULL,
            '923.5 Biografi Ahli Administrasi Negara, Biografi Ahli Militer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 351.092 ahli administrasi negara."},{"type":"note","text":"Nomor opsional: 355.0092 ahli militer."},{"type":"note","text":"Biografi panglima perang, biografi jenderal masuk ke kelas ini."},{"type":"note","text":"Begitu juga biografi pahlawan, biografi pejuang."},{"type":"note","text":"Tambahkan pada nomor dasar 923.5 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli militer dari Amerika Serikat 923.573 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":10,"raw_title":"923.5 Biografi Ahli Administrasi Negara, Biografi Ahli Militer"}]'::jsonb,
            10,
            'Nomor opsional: 351.092 ahli administrasi negara.
Nomor opsional: 355.0092 ahli militer.
Biografi panglima perang, biografi jenderal masuk ke kelas ini.
Begitu juga biografi pahlawan, biografi pejuang.
Tambahkan pada nomor dasar 923.5 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli militer dari Amerika Serikat 923.573 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.6',
            'Biografi Dermawan, Biografi Tokoh Humaniora, Biografi Reformis',
            NULL,
            '923.6 Biografi Dermawan, Biografi Tokoh Humaniora, Biografi Reformis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi tokoh gerakan reformasi masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 923.6 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi tokoh reformasi Afrika Selatan 923.668 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":11,"raw_title":"923.6 Biografi Dermawan, Biografi Tokoh Humaniora, Biografi Reformis"}]'::jsonb,
            11,
            'Biografi tokoh gerakan reformasi masuk ke kelas ini.
Tambahkan pada nomor dasar 923.6 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi tokoh reformasi Afrika Selatan 923.668 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.7',
            'Biografi Ahli Pendidikan, Biografi Tokoh Pendidikan',
            NULL,
            '923.7 Biografi Ahli Pendidikan, Biografi Tokoh Pendidikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 370.92 ahli pendidikan, tokoh pendidikan."},{"type":"note","text":"Biografi pendidik, biografi guru masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 923.7 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi tokoh pendidikan India 923.754 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":11,"raw_title":"923.7 Biografi Ahli Pendidikan, Biografi Tokoh Pendidikan"}]'::jsonb,
            11,
            'Nomor opsional: 370.92 ahli pendidikan, tokoh pendidikan.
Biografi pendidik, biografi guru masuk ke kelas ini.
Tambahkan pada nomor dasar 923.7 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi tokoh pendidikan India 923.754 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.8',
            'Biografi Ahli Perdagangan, Biografi Ahli Komunikasi, Biografi Ahli Transportasi',
            NULL,
            '923.8 Biografi Ahli Perdagangan, Biografi Ahli Komunikasi, Biografi Ahli Transportasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 380.92 ahli perdagangan, ahli komunikasi, ahli transportasi."},{"type":"note","text":"Tambahkan pada nomor dasar 923.8 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi tokoh perdagangan, komunikasi, dan transportasi dari Australia 923.894 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":12,"raw_title":"923.8 Biografi Ahli Perdagangan, Biografi Ahli Komunikasi, Biografi Ahli Transportasi"}]'::jsonb,
            12,
            'Nomor opsional: 380.92 ahli perdagangan, ahli komunikasi, ahli transportasi.
Tambahkan pada nomor dasar 923.8 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi tokoh perdagangan, komunikasi, dan transportasi dari Australia 923.894 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.9',
            'Geografer, Biografi Ahli Geografi, Biografi Penjelajah, Biografi Pionir, Biografi Petualang, Biografi Penakluk',
            NULL,
            '923.9 Geografer, Biografi Ahli Geografi, Biografi Penjelajah, Biografi Pionir, Biografi Petualang, Biografi Penakluk',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 910.92 ahli geografi, penjelajah, pionir, petualang, penakluk."},{"type":"note","text":"Biografi turis, wisatawan, pelancong masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 923.9 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi penjelajah dari Norwegia 923.9481 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":12,"raw_title":"923.9 Geografer, Biografi Ahli Geografi, Biografi Penjelajah, Biografi Pionir, Biografi Petualang, Biografi Penakluk"}]'::jsonb,
            12,
            'Nomor opsional: 910.92 ahli geografi, penjelajah, pionir, petualang, penakluk.
Biografi turis, wisatawan, pelancong masuk ke kelas ini.
Tambahkan pada nomor dasar 923.9 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi penjelajah dari Norwegia 923.9481 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.33 - 923.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.33 - 923.39',
            'Biografi Ekonom dari Lokasi Tertentu',
            NULL,
            '923.33 - 923.39 Biografi Ekonom dari Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 923.3 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ekonom dari Boston 923.374461 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":9,"raw_title":"923.33 - 923.39 Biografi Ekonom dari Lokasi Tertentu"}]'::jsonb,
            9,
            'Tambahkan pada nomor dasar 923.3 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ekonom dari Boston 923.374461 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.41',
            'Biografi Pelaku Kejahatan',
            NULL,
            '923.41 Biografi Pelaku Kejahatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi penjahat, biografi pelaku kriminal masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 923.41 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi gangster dan pelaku kriminal di Manhattan 923.417471 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":10,"raw_title":"923.41 Biografi Pelaku Kejahatan"}]'::jsonb,
            10,
            'Biografi penjahat, biografi pelaku kriminal masuk ke kelas ini.
Tambahkan pada nomor dasar 923.41 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi gangster dan pelaku kriminal di Manhattan 923.417471 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.43 - 923.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.43 - 923.49',
            'Biografi Ahli Hukum',
            NULL,
            '923.43 - 923.49 Biografi Ahli Hukum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 340.092 ahli hukum."},{"type":"note","text":"Biografi hakim, biografi jaksa, biografi advokat, biografi pengacara, biografi notaris masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 923.4 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli hukum dari Sydney 923.49441 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":10,"raw_title":"923.43 - 923.49 Biografi Ahli Hukum"}]'::jsonb,
            10,
            'Nomor opsional: 340.092 ahli hukum.
Biografi hakim, biografi jaksa, biografi advokat, biografi pengacara, biografi notaris masuk ke kelas ini.
Tambahkan pada nomor dasar 923.4 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli hukum dari Sydney 923.49441 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '923.4598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '923.4598',
            'Biografi Ahli Hukum Indonesia',
            NULL,
            '923.4598 Biografi Ahli Hukum Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '923' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi hakim, biografi jaksa, biografi advokat, biografi pengacara dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 923.4 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi hakim di Jakarta Pusat 923.4598221 , biografi jaksa di Palangka Raya 923.45983441 , biografi pengacara di Kota"},{"type":"note","text":"Gorontalo 923.45984312 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":10,"raw_title":"923.4598 Biografi Ahli Hukum Indonesia"}]'::jsonb,
            10,
            'Biografi hakim, biografi jaksa, biografi advokat, biografi pengacara dari Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 923.4 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi hakim di Jakarta Pusat 923.4598221 , biografi jaksa di Palangka Raya 923.45983441 , biografi pengacara di Kota
Gorontalo 923.45984312 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '924.99221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '924.99221',
            'Biografi Ahli Bahasa Indonesia',
            NULL,
            '924.99221 Biografi Ahli Bahasa Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '924' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 924.1 biografi ahli bahasa Indonesia."},{"type":"note","text":"Berdasarkan instruksi Tabel 6 DDC Edisi 23 halaman 728 Option B notasi -1 dapat digunakan untuk bahasa tertentu termasuk bahasa"},{"type":"note","text":"Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa."},{"type":"note","text":"Lebih direkomendasikan menggunakan 924.99221 untuk biografi ahli bahasa Indonesia."},{"type":"note","text":"Biografi Ahli Sains"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":13,"raw_title":"924.99221 Biografi Ahli Bahasa Indonesia"}]'::jsonb,
            13,
            'Nomor opsional: 924.1 biografi ahli bahasa Indonesia.
Berdasarkan instruksi Tabel 6 DDC Edisi 23 halaman 728 Option B notasi -1 dapat digunakan untuk bahasa tertentu termasuk bahasa
Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa.
Lebih direkomendasikan menggunakan 924.99221 untuk biografi ahli bahasa Indonesia.
Biografi Ahli Sains'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.1',
            'Biografi Matematikawan, Biografi Ahli Matematika',
            NULL,
            '925.1 Biografi Matematikawan, Biografi Ahli Matematika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 510.92 matematikawan, ahli matematika."},{"type":"note","text":"Tambahkan pada nomor dasar 925.1 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi matematikawan Brazil 925.181 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.1 dengan mengikuti angka 5 dalam 510 - 519 ."},{"type":"example","text":"Contoh: biografi ahli aljabar 925.12 (bukan 925.512)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":14,"raw_title":"925.1 Biografi Matematikawan, Biografi Ahli Matematika"}]'::jsonb,
            14,
            'Nomor opsional: 510.92 matematikawan, ahli matematika.
Tambahkan pada nomor dasar 925.1 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi matematikawan Brazil 925.181 .
Tambahkan pada nomor dasar 925.1 dengan mengikuti angka 5 dalam 510 - 519 .
Contoh: biografi ahli aljabar 925.12 (bukan 925.512).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.2',
            'Biografi Astronom dan Ahli Astronomi, Biografi Angkasawan',
            NULL,
            '925.2 Biografi Astronom dan Ahli Astronomi, Biografi Angkasawan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 520.92 astronom, ahli astronomi, angkasawan."},{"type":"note","text":"Tambahkan pada nomor dasar 925.2 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi astronom Malaysia 925.25951 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.2 dengan mengikuti angka 5 dalam 520 - 529 ."},{"type":"example","text":"Contoh: biografi ahli astrofisika 925.2301 (bukan 925.52301)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":14,"raw_title":"925.2 Biografi Astronom dan Ahli Astronomi, Biografi Angkasawan"}]'::jsonb,
            14,
            'Nomor opsional: 520.92 astronom, ahli astronomi, angkasawan.
Tambahkan pada nomor dasar 925.2 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi astronom Malaysia 925.25951 .
Tambahkan pada nomor dasar 925.2 dengan mengikuti angka 5 dalam 520 - 529 .
Contoh: biografi ahli astrofisika 925.2301 (bukan 925.52301).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.3',
            'Biografi Fisikawan dan Ahli Fisika',
            NULL,
            '925.3 Biografi Fisikawan dan Ahli Fisika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 530.92 fisikawan, ahli fisika."},{"type":"note","text":"Tambahkan pada nomor dasar 925.3 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi fisikawan Washington 925.3797 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.3 dengan mengikuti angka 5 dalam 530 - 539 ."},{"type":"example","text":"Contoh: biografi ahli mekanika fluida 925.32 (bukan 925.532)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":15,"raw_title":"925.3 Biografi Fisikawan dan Ahli Fisika"}]'::jsonb,
            15,
            'Nomor opsional: 530.92 fisikawan, ahli fisika.
Tambahkan pada nomor dasar 925.3 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi fisikawan Washington 925.3797 .
Tambahkan pada nomor dasar 925.3 dengan mengikuti angka 5 dalam 530 - 539 .
Contoh: biografi ahli mekanika fluida 925.32 (bukan 925.532).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.4',
            'Biografi Kimiawan dan Ahli Kimia',
            NULL,
            '925.4 Biografi Kimiawan dan Ahli Kimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 540.92 kimiawan, ahli kimia."},{"type":"note","text":"Tambahkan pada nomor dasar 925.4 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi kimiawan Turki 925.4561 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.4 dengan mengikuti angka 5 dalam 540 - 549 ."},{"type":"example","text":"Contoh: biografi ahli mikrokimia 925.4322 (bukan 925.54322)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":15,"raw_title":"925.4 Biografi Kimiawan dan Ahli Kimia"}]'::jsonb,
            15,
            'Nomor opsional: 540.92 kimiawan, ahli kimia.
Tambahkan pada nomor dasar 925.4 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi kimiawan Turki 925.4561 .
Tambahkan pada nomor dasar 925.4 dengan mengikuti angka 5 dalam 540 - 549 .
Contoh: biografi ahli mikrokimia 925.4322 (bukan 925.54322).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.6',
            'Biografi Ahli Paleontologi Paleozoologi',
            NULL,
            '925.6 Biografi Ahli Paleontologi Paleozoologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 560.92 ahli paleontologi, ahli paleozoologi, ahli paleologi."},{"type":"note","text":"Biografi paleontologis, biografi paleozoologis, biografi paleologis, biografi ahli paleontologi, biografi ahli paleozoologi, biografi ahli"},{"type":"note","text":"paleologi masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 925.6 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli paleontologi paleozoologi dari Hong Kong 925.65125 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.6 dengan mengikuti angka 5 dalam 560 - 569 ."},{"type":"example","text":"Contoh: biografi ahli paleobotani 925.61 (bukan 925.561)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":16,"raw_title":"925.6 Biografi Ahli Paleontologi Paleozoologi"}]'::jsonb,
            16,
            'Nomor opsional: 560.92 ahli paleontologi, ahli paleozoologi, ahli paleologi.
Biografi paleontologis, biografi paleozoologis, biografi paleologis, biografi ahli paleontologi, biografi ahli paleozoologi, biografi ahli
paleologi masuk ke kelas ini.
Tambahkan pada nomor dasar 925.6 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli paleontologi paleozoologi dari Hong Kong 925.65125 .
Tambahkan pada nomor dasar 925.6 dengan mengikuti angka 5 dalam 560 - 569 .
Contoh: biografi ahli paleobotani 925.61 (bukan 925.561).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.7',
            'Biografi Ahli Biologi',
            NULL,
            '925.7 Biografi Ahli Biologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 570.92 ahli biologi."},{"type":"note","text":"Tambahkan pada nomor dasar 925.7 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli biologi dari Mesopotamia 925.735 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.7 dengan mengikuti angka 5 dalam 570 - 579 ."},{"type":"example","text":"Contoh: biografi ahli ekologi 925.77 (bukan 925.577)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":17,"raw_title":"925.7 Biografi Ahli Biologi"}]'::jsonb,
            17,
            'Nomor opsional: 570.92 ahli biologi.
Tambahkan pada nomor dasar 925.7 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli biologi dari Mesopotamia 925.735 .
Tambahkan pada nomor dasar 925.7 dengan mengikuti angka 5 dalam 570 - 579 .
Contoh: biografi ahli ekologi 925.77 (bukan 925.577).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.8',
            'Biografi Ahli Botani dan Ahli Ilmu Tumbuhan',
            NULL,
            '925.8 Biografi Ahli Botani dan Ahli Ilmu Tumbuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 580.92 ahli botani, ahli ilmu tumbuhan."},{"type":"note","text":"Biografi ahli ilmu tanaman, biografi ahli flora masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 925.8 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli botani dari Yunani kuno 925.838 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.8 dengan mengikuti angka 5 dalam 580 - 589 ."},{"type":"example","text":"Contoh: biografi ahli pteridofita 925.87 (bukan 925.587)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":17,"raw_title":"925.8 Biografi Ahli Botani dan Ahli Ilmu Tumbuhan"}]'::jsonb,
            17,
            'Nomor opsional: 580.92 ahli botani, ahli ilmu tumbuhan.
Biografi ahli ilmu tanaman, biografi ahli flora masuk ke kelas ini.
Tambahkan pada nomor dasar 925.8 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli botani dari Yunani kuno 925.838 .
Tambahkan pada nomor dasar 925.8 dengan mengikuti angka 5 dalam 580 - 589 .
Contoh: biografi ahli pteridofita 925.87 (bukan 925.587).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.9',
            'Biografi Ahli Zoologi dan Ahli Ilmu Hewan',
            NULL,
            '925.9 Biografi Ahli Zoologi dan Ahli Ilmu Hewan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 590.92 ahli zoologi, ahli ilmu hewan."},{"type":"note","text":"Biografi ahli zoologi, biografi ahli ilmu hewan, biografi ahli ilmu binatang, biografi ahli fauna, biografi ahli satwa masuk ke kelas ini."},{"type":"note","text":"Begitu juga biografi pawang hewan, biografi pawang binatang."},{"type":"note","text":"Tambahkan pada nomor dasar 925.9 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli zoologi dari Thailand 925.9593 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.9 dengan mengikuti angka 5 dalam 590 - 599 ."},{"type":"example","text":"Contoh: biografi ahli entomologi 925.957 (bukan 925.5957)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":18,"raw_title":"925.9 Biografi Ahli Zoologi dan Ahli Ilmu Hewan"}]'::jsonb,
            18,
            'Nomor opsional: 590.92 ahli zoologi, ahli ilmu hewan.
Biografi ahli zoologi, biografi ahli ilmu hewan, biografi ahli ilmu binatang, biografi ahli fauna, biografi ahli satwa masuk ke kelas ini.
Begitu juga biografi pawang hewan, biografi pawang binatang.
Tambahkan pada nomor dasar 925.9 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli zoologi dari Thailand 925.9593 .
Tambahkan pada nomor dasar 925.9 dengan mengikuti angka 5 dalam 590 - 599 .
Contoh: biografi ahli entomologi 925.957 (bukan 925.5957).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.51',
            'Biografi Geologis dan Ahli Ilmu Bumi, Biografi Ahli Geologi',
            NULL,
            '925.51 Biografi Geologis dan Ahli Ilmu Bumi, Biografi Ahli Geologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 551.092 geologis, ahli ilmu bumi."},{"type":"note","text":"Tambahkan pada nomor dasar 925.5 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli geologi dari Korea Selatan 925.55195 ."},{"type":"note","text":"Tambahkan pada nomor dasar 925.5 dengan mengikuti angka 5 dalam 550 - 559 ."},{"type":"example","text":"Contoh: biografi ahli volkanologi 925.5121 (bukan 925.55121)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":16,"raw_title":"925.51 Biografi Geologis dan Ahli Ilmu Bumi, Biografi Ahli Geologi"}]'::jsonb,
            16,
            'Nomor opsional: 551.092 geologis, ahli ilmu bumi.
Tambahkan pada nomor dasar 925.5 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli geologi dari Korea Selatan 925.55195 .
Tambahkan pada nomor dasar 925.5 dengan mengikuti angka 5 dalam 550 - 559 .
Contoh: biografi ahli volkanologi 925.5121 (bukan 925.55121).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '925.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '925.598',
            'Biografi Ahli Sains dari Indonesia',
            NULL,
            '925.598 Biografi Ahli Sains dari Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '925' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi ilmuwan dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 925 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi ilmuwan dari Lhokseumawe 925.5985981142 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":13,"raw_title":"925.598 Biografi Ahli Sains dari Indonesia"}]'::jsonb,
            13,
            'Biografi ilmuwan dari Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 925 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi ilmuwan dari Lhokseumawe 925.5985981142 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.1',
            'Biografi Ahli Medis, Ahli Kedokteran, dan Kesehatan',
            NULL,
            '926.1 Biografi Ahli Medis, Ahli Kedokteran, dan Kesehatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 610.92 ahli medis, ahli kedokteran dan kesehatan."},{"type":"note","text":"Biografi dokter, biografi petugas medis, biografi perawat, biografi suster masuk ke kelas ini."},{"type":"note","text":"Begitu juga biografi tabib, sinshe, dan tenaga medis tradisional lainnya."},{"type":"note","text":"Tambahkan pada nomor dasar 926.1 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli kedokteran dan kesehatan dari Singapura 926.15957 , biografi ahli pengobatan tradisional dari Cina Tiongkok"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":19,"raw_title":"926.1 Biografi Ahli Medis, Ahli Kedokteran, dan Kesehatan"}]'::jsonb,
            19,
            'Nomor opsional: 610.92 ahli medis, ahli kedokteran dan kesehatan.
Biografi dokter, biografi petugas medis, biografi perawat, biografi suster masuk ke kelas ini.
Begitu juga biografi tabib, sinshe, dan tenaga medis tradisional lainnya.
Tambahkan pada nomor dasar 926.1 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli kedokteran dan kesehatan dari Singapura 926.15957 , biografi ahli pengobatan tradisional dari Cina Tiongkok'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.2',
            'Biografi Engineer dan Ahli Teknik',
            NULL,
            '926.2 Biografi Engineer dan Ahli Teknik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 620.0092 ahli teknik, engineer, insinyur."},{"type":"note","text":"Biografi insinyur masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 926.2 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli teknik dari Selandia Baru 926.293 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.2 dengan mengikuti angka 6 dalam 620 - 629 ."},{"type":"example","text":"Contoh: biografi ahli otomotif 926.292 (bukan 926.6292)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":19,"raw_title":"926.2 Biografi Engineer dan Ahli Teknik"}]'::jsonb,
            19,
            'Nomor opsional: 620.0092 ahli teknik, engineer, insinyur.
Biografi insinyur masuk ke kelas ini.
Tambahkan pada nomor dasar 926.2 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli teknik dari Selandia Baru 926.293 .
Tambahkan pada nomor dasar 926.2 dengan mengikuti angka 6 dalam 620 - 629 .
Contoh: biografi ahli otomotif 926.292 (bukan 926.6292).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.3',
            'Biografi Ahli Pertanian dan Perkebunan',
            NULL,
            '926.3 Biografi Ahli Pertanian dan Perkebunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 630.92 ahli pertanian."},{"type":"note","text":"Nomor opsional: 635.092 ahli perkebunan."},{"type":"note","text":"Biografi petani, biografi pekebun, biografi florist, biografi ahli taman masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 926.3 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli pertanian dan perkebunan dari Sabah 926.35953 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.3 dengan mengikuti angka 6 dalam 630 - 639 ."},{"type":"example","text":"Contoh: biografi nelayan 926.392 (bukan 926.6392)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":20,"raw_title":"926.3 Biografi Ahli Pertanian dan Perkebunan"}]'::jsonb,
            20,
            'Nomor opsional: 630.92 ahli pertanian.
Nomor opsional: 635.092 ahli perkebunan.
Biografi petani, biografi pekebun, biografi florist, biografi ahli taman masuk ke kelas ini.
Tambahkan pada nomor dasar 926.3 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli pertanian dan perkebunan dari Sabah 926.35953 .
Tambahkan pada nomor dasar 926.3 dengan mengikuti angka 6 dalam 630 - 639 .
Contoh: biografi nelayan 926.392 (bukan 926.6392).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.4',
            'Biografi Ahli Manajemen Rumah Tangga',
            NULL,
            '926.4 Biografi Ahli Manajemen Rumah Tangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 640.92 ahli manajemen rumah tangga."},{"type":"note","text":"Biografi ahli masalah rumah tangga masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 926.4 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli manajemen rumah tangga dari Manila Filipina 926.459916 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.4 dengan mengikuti angka 6 dalam 640 - 649 ."},{"type":"example","text":"Contoh: biografi ahli masakan 926.415 (bukan 926.6415)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":21,"raw_title":"926.4 Biografi Ahli Manajemen Rumah Tangga"}]'::jsonb,
            21,
            'Nomor opsional: 640.92 ahli manajemen rumah tangga.
Biografi ahli masalah rumah tangga masuk ke kelas ini.
Tambahkan pada nomor dasar 926.4 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli manajemen rumah tangga dari Manila Filipina 926.459916 .
Tambahkan pada nomor dasar 926.4 dengan mengikuti angka 6 dalam 640 - 649 .
Contoh: biografi ahli masakan 926.415 (bukan 926.6415).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.5',
            'Biografi Ahli Manajemen dan Bisnis',
            NULL,
            '926.5 Biografi Ahli Manajemen dan Bisnis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 650.092 ahli manajemen dan bisnis."},{"type":"note","text":"Tambahkan pada nomor dasar 926.5 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli manajemen dari Paris 926.54436 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.5 dengan mengikuti angka 6 dalam 650 - 659 ."},{"type":"example","text":"Contoh: biografi akuntan 926.57 (bukan 926.657), biografi manager 926.58 (bukan 926.658)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":21,"raw_title":"926.5 Biografi Ahli Manajemen dan Bisnis"}]'::jsonb,
            21,
            'Nomor opsional: 650.092 ahli manajemen dan bisnis.
Tambahkan pada nomor dasar 926.5 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli manajemen dari Paris 926.54436 .
Tambahkan pada nomor dasar 926.5 dengan mengikuti angka 6 dalam 650 - 659 .
Contoh: biografi akuntan 926.57 (bukan 926.657), biografi manager 926.58 (bukan 926.658).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.6',
            'Biografi Ahli Teknologi Kimia dan Ahli Teknik Kimia',
            NULL,
            '926.6 Biografi Ahli Teknologi Kimia dan Ahli Teknik Kimia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 660.092 ahli teknologi kimia, ahli teknik kimia."},{"type":"note","text":"Tambahkan pada nomor dasar 926.6 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli teknologi kimia dari Korea Utara 926.65193 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.6 dengan mengikuti angka 6 dalam 660 - 669 ."},{"type":"example","text":"Contoh: biografi ahli metalurgi 926.69 (bukan 926.669)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":22,"raw_title":"926.6 Biografi Ahli Teknologi Kimia dan Ahli Teknik Kimia"}]'::jsonb,
            22,
            'Nomor opsional: 660.092 ahli teknologi kimia, ahli teknik kimia.
Tambahkan pada nomor dasar 926.6 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli teknologi kimia dari Korea Utara 926.65193 .
Tambahkan pada nomor dasar 926.6 dengan mengikuti angka 6 dalam 660 - 669 .
Contoh: biografi ahli metalurgi 926.69 (bukan 926.669).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.7',
            'Biografi Ahli Manufaktur dan Ahli Perpabrikan',
            NULL,
            '926.7 Biografi Ahli Manufaktur dan Ahli Perpabrikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 670.92 ahli manufaktur, ahli perpabrikan."},{"type":"note","text":"Tambahkan pada nomor dasar 926.7 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli manufaktur dari Tokyo Jepang 926.752135 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.7 dengan mengikuti angka 6 dalam 670 - 679 ."},{"type":"example","text":"Contoh: biografi ahli tekstil 926.77 (bukan 926.677)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":22,"raw_title":"926.7 Biografi Ahli Manufaktur dan Ahli Perpabrikan"}]'::jsonb,
            22,
            'Nomor opsional: 670.92 ahli manufaktur, ahli perpabrikan.
Tambahkan pada nomor dasar 926.7 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli manufaktur dari Tokyo Jepang 926.752135 .
Tambahkan pada nomor dasar 926.7 dengan mengikuti angka 6 dalam 670 - 679 .
Contoh: biografi ahli tekstil 926.77 (bukan 926.677).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.8',
            'Biografi Ahli Produksi untuk Keperluan Khusus',
            NULL,
            '926.8 Biografi Ahli Produksi untuk Keperluan Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 680.92 ahli produksi untuk keperluan khusus."},{"type":"note","text":"Tambahkan pada nomor dasar 926.8 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli produksi keperluan khusus Indonesia 926.8598 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.8 dengan mengikuti angka 6 dalam 680 - 689 ."},{"type":"example","text":"Contoh: biografi pandai besi 926.82 (bukan 926.682)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":23,"raw_title":"926.8 Biografi Ahli Produksi untuk Keperluan Khusus"}]'::jsonb,
            23,
            'Nomor opsional: 680.92 ahli produksi untuk keperluan khusus.
Tambahkan pada nomor dasar 926.8 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli produksi keperluan khusus Indonesia 926.8598 .
Tambahkan pada nomor dasar 926.8 dengan mengikuti angka 6 dalam 680 - 689 .
Contoh: biografi pandai besi 926.82 (bukan 926.682).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '926.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '926.9',
            'Biografi Ahli Teknik Bangunan',
            NULL,
            '926.9 Biografi Ahli Teknik Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '926' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 690.092 ahli teknik bangunan."},{"type":"note","text":"Tambahkan pada nomor dasar 926.9 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli bangunan dari Kota Roma Italia 926.945632 ."},{"type":"note","text":"Tambahkan pada nomor dasar 926.9 dengan mengikuti angka 6 dalam 690 - 699 ."},{"type":"example","text":"Contoh: biografi ahli ventilasi 926.9792 (bukan 926.69792)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":23,"raw_title":"926.9 Biografi Ahli Teknik Bangunan"}]'::jsonb,
            23,
            'Nomor opsional: 690.092 ahli teknik bangunan.
Tambahkan pada nomor dasar 926.9 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli bangunan dari Kota Roma Italia 926.945632 .
Tambahkan pada nomor dasar 926.9 dengan mengikuti angka 6 dalam 690 - 699 .
Contoh: biografi ahli ventilasi 926.9792 (bukan 926.69792).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.1',
            'Biografi Ahli Arsitektur Perkotaan dan Pertamanan',
            NULL,
            '927.1 Biografi Ahli Arsitektur Perkotaan dan Pertamanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 710.92 ahli arsitektur perkotaan dan pertamanan."},{"type":"note","text":"Biografi ahli arsitektur perkotaan saja, biografi ahli pertamanan saja, atau untuk keduanya masuk ke kelas ini."},{"type":"note","text":"Begitu juga biografi ahli tata kota."},{"type":"note","text":"Tambahkan pada nomor dasar 927.1 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli arsitektur perkotaan dan pertamanan dari Hong Kong 927.15125 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk biografi ahli arsitektur; kelaskan di 927.2 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":24,"raw_title":"927.1 Biografi Ahli Arsitektur Perkotaan dan Pertamanan"}]'::jsonb,
            24,
            'Nomor opsional: 710.92 ahli arsitektur perkotaan dan pertamanan.
Biografi ahli arsitektur perkotaan saja, biografi ahli pertamanan saja, atau untuk keduanya masuk ke kelas ini.
Begitu juga biografi ahli tata kota.
Tambahkan pada nomor dasar 927.1 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli arsitektur perkotaan dan pertamanan dari Hong Kong 927.15125 .
Jangan digunakan untuk biografi ahli arsitektur; kelaskan di 927.2 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 3–4 [970.01 … 927.1] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
