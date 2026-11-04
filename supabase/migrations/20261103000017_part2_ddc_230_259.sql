-- ====================================================================
-- Maktabah Elektronik — Bagian 2 (DDC 230-259)
-- Total Entri: 162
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230',
            'Kristianitas, Kekristenan, Agama Kristen',
            NULL,
            '230 Kristianitas, Kekristenan, Agama Kristen',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Teologi kontekstual masuk ke kelas ini."},{"type":"note","text":"Begitu juga mitologi Kristen."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":1,"raw_title":"230 Kristianitas, Kekristenan, Agama Kristen"}]'::jsonb,
            1,
            'Teologi kontekstual masuk ke kelas ini.
Begitu juga mitologi Kristen.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '240'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '240',
            'Moral Kristen dan Teologi Peribadatan dalam Agama Kristen',
            NULL,
            '240 Moral Kristen dan Teologi Peribadatan dalam Agama Kristen',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Etika Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":1,"raw_title":"240 Moral Kristen dan Teologi Peribadatan dalam Agama Kristen"}]'::jsonb,
            1,
            'Etika Kristen',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '250'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '250',
            'Gereja Kristen dan Ordo-ordo Keagamaan',
            NULL,
            '250 Gereja Kristen dan Ordo-ordo Keagamaan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '200' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"},{"type":"note","text":"Untuk gereja lokal dan ordo keagamaan, atau gereja lokal saja masuk ke kelas ini."},{"type":"note","text":"Gereja Lokal"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":1,"raw_title":"250 Gereja Kristen dan Ordo-ordo Keagamaan"}]'::jsonb,
            1,
            'Untuk gereja lokal dan ordo keagamaan, atau gereja lokal saja masuk ke kelas ini.
Gereja Lokal',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.01',
            'Filsafat dan Teori Agama Kristen, Filsafat dan Teori Teologi Kristen',
            NULL,
            '230.01 Filsafat dan Teori Agama Kristen, Filsafat dan Teori Teologi Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":2,"raw_title":"230.01 Filsafat dan Teori Agama Kristen, Filsafat dan Teori Teologi Kristen"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.01 - 230.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.01 - 230.09',
            'Subdivisi Standar dari Agama Kristen',
            NULL,
            '230.01 - 230.09 Subdivisi Standar dari Agama Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":2,"raw_title":"230.01 - 230.09 Subdivisi Standar dari Agama Kristen"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.002'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.002',
            'Bunga Rampai Kristianitas',
            NULL,
            '230.002 Bunga Rampai Kristianitas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk bunga rampai sejarah Kristianitas; kelaskan di 270.02."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":1,"raw_title":"230.002 Bunga Rampai Kristianitas"}]'::jsonb,
            1,
            'Jangan digunakan untuk bunga rampai sejarah Kristianitas; kelaskan di 270.02.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.002 - 230.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.002 - 230.007',
            'Subdivisi Standar dari Kristianitas',
            NULL,
            '230.002 - 230.007 Subdivisi Standar dari Kristianitas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":1,"raw_title":"230.002 - 230.007 Subdivisi Standar dari Kristianitas"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.003',
            'Kamus Kristianitas, Ensiklopedia Kristianitas, Konkordans Kristianitas',
            NULL,
            '230.003 Kamus Kristianitas, Ensiklopedia Kristianitas, Konkordans Kristianitas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk kamus, ensiklopedia, konkordans agama Kristen; kelaskan di 230.03."},{"type":"exclusion_note","text":"Jangan digunakan untuk kamus, ensiklopedia, konkordans sejarah Kristianitas; kelaskan di 270.03."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":1,"raw_title":"230.003 Kamus Kristianitas, Ensiklopedia Kristianitas, Konkordans Kristianitas"}]'::jsonb,
            1,
            'Jangan digunakan untuk kamus, ensiklopedia, konkordans agama Kristen; kelaskan di 230.03.
Jangan digunakan untuk kamus, ensiklopedia, konkordans sejarah Kristianitas; kelaskan di 270.03.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.03',
            'Kamus Agama Kristen, Ensiklopedia Agama Kristen, Konkordans Agama Kristen',
            NULL,
            '230.03 Kamus Agama Kristen, Ensiklopedia Agama Kristen, Konkordans Agama Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":2,"raw_title":"230.03 Kamus Agama Kristen, Ensiklopedia Agama Kristen, Konkordans Agama Kristen"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.005',
            'Terbitan Berseri Kristianitas, Terbitan Berkala Kristianitas',
            NULL,
            '230.005 Terbitan Berseri Kristianitas, Terbitan Berkala Kristianitas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Majalah Kristianitas, jurnal Kristianitas, buletin Kristianitas masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk terbitan berseri agama Kristen; kelaskan di 230.05."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":1,"raw_title":"230.005 Terbitan Berseri Kristianitas, Terbitan Berkala Kristianitas"}]'::jsonb,
            1,
            'Majalah Kristianitas, jurnal Kristianitas, buletin Kristianitas masuk ke kelas ini.
Jangan digunakan untuk terbitan berseri agama Kristen; kelaskan di 230.05.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.05',
            'Terbitan Berseri Agama Kristen, Terbitan Berkala Agama Kristen',
            NULL,
            '230.05 Terbitan Berseri Agama Kristen, Terbitan Berkala Agama Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Agama Kristen, jurnal agama Kristen, buletin agama Kristen masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":2,"raw_title":"230.05 Terbitan Berseri Agama Kristen, Terbitan Berkala Agama Kristen"}]'::jsonb,
            2,
            'Agama Kristen, jurnal agama Kristen, buletin agama Kristen masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.007',
            'Pendidikan Kristianitas, Pelatihan Kristianitas',
            NULL,
            '230.007 Pendidikan Kristianitas, Pelatihan Kristianitas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk agama Kristen sebagai subjek akademi; kelaskan di 230.07."},{"type":"exclusion_note","text":"Jangan digunakan untuk pendidikan sejarah Kristianitas; kelaskan di 270.07."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":2,"raw_title":"230.007 Pendidikan Kristianitas, Pelatihan Kristianitas"}]'::jsonb,
            2,
            'Jangan digunakan untuk agama Kristen sebagai subjek akademi; kelaskan di 230.07.
Jangan digunakan untuk pendidikan sejarah Kristianitas; kelaskan di 270.07.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.07',
            'Pendidikan Agama Kristen, Pendidikan Teologi Kristen, Pelatihan Agama Kristen, Pelatihan Teologi Kristen',
            NULL,
            '230.07 Pendidikan Agama Kristen, Pendidikan Teologi Kristen, Pelatihan Agama Kristen, Pelatihan Teologi Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":2,"raw_title":"230.07 Pendidikan Agama Kristen, Pendidikan Teologi Kristen, Pelatihan Agama Kristen, Pelatihan Teologi Kristen"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.025',
            'Direktori Agama Kristen',
            NULL,
            '230.025 Direktori Agama Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":2,"raw_title":"230.025 Direktori Agama Kristen"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.041'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.041',
            'Teologi Alkitab',
            NULL,
            '230.041 Teologi Alkitab',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":2,"raw_title":"230.041 Teologi Alkitab"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.042',
            'Teologi Gereja Katolik Roma',
            NULL,
            '230.042 Teologi Gereja Katolik Roma',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":2,"raw_title":"230.042 Teologi Gereja Katolik Roma"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.044'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.044',
            'Teologi Protestan',
            NULL,
            '230.044 Teologi Protestan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":2,"raw_title":"230.044 Teologi Protestan"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.046'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.046',
            'Teologi Agama Kristen Lainnya',
            NULL,
            '230.046 Teologi Agama Kristen Lainnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Dominion, Eksistensialis, Neo-Ortodoks masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":2,"raw_title":"230.046 Teologi Agama Kristen Lainnya"}]'::jsonb,
            2,
            'Dominion, Eksistensialis, Neo-Ortodoks masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '231',
            'Tuhan',
            NULL,
            '231 Tuhan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Ketuhanan dalam Kristianitas, Ketuhanan dalam agama Kristen masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":3,"raw_title":"231 Tuhan"}]'::jsonb,
            3,
            'Ketuhanan dalam Kristianitas, Ketuhanan dalam agama Kristen masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232',
            'Yesus Kristus, Kristologi',
            NULL,
            '232 Yesus Kristus, Kristologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":4,"raw_title":"232 Yesus Kristus, Kristologi"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '233'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '233',
            'Manusia dalam Konsep Agama Kristen',
            NULL,
            '233 Manusia dalam Konsep Agama Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":6,"raw_title":"233 Manusia dalam Konsep Agama Kristen"}]'::jsonb,
            6,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234',
            'Keselamatan, Penyelamatan Manusia',
            NULL,
            '234 Keselamatan, Penyelamatan Manusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Soteriologi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":6,"raw_title":"234 Keselamatan, Penyelamatan Manusia"}]'::jsonb,
            6,
            'Soteriologi masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '235'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '235',
            'Makhluk-makhluk Spiritual dalam Kristen',
            NULL,
            '235 Makhluk-makhluk Spiritual dalam Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":7,"raw_title":"235 Makhluk-makhluk Spiritual dalam Kristen"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '236'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '236',
            'Eskatologi',
            NULL,
            '236 Eskatologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Kedatangan Kerajaan Tuhan masuk ke kelas ini."},{"type":"note","text":"Begitu juga Anti Kristus."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":8,"raw_title":"236 Eskatologi"}]'::jsonb,
            8,
            'Kedatangan Kerajaan Tuhan masuk ke kelas ini.
Begitu juga Anti Kristus.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '238'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '238',
            'Pengakuan Iman',
            NULL,
            '238 Pengakuan Iman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":8,"raw_title":"238 Pengakuan Iman"}]'::jsonb,
            8,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '239'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '239',
            'Apologetika dan Polemik',
            NULL,
            '239 Apologetika dan Polemik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Argumentasi dalam pembelaan kebenaran Kristiani dan penyangkalan terhadap dugaan-dugaan salah dari sistem-sistem lain."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":8,"raw_title":"239 Apologetika dan Polemik"}]'::jsonb,
            8,
            'Argumentasi dalam pembelaan kebenaran Kristiani dan penyangkalan terhadap dugaan-dugaan salah dari sistem-sistem lain.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '241',
            'Etika Kristen, Teologi Moral dalam Agama Kristen',
            NULL,
            '241 Etika Kristen, Teologi Moral dalam Agama Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '240' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":1,"raw_title":"241 Etika Kristen, Teologi Moral dalam Agama Kristen"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '242',
            'Literatur Devosi, Kebaktian dan Doa',
            NULL,
            '242 Literatur Devosi, Kebaktian dan Doa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '240' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":2,"raw_title":"242 Literatur Devosi, Kebaktian dan Doa"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '243',
            'Penginjilan untuk Pribadi dan Keluarga',
            NULL,
            '243 Penginjilan untuk Pribadi dan Keluarga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '240' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Karya yang dirancang untuk mengubah iman, pertobatan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":3,"raw_title":"243 Penginjilan untuk Pribadi dan Keluarga"}]'::jsonb,
            3,
            'Karya yang dirancang untuk mengubah iman, pertobatan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '244'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '244',
            'Tidak digunakan',
            NULL,
            '244 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '240' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":3,"raw_title":"244 Tidak digunakan"}]'::jsonb,
            3,
            NULL,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '245'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '245',
            'Tidak digunakan',
            NULL,
            '245 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '240' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":3,"raw_title":"245 Tidak digunakan"}]'::jsonb,
            3,
            NULL,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '246'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '246',
            'Seni dalam Agama Kristen',
            NULL,
            '246 Seni dalam Agama Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '240' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":3,"raw_title":"246 Seni dalam Agama Kristen"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '247'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '247',
            'Perabotan Gereja dan Dekorasi Gereja',
            NULL,
            '247 Perabotan Gereja dan Dekorasi Gereja',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '240' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Pengalaman Hidup Kristiani"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":4,"raw_title":"247 Perabotan Gereja dan Dekorasi Gereja"}]'::jsonb,
            4,
            'Pengalaman Hidup Kristiani',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '248'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '248',
            'Pengalaman Hidup Kristiani',
            NULL,
            '248 Pengalaman Hidup Kristiani',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '240' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":4,"raw_title":"248 Pengalaman Hidup Kristiani"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '249'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '249',
            'Kehidupan Keluarga dalam Ajaran Agama Kristen',
            NULL,
            '249 Kehidupan Keluarga dalam Ajaran Agama Kristen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '240' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":5,"raw_title":"249 Kehidupan Keluarga dalam Ajaran Agama Kristen"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '251'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '251',
            'Khotbah, Homiletika',
            NULL,
            '251 Khotbah, Homiletika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '250' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":1,"raw_title":"251 Khotbah, Homiletika"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '252',
            'Naskah-naskah Khotbah',
            NULL,
            '252 Naskah-naskah Khotbah',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '250' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":1,"raw_title":"252 Naskah-naskah Khotbah"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '253'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '253',
            'Teologi Pastoral',
            NULL,
            '253 Teologi Pastoral',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '250' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"},{"type":"note","text":"Kependetaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":1,"raw_title":"253 Teologi Pastoral"}]'::jsonb,
            1,
            'Kependetaan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '254'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '254',
            'Pengurusan Jemaat, Administrasi Paroki, Administrasi Parokial',
            NULL,
            '254 Pengurusan Jemaat, Administrasi Paroki, Administrasi Parokial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '250' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":2,"raw_title":"254 Pengurusan Jemaat, Administrasi Paroki, Administrasi Parokial"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '255'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '255',
            'Kongregasi dan Ordo-ordo Keagamaan',
            NULL,
            '255 Kongregasi dan Ordo-ordo Keagamaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '250' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"},{"type":"note","text":"Karya komprehensif tentang kongregasi dan ordo Kristen masuk ke kelas ini."},{"type":"note","text":"Begitu juga monastikisme Kristen."}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":2,"raw_title":"255 Kongregasi dan Ordo-ordo Keagamaan"}]'::jsonb,
            2,
            'Karya komprehensif tentang kongregasi dan ordo Kristen masuk ke kelas ini.
Begitu juga monastikisme Kristen.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '256'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '256',
            'Tidak digunakan',
            NULL,
            '256 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '250' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":2,"raw_title":"256 Tidak digunakan"}]'::jsonb,
            2,
            NULL,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '257'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '257',
            'Tidak digunakan',
            NULL,
            '257 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '250' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":2,"raw_title":"257 Tidak digunakan"}]'::jsonb,
            2,
            NULL,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '258'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '258',
            'Tidak digunakan',
            NULL,
            '258 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '250' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":2,"raw_title":"258 Tidak digunakan"}]'::jsonb,
            2,
            NULL,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '259.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '259.1',
            'Kegiatan Pastoral yang Dilakukan Keluarga',
            NULL,
            '259.1 Kegiatan Pastoral yang Dilakukan Keluarga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '250' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":2,"raw_title":"259.1 Kegiatan Pastoral yang Dilakukan Keluarga"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '259.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '259.2',
            'Kegiatan Pastoral yang Dilakukan Anak-anak dan Remaja',
            NULL,
            '259.2 Kegiatan Pastoral yang Dilakukan Anak-anak dan Remaja',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '250' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":2,"raw_title":"259.2 Kegiatan Pastoral yang Dilakukan Anak-anak dan Remaja"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '259.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '259.3',
            'Kegiatan Pastoral yang Dilakukan Orang Lanjut Usia',
            NULL,
            '259.3 Kegiatan Pastoral yang Dilakukan Orang Lanjut Usia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '250' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":3,"raw_title":"259.3 Kegiatan Pastoral yang Dilakukan Orang Lanjut Usia"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '259.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '259.4',
            'Kegiatan Pastoral yang Dilakukan Orang Penyandang Cacat',
            NULL,
            '259.4 Kegiatan Pastoral yang Dilakukan Orang Penyandang Cacat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '250' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":3,"raw_title":"259.4 Kegiatan Pastoral yang Dilakukan Orang Penyandang Cacat"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '259.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '259.5',
            'Kegiatan Pastoral yang Dilakukan Anggota Masyarakat Lain',
            NULL,
            '259.5 Kegiatan Pastoral yang Dilakukan Anggota Masyarakat Lain',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '250' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"},{"type":"note","text":"Kegiatan pastoral yang dilakukan narapidana, dan lain-lain masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":3,"raw_title":"259.5 Kegiatan Pastoral yang Dilakukan Anggota Masyarakat Lain"}]'::jsonb,
            3,
            'Kegiatan pastoral yang dilakukan narapidana, dan lain-lain masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.0025',
            'Direktori Kristianitas',
            NULL,
            '230.0025 Direktori Kristianitas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230.002' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk direktori agama Kristen; kelaskan di 230.025."},{"type":"exclusion_note","text":"Jangan digunakan untuk direktori sejarah Kristianitas; kelaskan di 270.025."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":1,"raw_title":"230.0025 Direktori Kristianitas"}]'::jsonb,
            1,
            'Jangan digunakan untuk direktori agama Kristen; kelaskan di 230.025.
Jangan digunakan untuk direktori sejarah Kristianitas; kelaskan di 270.025.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.072',
            'Riset Penelitian Agama Kristen',
            NULL,
            '230.072 Riset Penelitian Agama Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":3,"raw_title":"230.072 Riset Penelitian Agama Kristen"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.073'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.073',
            'Pendidikan Tinggi Agama Kristen untuk Denominasi dan Sekte Tertentu',
            NULL,
            '230.073 Pendidikan Tinggi Agama Kristen untuk Denominasi dan Sekte Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 230.073 dengan mengikuti angka 28 dalam 281 - 289."},{"type":"example","text":"Contoh: seminari Katolik Roma 230.0732 (bukan 230.073282), seminari Kristen Protestan 230.0734 (bukan 230.073284)."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":3,"raw_title":"230.073 Pendidikan Tinggi Agama Kristen untuk Denominasi dan Sekte Tertentu"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 230.073 dengan mengikuti angka 28 dalam 281 - 289.
Contoh: seminari Katolik Roma 230.0732 (bukan 230.073282), seminari Kristen Protestan 230.0734 (bukan 230.073284).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.0711'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.0711',
            'Pendidikan Tinggi Agama Kristen, Pendidikan Tinggi Teologi Kristen',
            NULL,
            '230.0711 Pendidikan Tinggi Agama Kristen, Pendidikan Tinggi Teologi Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Sekolah tinggi Injil, sekolah tinggi teologi, sekolah tinggi penginjil, seminari masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":3,"raw_title":"230.0711 Pendidikan Tinggi Agama Kristen, Pendidikan Tinggi Teologi Kristen"}]'::jsonb,
            3,
            'Sekolah tinggi Injil, sekolah tinggi teologi, sekolah tinggi penginjil, seminari masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '231.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '231.1',
            'Tuhan Bapa, Tuhan Allah',
            NULL,
            '231.1 Tuhan Bapa, Tuhan Allah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":3,"raw_title":"231.1 Tuhan Bapa, Tuhan Allah"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '231.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '231.2',
            'Tuhan Anak',
            NULL,
            '231.2 Tuhan Anak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":3,"raw_title":"231.2 Tuhan Anak"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '231.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '231.3',
            'Tuhan Roh Kudus',
            NULL,
            '231.3 Tuhan Roh Kudus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":4,"raw_title":"231.3 Tuhan Roh Kudus"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '231.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '231.4',
            'Atribut Tuhan',
            NULL,
            '231.4 Atribut Tuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Mahakuasa, mahahadir, mahamengetahui masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":4,"raw_title":"231.4 Atribut Tuhan"}]'::jsonb,
            4,
            'Mahakuasa, mahahadir, mahamengetahui masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '231.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '231.5',
            'Providensia',
            NULL,
            '231.5 Providensia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Cara mengenal Tuhan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":4,"raw_title":"231.5 Providensia"}]'::jsonb,
            4,
            'Cara mengenal Tuhan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '231.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '231.6',
            'Kasih Tuhan, Kebijaksanaan Tuhan',
            NULL,
            '231.6 Kasih Tuhan, Kebijaksanaan Tuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":4,"raw_title":"231.6 Kasih Tuhan, Kebijaksanaan Tuhan"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '231.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '231.7',
            'Hubungan Tuhan dengan Dunia',
            NULL,
            '231.7 Hubungan Tuhan dengan Dunia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Hubungan perjanjian masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":4,"raw_title":"231.7 Hubungan Tuhan dengan Dunia"}]'::jsonb,
            4,
            'Hubungan perjanjian masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '231.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '231.8',
            'Keadilan dan Kemurahan Tuhan',
            NULL,
            '231.8 Keadilan dan Kemurahan Tuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":4,"raw_title":"231.8 Keadilan dan Kemurahan Tuhan"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '231.044'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '231.044',
            'Konsep Umum tentang Ketuhanan',
            NULL,
            '231.044 Konsep Umum tentang Ketuhanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Karya komprehensif tentang Trinitas, karya komprehensif tentang Tritunggal masuk ke kelas ini."},{"type":"note","text":"Begitu juga konsep non-Trinitarian."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":3,"raw_title":"231.044 Konsep Umum tentang Ketuhanan"}]'::jsonb,
            3,
            'Karya komprehensif tentang Trinitas, karya komprehensif tentang Tritunggal masuk ke kelas ini.
Begitu juga konsep non-Trinitarian.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.1',
            'Inkarnasi Yesus, Kealmasihan Yesus, Yesus Almasih',
            NULL,
            '232.1 Inkarnasi Yesus, Kealmasihan Yesus, Yesus Almasih',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":4,"raw_title":"232.1 Inkarnasi Yesus, Kealmasihan Yesus, Yesus Almasih"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.2',
            'Yesus sebagai Logos, Yesus sebagai Sabda Allah',
            NULL,
            '232.2 Yesus sebagai Logos, Yesus sebagai Sabda Allah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":4,"raw_title":"232.2 Yesus sebagai Logos, Yesus sebagai Sabda Allah"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.3',
            'Yesus sebagai Penebus, Yesus sebagai Juru Selamat',
            NULL,
            '232.3 Yesus sebagai Penebus, Yesus sebagai Juru Selamat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":4,"raw_title":"232.3 Yesus sebagai Penebus, Yesus sebagai Juru Selamat"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.4',
            'Pengorbanan Yesus',
            NULL,
            '232.4 Pengorbanan Yesus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":4,"raw_title":"232.4 Pengorbanan Yesus"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.5',
            'Kebangkitan Yesus',
            NULL,
            '232.5 Kebangkitan Yesus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":5,"raw_title":"232.5 Kebangkitan Yesus"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.6',
            'Keilahian dan Kemanusiawian Yesus',
            NULL,
            '232.6 Keilahian dan Kemanusiawian Yesus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":5,"raw_title":"232.6 Keilahian dan Kemanusiawian Yesus"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.9',
            'Keluarga dan Kehidupan Yesus',
            NULL,
            '232.9 Keluarga dan Kehidupan Yesus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk kehidupan Yesus saja; kelaskan di 232.901."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":5,"raw_title":"232.9 Keluarga dan Kehidupan Yesus"}]'::jsonb,
            5,
            'Jangan digunakan untuk kehidupan Yesus saja; kelaskan di 232.901.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '233.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '233.7',
            'Kebebasan dalam Memilih antara Kebaikan dan Kejahatan',
            NULL,
            '233.7 Kebebasan dalam Memilih antara Kebaikan dan Kejahatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":6,"raw_title":"233.7 Kebebasan dalam Memilih antara Kebaikan dan Kejahatan"}]'::jsonb,
            6,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '233.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '233.11',
            'Penciptaan Manusia',
            NULL,
            '233.11 Penciptaan Manusia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":6,"raw_title":"233.11 Penciptaan Manusia"}]'::jsonb,
            6,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '233.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '233.14',
            'Dosa Asal, Dosa Turunan, Kejatuhan Manusia',
            NULL,
            '233.14 Dosa Asal, Dosa Turunan, Kejatuhan Manusia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Penciptaan dan kejatuhan, dosa asal, kebebasan dalam memilih antara kebaikan dan kejahatan."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":6,"raw_title":"233.14 Dosa Asal, Dosa Turunan, Kejatuhan Manusia"}]'::jsonb,
            6,
            'Penciptaan dan kejatuhan, dosa asal, kebebasan dalam memilih antara kebaikan dan kejahatan.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234.1',
            'Bentuk Penyelamatan Manusia',
            NULL,
            '234.1 Bentuk Penyelamatan Manusia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '234' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Pengampunan, Glossolalia masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":6,"raw_title":"234.1 Bentuk Penyelamatan Manusia"}]'::jsonb,
            6,
            'Pengampunan, Glossolalia masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234.2',
            'Keyakinan dan Harapan dalam Kristen',
            NULL,
            '234.2 Keyakinan dan Harapan dalam Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '234' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":7,"raw_title":"234.2 Keyakinan dan Harapan dalam Kristen"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234.3',
            'Penebusan Dosa',
            NULL,
            '234.3 Penebusan Dosa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '234' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":7,"raw_title":"234.3 Penebusan Dosa"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234.4',
            'Regenerasi',
            NULL,
            '234.4 Regenerasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '234' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":7,"raw_title":"234.4 Regenerasi"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234.5',
            'Pertobatan dan Pengampunan',
            NULL,
            '234.5 Pertobatan dan Pengampunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '234' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":7,"raw_title":"234.5 Pertobatan dan Pengampunan"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234.6',
            'Kepatuhan, Ketaatan',
            NULL,
            '234.6 Kepatuhan, Ketaatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '234' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":7,"raw_title":"234.6 Kepatuhan, Ketaatan"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234.7',
            'Justifikasi',
            NULL,
            '234.7 Justifikasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '234' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":7,"raw_title":"234.7 Justifikasi"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234.8',
            'Penyucian',
            NULL,
            '234.8 Penyucian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '234' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":7,"raw_title":"234.8 Penyucian"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234.9',
            'Takdir dalam Kristen, Kebebasan Berkehendak dalam Kristen',
            NULL,
            '234.9 Takdir dalam Kristen, Kebebasan Berkehendak dalam Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '234' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":7,"raw_title":"234.9 Takdir dalam Kristen, Kebebasan Berkehendak dalam Kristen"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '235.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '235.1',
            'Santa, Orang-orang Suci dalam Kristen',
            NULL,
            '235.1 Santa, Orang-orang Suci dalam Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '235' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":7,"raw_title":"235.1 Santa, Orang-orang Suci dalam Kristen"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '235.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '235.2',
            'Malaikat dalam Kristen',
            NULL,
            '235.2 Malaikat dalam Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '235' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":7,"raw_title":"235.2 Malaikat dalam Kristen"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '235.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '235.4',
            'Iblis dalam Kristen',
            NULL,
            '235.4 Iblis dalam Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '235' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":7,"raw_title":"235.4 Iblis dalam Kristen"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '236.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '236.1',
            'Kematian dalam Kristen',
            NULL,
            '236.1 Kematian dalam Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '236' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":8,"raw_title":"236.1 Kematian dalam Kristen"}]'::jsonb,
            8,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '236.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '236.2',
            'Kehidupan Sesudah Mati',
            NULL,
            '236.2 Kehidupan Sesudah Mati',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '236' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Kebangkitan, surga, neraka masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":8,"raw_title":"236.2 Kehidupan Sesudah Mati"}]'::jsonb,
            8,
            'Kebangkitan, surga, neraka masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '236.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '236.9',
            'Hari Kiamat dan Kejadian yang Berkaitan',
            NULL,
            '236.9 Hari Kiamat dan Kejadian yang Berkaitan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '236' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Armagedon, kedatangan Yesus keduakalinya masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":8,"raw_title":"236.9 Hari Kiamat dan Kejadian yang Berkaitan"}]'::jsonb,
            8,
            'Armagedon, kedatangan Yesus keduakalinya masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '239.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '239.1',
            'Apologetika dan Polemik pada Masa Kerasulan',
            NULL,
            '239.1 Apologetika dan Polemik pada Masa Kerasulan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '239' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":8,"raw_title":"239.1 Apologetika dan Polemik pada Masa Kerasulan"}]'::jsonb,
            8,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '239.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '239.2',
            'Polemik Melawan Yahudi pada Masa Kerasulan',
            NULL,
            '239.2 Polemik Melawan Yahudi pada Masa Kerasulan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '239' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":8,"raw_title":"239.2 Polemik Melawan Yahudi pada Masa Kerasulan"}]'::jsonb,
            8,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '239.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '239.3',
            'Polemik Melawan Penyembah Berhala pada Masa Kerasulan, Polemik Melawan Orang Kafir pada Masa Kerasulan',
            NULL,
            '239.3 Polemik Melawan Penyembah Berhala pada Masa Kerasulan, Polemik Melawan Orang Kafir pada Masa Kerasulan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '239' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":8,"raw_title":"239.3 Polemik Melawan Penyembah Berhala pada Masa Kerasulan, Polemik Melawan Orang Kafir pada Masa Kerasulan"}]'::jsonb,
            8,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '239.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '239.4',
            'Polemik Melawan Neoplatonis pada Masa Kerasulan',
            NULL,
            '239.4 Polemik Melawan Neoplatonis pada Masa Kerasulan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '239' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":8,"raw_title":"239.4 Polemik Melawan Neoplatonis pada Masa Kerasulan"}]'::jsonb,
            8,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '239.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '239.7',
            'Polemik Melawan Rasionalis, Agnostik, Ateis di Masa Sekarang',
            NULL,
            '239.7 Polemik Melawan Rasionalis, Agnostik, Ateis di Masa Sekarang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '239' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":9,"raw_title":"239.7 Polemik Melawan Rasionalis, Agnostik, Ateis di Masa Sekarang"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '239.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '239.9',
            'Polemik Melawan Kelompok atau Doktrin Lain',
            NULL,
            '239.9 Polemik Melawan Kelompok atau Doktrin Lain',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '239' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":9,"raw_title":"239.9 Polemik Melawan Kelompok atau Doktrin Lain"}]'::jsonb,
            9,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '241.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '241.1',
            'Hati Nurani',
            NULL,
            '241.1 Hati Nurani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":1,"raw_title":"241.1 Hati Nurani"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '241.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '241.2',
            'Hukum dan Moral Dasar, Hukum Kristen, Hukum dalam Agama Kristen',
            NULL,
            '241.2 Hukum dan Moral Dasar, Hukum Kristen, Hukum dalam Agama Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Hukum Tuhan menurut agama Kristen masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":1,"raw_title":"241.2 Hukum dan Moral Dasar, Hukum Kristen, Hukum dalam Agama Kristen"}]'::jsonb,
            1,
            'Hukum Tuhan menurut agama Kristen masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '241.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '241.3',
            'Dosa dan Susila',
            NULL,
            '241.3 Dosa dan Susila',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk dosa asal; kelaskan di 233.14."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":1,"raw_title":"241.3 Dosa dan Susila"}]'::jsonb,
            1,
            'Jangan digunakan untuk dosa asal; kelaskan di 233.14.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '241.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '241.4',
            'Kebajikan',
            NULL,
            '241.4 Kebajikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":2,"raw_title":"241.4 Kebajikan"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '241.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '241.5',
            'Kode Etik Kristen',
            NULL,
            '241.5 Kode Etik Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":2,"raw_title":"241.5 Kode Etik Kristen"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '241.041 - 241.049'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '241.041 - 241.049',
            'Etika Denominasi Tertentu, Etika Sekte Tertentu',
            NULL,
            '241.041 - 241.049 Etika Denominasi Tertentu, Etika Sekte Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Tambahkan pada nomor dasar 241.04 dengan mengikuti angka 28 dalam 281 - 289."},{"type":"example","text":"Contoh: etika Katolik Roma 241.042 (bukan 241.04282), etika Protestan 241.044 (bukan 241.04284), etika Lutheran 241.0441 (bukan"},{"type":"note","text":"241.042841), etika Advent 241.0467 (bukan 241.042867)."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":1,"raw_title":"241.041 - 241.049 Etika Denominasi Tertentu, Etika Sekte Tertentu"}]'::jsonb,
            1,
            'Tambahkan pada nomor dasar 241.04 dengan mengikuti angka 28 dalam 281 - 289.
Contoh: etika Katolik Roma 241.042 (bukan 241.04282), etika Protestan 241.044 (bukan 241.04284), etika Lutheran 241.0441 (bukan
241.042841), etika Advent 241.0467 (bukan 241.042867).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '241.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '241.63',
            'Etika Pernikahan Kristen, Etika Perkawinan Kristen',
            NULL,
            '241.63 Etika Pernikahan Kristen, Etika Perkawinan Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk ritual pernikahan dan perkawinan dalam Kristen; kelaskan di 265.5."},{"type":"note","text":"Literatur Devosi"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":2,"raw_title":"241.63 Etika Pernikahan Kristen, Etika Perkawinan Kristen"}]'::jsonb,
            2,
            'Jangan digunakan untuk ritual pernikahan dan perkawinan dalam Kristen; kelaskan di 265.5.
Literatur Devosi',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '242.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '242.2',
            'Doa Kebaktian untuk Sehari-hari',
            NULL,
            '242.2 Doa Kebaktian untuk Sehari-hari',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":2,"raw_title":"242.2 Doa Kebaktian untuk Sehari-hari"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '242.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '242.3',
            'Doa Kebaktian untuk Hari Raya Agama Kristen',
            NULL,
            '242.3 Doa Kebaktian untuk Hari Raya Agama Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Doa Advent, doa Natal, doa Paskah, doa Pantekosta, doa puasa masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":2,"raw_title":"242.3 Doa Kebaktian untuk Hari Raya Agama Kristen"}]'::jsonb,
            2,
            'Doa Advent, doa Natal, doa Paskah, doa Pantekosta, doa puasa masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '242.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '242.4',
            'Doa Kebaktian Ketika Sakit, Doa Kebaktian Ketika dalam Masalah',
            NULL,
            '242.4 Doa Kebaktian Ketika Sakit, Doa Kebaktian Ketika dalam Masalah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":2,"raw_title":"242.4 Doa Kebaktian Ketika Sakit, Doa Kebaktian Ketika dalam Masalah"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '242.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '242.7',
            'Doa Kebaktian Tertentu',
            NULL,
            '242.7 Doa Kebaktian Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":2,"raw_title":"242.7 Doa Kebaktian Tertentu"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '242.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '242.8',
            'Kumpulan Doa Kebaktian',
            NULL,
            '242.8 Kumpulan Doa Kebaktian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Buku doa kebaktian masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":3,"raw_title":"242.8 Kumpulan Doa Kebaktian"}]'::jsonb,
            3,
            'Buku doa kebaktian masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '242.801 -242.809'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '242.801 -242.809',
            'Kumpulan Doa Kebaktian Denominasi Tertentu, Kumpulan Doa Kebaktian Sekte Tertentu',
            NULL,
            '242.801 -242.809 Kumpulan Doa Kebaktian Denominasi Tertentu, Kumpulan Doa Kebaktian Sekte Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Tambahkan pada nomor dasar 242.80 dengan mengikuti angka 28 dalam 281 - 289."},{"type":"example","text":"Contoh: kumpulan doa Katolik Roma 242.802 (bukan 242.80282), kumpulan doa Protestan 242.804 (bukan 242.80284), kumpulan doa"},{"type":"note","text":"Methodist 242.807 (bukan 242.80287), kumpulan doa Advent 242.8067 (bukan 242.802867)."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":3,"raw_title":"242.801 -242.809 Kumpulan Doa Kebaktian Denominasi Tertentu, Kumpulan Doa Kebaktian Sekte Tertentu"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 242.80 dengan mengikuti angka 28 dalam 281 - 289.
Contoh: kumpulan doa Katolik Roma 242.802 (bukan 242.80282), kumpulan doa Protestan 242.804 (bukan 242.80284), kumpulan doa
Methodist 242.807 (bukan 242.80287), kumpulan doa Advent 242.8067 (bukan 242.802867).',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '246.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '246.1',
            'Seni pada Masa Byzantium dan Gothic',
            NULL,
            '246.1 Seni pada Masa Byzantium dan Gothic',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":3,"raw_title":"246.1 Seni pada Masa Byzantium dan Gothic"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '246.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '246.2',
            'Seni pada Masa Awal Kristen dan Romawi',
            NULL,
            '246.2 Seni pada Masa Awal Kristen dan Romawi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":3,"raw_title":"246.2 Seni pada Masa Awal Kristen dan Romawi"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '246.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '246.4',
            'Seni pada Masa Renaissance dan Seni Modern',
            NULL,
            '246.4 Seni pada Masa Renaissance dan Seni Modern',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Seni Protestan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":4,"raw_title":"246.4 Seni pada Masa Renaissance dan Seni Modern"}]'::jsonb,
            4,
            'Seni Protestan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '246.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '246.5',
            'Ikon Kristen, Simbol Kristen, Lencana Kristen',
            NULL,
            '246.5 Ikon Kristen, Simbol Kristen, Lencana Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":4,"raw_title":"246.5 Ikon Kristen, Simbol Kristen, Lencana Kristen"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '246.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '246.9',
            'Arsitektur Kristen',
            NULL,
            '246.9 Arsitektur Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Bangunan gereja katedral masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":4,"raw_title":"246.9 Arsitektur Kristen"}]'::jsonb,
            4,
            'Bangunan gereja katedral masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '246.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '246.72',
            'Seni Drama Kristen',
            NULL,
            '246.72 Seni Drama Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":4,"raw_title":"246.72 Seni Drama Kristen"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '246.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '246.75',
            'Seni Musik Kristen',
            NULL,
            '246.75 Seni Musik Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Karya komprehensif tentang seni musik dalam agama Kristen masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":4,"raw_title":"246.75 Seni Musik Kristen"}]'::jsonb,
            4,
            'Karya komprehensif tentang seni musik dalam agama Kristen masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '248.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '248.2',
            'Pengalaman Religi Kristen',
            NULL,
            '248.2 Pengalaman Religi Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '248' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Pengalaman spiritual Kristen masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":4,"raw_title":"248.2 Pengalaman Religi Kristen"}]'::jsonb,
            4,
            'Pengalaman spiritual Kristen masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '248.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '248.3',
            'Pemujaan dalam Agama Kristen, Ibadat Kristen',
            NULL,
            '248.3 Pemujaan dalam Agama Kristen, Ibadat Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '248' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Karya komprehensif tentang ibadat dalam agama Kristen masuk ke kelas ini."},{"type":"note","text":"Begitu juga doa Kristen, meditasi Kristen, kontemplasi Kristen."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":5,"raw_title":"248.3 Pemujaan dalam Agama Kristen, Ibadat Kristen"}]'::jsonb,
            5,
            'Karya komprehensif tentang ibadat dalam agama Kristen masuk ke kelas ini.
Begitu juga doa Kristen, meditasi Kristen, kontemplasi Kristen.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '248.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '248.4',
            'Praktik dan Hidup Kristiani',
            NULL,
            '248.4 Praktik dan Hidup Kristiani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '248' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":5,"raw_title":"248.4 Praktik dan Hidup Kristiani"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '248.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '248.5',
            'Kesaksian dalam Agama Kristen',
            NULL,
            '248.5 Kesaksian dalam Agama Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '248' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":5,"raw_title":"248.5 Kesaksian dalam Agama Kristen"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '248.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '248.6',
            'Pelayanan dalam Agama Kristen',
            NULL,
            '248.6 Pelayanan dalam Agama Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '248' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Layanan agama Kristen masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":5,"raw_title":"248.6 Pelayanan dalam Agama Kristen"}]'::jsonb,
            5,
            'Layanan agama Kristen masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '248.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '248.8',
            'Bimbingan dalam Agama Kristen',
            NULL,
            '248.8 Bimbingan dalam Agama Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '248' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":5,"raw_title":"248.8 Bimbingan dalam Agama Kristen"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '252.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '252.1',
            'Naskah Khotbah untuk Pembaptisan',
            NULL,
            '252.1 Naskah Khotbah untuk Pembaptisan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '252' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"},{"type":"note","text":"Naskah khotbah untuk pemakaman, naskah khotbah untuk pernikahan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":1,"raw_title":"252.1 Naskah Khotbah untuk Pembaptisan"}]'::jsonb,
            1,
            'Naskah khotbah untuk pemakaman, naskah khotbah untuk pernikahan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '253.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '253.2',
            'Kualifikasi Pastoral',
            NULL,
            '253.2 Kualifikasi Pastoral',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '253' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":1,"raw_title":"253.2 Kualifikasi Pastoral"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '253.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '253.5',
            'Bimbingan dan Arahan Spiritual Kristen',
            NULL,
            '253.5 Bimbingan dan Arahan Spiritual Kristen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '253' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":1,"raw_title":"253.5 Bimbingan dan Arahan Spiritual Kristen"}]'::jsonb,
            1,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '253.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '253.7',
            'Metode Pastoral',
            NULL,
            '253.7 Metode Pastoral',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '253' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"},{"type":"note","text":"Metode kependetaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":2,"raw_title":"253.7 Metode Pastoral"}]'::jsonb,
            2,
            'Metode kependetaan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '254.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '254.1',
            'Inisiasi Gereja Baru',
            NULL,
            '254.1 Inisiasi Gereja Baru',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '254' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":2,"raw_title":"254.1 Inisiasi Gereja Baru"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '259.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '259.24',
            'Kegiatan Pastoral yang Dilakukan Pelajar dan Mahasiswa',
            NULL,
            '259.24 Kegiatan Pastoral yang Dilakukan Pelajar dan Mahasiswa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '259.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":2,"raw_title":"259.24 Kegiatan Pastoral yang Dilakukan Pelajar dan Mahasiswa"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '259.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '259.25',
            'Kegiatan Pastoral yang Dilakukan Orang Dewasa',
            NULL,
            '259.25 Kegiatan Pastoral yang Dilakukan Orang Dewasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '259.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":3,"raw_title":"259.25 Kegiatan Pastoral yang Dilakukan Orang Dewasa"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '230.073598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '230.073598',
            'Pendidikan Tinggi Agama Kristen untuk Denominasi dan Sekte Tertentu di Indonesia',
            NULL,
            '230.073598 Pendidikan Tinggi Agama Kristen untuk Denominasi dan Sekte Tertentu di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '230.073' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Tambahkan pada nomor dasar 230.073 dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci dan spesifik sekte"},{"type":"note","text":"dengan mengikuti angka 28 dalam 281 - 289."},{"type":"example","text":"Contoh: seminari Katolik Roma di Indonesia 230.0732598, seminari Kristen Protestan di Salatiga 230.07345982653."},{"type":"note","text":"Keterangan: 230.073 Pendidikan tinggi Kristen, 4 Protestan (dari nomor 284), 5982653 Salatiga (dari Tabel 2 Perluasan Wilayah"},{"type":"note","text":"Indonesia)."},{"type":"note","text":"Doktrin Teologi Kristianitas, Doktrin Teologi Agama Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":3,"raw_title":"230.073598 Pendidikan Tinggi Agama Kristen untuk Denominasi dan Sekte Tertentu di Indonesia"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 230.073 dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci dan spesifik sekte
dengan mengikuti angka 28 dalam 281 - 289.
Contoh: seminari Katolik Roma di Indonesia 230.0732598, seminari Kristen Protestan di Salatiga 230.07345982653.
Keterangan: 230.073 Pendidikan tinggi Kristen, 4 Protestan (dari nomor 284), 5982653 Salatiga (dari Tabel 2 Perluasan Wilayah
Indonesia).
Doktrin Teologi Kristianitas, Doktrin Teologi Agama Kristen',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '231.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '231.72',
            'Kerajaan Tuhan, Kerajaan Allah',
            NULL,
            '231.72 Kerajaan Tuhan, Kerajaan Allah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '231.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":4,"raw_title":"231.72 Kerajaan Tuhan, Kerajaan Allah"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.91',
            'Bunda Maria, Perawan Suci Maria',
            NULL,
            '232.91 Bunda Maria, Perawan Suci Maria',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Mariologi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":5,"raw_title":"232.91 Bunda Maria, Perawan Suci Maria"}]'::jsonb,
            5,
            'Mariologi masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.92',
            'Kelahiran Yesus, Masa Bayi Yesus, Masa Kanak-kanak Yesus',
            NULL,
            '232.92 Kelahiran Yesus, Masa Bayi Yesus, Masa Kanak-kanak Yesus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Sejarah Natal/kisah Natal masuk ke kelas ini."},{"type":"note","text":"Begitu juga Keluarga Kudus."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":5,"raw_title":"232.92 Kelahiran Yesus, Masa Bayi Yesus, Masa Kanak-kanak Yesus"}]'::jsonb,
            5,
            'Sejarah Natal/kisah Natal masuk ke kelas ini.
Begitu juga Keluarga Kudus.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.93',
            'Suami dan Orangtua Maria',
            NULL,
            '232.93 Suami dan Orangtua Maria',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Orangtua Yesus, Yusuf, Yoakim, Anna masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":5,"raw_title":"232.93 Suami dan Orangtua Maria"}]'::jsonb,
            5,
            'Orangtua Yesus, Yusuf, Yoakim, Anna masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.94',
            'Yahya Pembabtis',
            NULL,
            '232.94 Yahya Pembabtis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":5,"raw_title":"232.94 Yahya Pembabtis"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.95',
            'Pengajaran Yesus',
            NULL,
            '232.95 Pengajaran Yesus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":5,"raw_title":"232.95 Pengajaran Yesus"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.97',
            'Kebangkitan Yesus',
            NULL,
            '232.97 Kebangkitan Yesus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"note","text":"Manusia dalam Konsep Agama Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":6,"raw_title":"232.97 Kebangkitan Yesus"}]'::jsonb,
            6,
            'Manusia dalam Konsep Agama Kristen',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.901'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.901',
            'Kehidupan Yesus',
            NULL,
            '232.901 Kehidupan Yesus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":5,"raw_title":"232.901 Kehidupan Yesus"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.908'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.908',
            'Sejarah Yesus',
            NULL,
            '232.908 Sejarah Yesus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":5,"raw_title":"232.908 Sejarah Yesus"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.955'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.955',
            'Mukjizat Yesus, Keajaiban Yesus',
            NULL,
            '232.955 Mukjizat Yesus, Keajaiban Yesus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":5,"raw_title":"232.955 Mukjizat Yesus, Keajaiban Yesus"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.957'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.957',
            'Perjamuan Terakhir',
            NULL,
            '232.957 Perjamuan Terakhir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":5,"raw_title":"232.957 Perjamuan Terakhir"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '232.963'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '232.963',
            'Penyaliban Yesus, Kematian Yesus',
            NULL,
            '232.963 Penyaliban Yesus, Kematian Yesus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '232.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":6,"raw_title":"232.963 Penyaliban Yesus, Kematian Yesus"}]'::jsonb,
            6,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234.16',
            'Sakramen',
            NULL,
            '234.16 Sakramen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '234.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang ritual sakramen; kelaskan di 265."}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":6,"raw_title":"234.16 Sakramen"}]'::jsonb,
            6,
            'Jangan digunakan untuk karya komprehensif tentang ritual sakramen; kelaskan di 265.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234.161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234.161',
            'Baptis, Pembabtisan',
            NULL,
            '234.161 Baptis, Pembabtisan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '234.16' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":6,"raw_title":"234.161 Baptis, Pembabtisan"}]'::jsonb,
            6,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234.162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234.162',
            'Krismasi',
            NULL,
            '234.162 Krismasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '234.16' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":6,"raw_title":"234.162 Krismasi"}]'::jsonb,
            6,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234.163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234.163',
            'Ekaristi, Perjamuan Tuhan',
            NULL,
            '234.163 Ekaristi, Perjamuan Tuhan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '234.16' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":7,"raw_title":"234.163 Ekaristi, Perjamuan Tuhan"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '234.165'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '234.165',
            'Matrimoni, Perkawinan dalam Kristen, Pernikahan dalam Kristen',
            NULL,
            '234.165 Matrimoni, Perkawinan dalam Kristen, Pernikahan dalam Kristen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '234.16' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":7,"raw_title":"234.165 Matrimoni, Perkawinan dalam Kristen, Pernikahan dalam Kristen"}]'::jsonb,
            7,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '235.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '235.47',
            'Setan dalam Kristen',
            NULL,
            '235.47 Setan dalam Kristen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '235.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kristianitas, Teologi Kristen"}]'::jsonb,
            '[{"pdf_file":"Kelas 230-239.pdf","pdf_page":8,"raw_title":"235.47 Setan dalam Kristen"}]'::jsonb,
            8,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '241.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '241.52',
            'Etika Sepuluh Perintah Tuhan, Sepuluh Perintah Allah',
            NULL,
            '241.52 Etika Sepuluh Perintah Tuhan, Sepuluh Perintah Allah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '241.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":2,"raw_title":"241.52 Etika Sepuluh Perintah Tuhan, Sepuluh Perintah Allah"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '241.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '241.53',
            'Etika Khotbah di Bukit',
            NULL,
            '241.53 Etika Khotbah di Bukit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '241.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":2,"raw_title":"241.53 Etika Khotbah di Bukit"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '241.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '241.54',
            'Etika Kaidah Emas',
            NULL,
            '241.54 Etika Kaidah Emas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '241.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":2,"raw_title":"241.54 Etika Kaidah Emas"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '242.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '242.72',
            'Doksologi',
            NULL,
            '242.72 Doksologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '242.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Doa untuk Tuhan Bapa, doa untuk Tuhan Anak, doa untuk Roh Kudus masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":2,"raw_title":"242.72 Doksologi"}]'::jsonb,
            2,
            'Doa untuk Tuhan Bapa, doa untuk Tuhan Anak, doa untuk Roh Kudus masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '242.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '242.74',
            'Doa Kebaktian untuk Maria',
            NULL,
            '242.74 Doa Kebaktian untuk Maria',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '242.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"},{"type":"note","text":"Doa Ave Maria, Salam Maria, Rosario masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":3,"raw_title":"242.74 Doa Kebaktian untuk Maria"}]'::jsonb,
            3,
            'Doa Ave Maria, Salam Maria, Rosario masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '242.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '242.75',
            'Doa Kebaktian untuk Joseph, Joachim. Anne',
            NULL,
            '242.75 Doa Kebaktian untuk Joseph, Joachim. Anne',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '242.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":3,"raw_title":"242.75 Doa Kebaktian untuk Joseph, Joachim. Anne"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '242.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '242.76',
            'Doa Kebaktian untuk Orang Suci dan Malaikat',
            NULL,
            '242.76 Doa Kebaktian untuk Orang Suci dan Malaikat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '242.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":3,"raw_title":"242.76 Doa Kebaktian untuk Orang Suci dan Malaikat"}]'::jsonb,
            3,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '246.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '246.55',
            'Simbolisme Kristen',
            NULL,
            '246.55 Simbolisme Kristen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '246.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":4,"raw_title":"246.55 Simbolisme Kristen"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '246.558'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '246.558',
            'Salib, Salib Yesus',
            NULL,
            '246.558 Salib, Salib Yesus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '246.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":4,"raw_title":"246.558 Salib, Salib Yesus"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '248.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '248.22',
            'Mistisisme Kristen',
            NULL,
            '248.22 Mistisisme Kristen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '248.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":4,"raw_title":"248.22 Mistisisme Kristen"}]'::jsonb,
            4,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '248.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '248.24',
            'Pindah Agama Kristen, Masuk Kristen',
            NULL,
            '248.24 Pindah Agama Kristen, Masuk Kristen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '248.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":5,"raw_title":"248.24 Pindah Agama Kristen, Masuk Kristen"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '248.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '248.82',
            'Bimbingan Agama Kristen untuk Anak-anak',
            NULL,
            '248.82 Bimbingan Agama Kristen untuk Anak-anak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '248.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":5,"raw_title":"248.82 Bimbingan Agama Kristen untuk Anak-anak"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '248.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '248.83',
            'Bimbingan Agama Kristen untuk Remaja',
            NULL,
            '248.83 Bimbingan Agama Kristen untuk Remaja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '248.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":5,"raw_title":"248.83 Bimbingan Agama Kristen untuk Remaja"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '248.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '248.84',
            'Bimbingan Agama Kristen untuk Dewasa',
            NULL,
            '248.84 Bimbingan Agama Kristen untuk Dewasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '248.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":5,"raw_title":"248.84 Bimbingan Agama Kristen untuk Dewasa"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '248.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '248.85',
            'Bimbingan Agama Kristen untuk Orang Lanjut Usia, Bimbingan Agama Kristen untuk Orang Usia Lanjut',
            NULL,
            '248.85 Bimbingan Agama Kristen untuk Orang Lanjut Usia, Bimbingan Agama Kristen untuk Orang Usia Lanjut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '248.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":5,"raw_title":"248.85 Bimbingan Agama Kristen untuk Orang Lanjut Usia, Bimbingan Agama Kristen untuk Orang Usia Lanjut"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '248.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '248.86',
            'Bimbingan Agama Kristen untuk Orang Sakit, Bimbingan Agama Kristen untuk Penyandang Cacat',
            NULL,
            '248.86 Bimbingan Agama Kristen untuk Orang Sakit, Bimbingan Agama Kristen untuk Penyandang Cacat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '248.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Moral Kristen dan Teologi Peribadatan"}]'::jsonb,
            '[{"pdf_file":"Kelas 240-249.pdf","pdf_page":5,"raw_title":"248.86 Bimbingan Agama Kristen untuk Orang Sakit, Bimbingan Agama Kristen untuk Penyandang Cacat"}]'::jsonb,
            5,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '253.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '253.25',
            'Selibasi Kependetaan',
            NULL,
            '253.25 Selibasi Kependetaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '253.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":2,"raw_title":"253.25 Selibasi Kependetaan"}]'::jsonb,
            2,
            NULL,
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '253.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes,
            verified_at
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '253.52',
            'Psikologi Pastoral',
            NULL,
            '253.52 Psikologi Pastoral',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '253.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Gereja Kristen dan Ordo Keagamaan"},{"type":"note","text":"Psikologi kependetaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 250-259.pdf","pdf_page":2,"raw_title":"253.52 Psikologi Pastoral"}]'::jsonb,
            2,
            'Psikologi kependetaan masuk ke kelas ini.',
            pg_catalog.now()
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'Bagian 2 (DDC 230-259) BERHASIL DIIMPOR (Diunggah: %, Dilewati: %).', v_inserted_count, v_skipped_count;
END $$;
