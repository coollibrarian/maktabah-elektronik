-- ====================================================================
-- Maktabah Elektronik — DDC 750–759 (Seni Lukis & Lukisan) (Bagian 06 dari 13)
-- Total Entri: 68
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '750'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '750',
            'Seni Lukis dan Lukisan, Seni Melukis',
            NULL,
            '750 Seni Lukis dan Lukisan, Seni Melukis',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Karya komprehensif tentang lukisan dan seni melukis lukisan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":1,"raw_title":"750 Seni Lukis dan Lukisan, Seni Melukis"}]'::jsonb,
            1,
            'Karya komprehensif tentang lukisan dan seni melukis lukisan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '758.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '758.1',
            'Lukisan Lanskap, Melukis Lanskap',
            NULL,
            '758.1 Lukisan Lanskap, Melukis Lanskap',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Lukisan pemandangan alam, melukis pemandangan alam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":4,"raw_title":"758.1 Lukisan Lanskap, Melukis Lanskap"}]'::jsonb,
            4,
            'Lukisan pemandangan alam, melukis pemandangan alam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '758.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '758.2',
            'Lukisan Pemandangan Laut, Melukis Pemandangan Laut',
            NULL,
            '758.2 Lukisan Pemandangan Laut, Melukis Pemandangan Laut',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":5,"raw_title":"758.2 Lukisan Pemandangan Laut, Melukis Pemandangan Laut"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '758.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '758.3',
            'Lukisan Hewan, Melukis Hewan',
            NULL,
            '758.3 Lukisan Hewan, Melukis Hewan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":5,"raw_title":"758.3 Lukisan Hewan, Melukis Hewan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '758.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '758.4',
            'Lukisan Benda Mati, Melukis Benda Mati',
            NULL,
            '758.4 Lukisan Benda Mati, Melukis Benda Mati',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Lukisan bunga, melukis bunga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":5,"raw_title":"758.4 Lukisan Benda Mati, Melukis Benda Mati"}]'::jsonb,
            5,
            'Lukisan bunga, melukis bunga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '758.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '758.5',
            'Lukisan Tumbuhan, Melukis Tumbuhan',
            NULL,
            '758.5 Lukisan Tumbuhan, Melukis Tumbuhan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Lukisan tanaman, melukis tanaman, lukisan buah-buahan, melukis buah-buahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":5,"raw_title":"758.5 Lukisan Tumbuhan, Melukis Tumbuhan"}]'::jsonb,
            5,
            'Lukisan tanaman, melukis tanaman, lukisan buah-buahan, melukis buah-buahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '758.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '758.7',
            'Lukisan Pemandangan Kota, Melukis Pemandangan Kota',
            NULL,
            '758.7 Lukisan Pemandangan Kota, Melukis Pemandangan Kota',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":5,"raw_title":"758.7 Lukisan Pemandangan Kota, Melukis Pemandangan Kota"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '758.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '758.9',
            'Lukisan Objek Lainnya, Melukis Objek Lainnya',
            NULL,
            '758.9 Lukisan Objek Lainnya, Melukis Objek Lainnya',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Periodesasi Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":5,"raw_title":"758.9 Lukisan Objek Lainnya, Melukis Objek Lainnya"}]'::jsonb,
            5,
            'Periodesasi Seni Lukis dan Lukisan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '750.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '750.1',
            'Filsafat dan Teori Seni Lukis',
            NULL,
            '750.1 Filsafat dan Teori Seni Lukis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '750' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Estetika seni lukis, kritik dan apresiasi seni lukis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":1,"raw_title":"750.1 Filsafat dan Teori Seni Lukis"}]'::jsonb,
            1,
            'Estetika seni lukis, kritik dan apresiasi seni lukis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '750.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '750.3',
            'Kamus Seni Lukis, Ensiklopedia Seni Lukis, Konkordans Seni Lukis',
            NULL,
            '750.3 Kamus Seni Lukis, Ensiklopedia Seni Lukis, Konkordans Seni Lukis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '750' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Kamus karya seni, ensiklopedia karya seni, konkordans karya seni masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":1,"raw_title":"750.3 Kamus Seni Lukis, Ensiklopedia Seni Lukis, Konkordans Seni Lukis"}]'::jsonb,
            1,
            'Kamus karya seni, ensiklopedia karya seni, konkordans karya seni masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '750.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '750.5',
            'Terbitan Berseri Seni Lukis, Terbitan Berkala Seni Lukis',
            NULL,
            '750.5 Terbitan Berseri Seni Lukis, Terbitan Berkala Seni Lukis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '750' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Majalah seni lukis, jurnal seni lukis, buletin seni lukis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":1,"raw_title":"750.5 Terbitan Berseri Seni Lukis, Terbitan Berkala Seni Lukis"}]'::jsonb,
            1,
            'Majalah seni lukis, jurnal seni lukis, buletin seni lukis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '750.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '750.7',
            'Pendidikan Seni Lukis, Pelatihan Seni Lukis',
            NULL,
            '750.7 Pendidikan Seni Lukis, Pelatihan Seni Lukis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '750' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":1,"raw_title":"750.7 Pendidikan Seni Lukis, Pelatihan Seni Lukis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '750.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '750.25',
            'Direktori Seni Lukis',
            NULL,
            '750.25 Direktori Seni Lukis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '750' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":1,"raw_title":"750.25 Direktori Seni Lukis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751',
            'Teknik Seni Lukis, Prosedur Seni Lukis',
            NULL,
            '751 Teknik Seni Lukis, Prosedur Seni Lukis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '750' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":2,"raw_title":"751 Teknik Seni Lukis, Prosedur Seni Lukis"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '752'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '752',
            'Seni Warna, Seni Pewarnaan',
            NULL,
            '752 Seni Warna, Seni Pewarnaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '750' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Seni mewarna, seni mewarnai masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":3,"raw_title":"752 Seni Warna, Seni Pewarnaan"}]'::jsonb,
            3,
            'Seni mewarna, seni mewarnai masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '753'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '753',
            'Ikonografi dalam Seni Lukis',
            NULL,
            '753 Ikonografi dalam Seni Lukis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '750' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":3,"raw_title":"753 Ikonografi dalam Seni Lukis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '754'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '754',
            'Aliran Seni Lukis, Aliran Lukisan',
            NULL,
            '754 Aliran Seni Lukis, Aliran Lukisan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '750' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":4,"raw_title":"754 Aliran Seni Lukis, Aliran Lukisan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '755'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '755',
            'Lukisan yang Berhubungan dengan Keagamaan',
            NULL,
            '755 Lukisan yang Berhubungan dengan Keagamaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '750' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Lukisan yang berhubungan dengan simbol keagamaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":4,"raw_title":"755 Lukisan yang Berhubungan dengan Keagamaan"}]'::jsonb,
            4,
            'Lukisan yang berhubungan dengan simbol keagamaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '756'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '756',
            'Tidak Digunakan',
            NULL,
            '756 Tidak Digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '750' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Lukisan Bentuk Manusia"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":4,"raw_title":"756 Tidak Digunakan"}]'::jsonb,
            4,
            'Lukisan Bentuk Manusia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '757'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '757',
            'Lukisan Bentuk Manusia, Melukis Bentuk Manusia',
            NULL,
            '757 Lukisan Bentuk Manusia, Melukis Bentuk Manusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '750' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Melukis potret, melukis laki-laki, melukis perempuan, melukis anak-anak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":4,"raw_title":"757 Lukisan Bentuk Manusia, Melukis Bentuk Manusia"}]'::jsonb,
            4,
            'Melukis potret, melukis laki-laki, melukis perempuan, melukis anak-anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759',
            'Periodesasi Seni Lukis dan Lukisan',
            NULL,
            '759 Periodesasi Seni Lukis dan Lukisan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '750' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Karya komprehensif tentang sejarah seni lukis, karya komprehensif tentang sejarah lukisan masuk ke kelas ini."},{"type":"note","text":"Juga pelukis, ahli seni lukis."},{"type":"note","text":"Nomor opsional: 927.5 biografi ahli seni lukis, biografi pelukis."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":5,"raw_title":"759 Periodesasi Seni Lukis dan Lukisan"}]'::jsonb,
            5,
            'Karya komprehensif tentang sejarah seni lukis, karya komprehensif tentang sejarah lukisan masuk ke kelas ini.
Juga pelukis, ahli seni lukis.
Nomor opsional: 927.5 biografi ahli seni lukis, biografi pelukis.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '750.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '750.72',
            'Riset Penelitian Seni Lukis',
            NULL,
            '750.72 Riset Penelitian Seni Lukis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '750.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Eksperimen seni lukis masuk ke kelas ini."},{"type":"note","text":"Teknik dan Prosedur Seni Lukis"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":1,"raw_title":"750.72 Riset Penelitian Seni Lukis"}]'::jsonb,
            1,
            'Eksperimen seni lukis masuk ke kelas ini.
Teknik dan Prosedur Seni Lukis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.1 - 751.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.1 - 751.8',
            'Subdivisi Standar dari Seni Lukis',
            NULL,
            '751.1 - 751.8 Subdivisi Standar dari Seni Lukis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":1,"raw_title":"751.1 - 751.8 Subdivisi Standar dari Seni Lukis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.2',
            'Bahan Seni Lukis',
            NULL,
            '751.2 Bahan Seni Lukis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":2,"raw_title":"751.2 Bahan Seni Lukis"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.5',
            'Teknik Reproduksi Seni Lukis, Teknik Reproduksi Lukisan',
            NULL,
            '751.5 Teknik Reproduksi Seni Lukis, Teknik Reproduksi Lukisan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":2,"raw_title":"751.5 Teknik Reproduksi Seni Lukis, Teknik Reproduksi Lukisan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.6',
            'Perawatan dan Perbaikan Lukisan',
            NULL,
            '751.6 Perawatan dan Perbaikan Lukisan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":3,"raw_title":"751.6 Perawatan dan Perbaikan Lukisan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.7',
            'Lukisan dalam Bentuk Khusus',
            NULL,
            '751.7 Lukisan dalam Bentuk Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":3,"raw_title":"751.7 Lukisan dalam Bentuk Khusus"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.43',
            'Melukis dengan Tempera',
            NULL,
            '751.43 Melukis dengan Tempera',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":2,"raw_title":"751.43 Melukis dengan Tempera"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.44',
            'Melukis dengan Fresco',
            NULL,
            '751.44 Melukis dengan Fresco',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":2,"raw_title":"751.44 Melukis dengan Fresco"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.45',
            'Melukis dengan Cat Minyak',
            NULL,
            '751.45 Melukis dengan Cat Minyak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":2,"raw_title":"751.45 Melukis dengan Cat Minyak"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.46',
            'Melukis dengan Lilin',
            NULL,
            '751.46 Melukis dengan Lilin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":2,"raw_title":"751.46 Melukis dengan Lilin"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.49',
            'Melukis dengan Jari, Melukis dengan Polimer, Melukis dengan Pasir',
            NULL,
            '751.49 Melukis dengan Jari, Melukis dengan Polimer, Melukis dengan Pasir',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":2,"raw_title":"751.49 Melukis dengan Jari, Melukis dengan Polimer, Melukis dengan Pasir"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.422',
            'Melukis dengan Cat Air',
            NULL,
            '751.422 Melukis dengan Cat Air',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":2,"raw_title":"751.422 Melukis dengan Cat Air"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.425'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.425',
            'Melukis dengan Tinta',
            NULL,
            '751.425 Melukis dengan Tinta',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":2,"raw_title":"751.425 Melukis dengan Tinta"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.426'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.426',
            'Melukis dengan Akrilik',
            NULL,
            '751.426 Melukis dengan Akrilik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":2,"raw_title":"751.426 Melukis dengan Akrilik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '753.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '753.6',
            'Lukisan yang Berhubungan dengan Simbolisme dan Kiasan',
            NULL,
            '753.6 Lukisan yang Berhubungan dengan Simbolisme dan Kiasan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '753' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"exclusion_note","text":"Jangan digunakan untuk lukisan simbolisme keagamaan; kelaskan di 755."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":3,"raw_title":"753.6 Lukisan yang Berhubungan dengan Simbolisme dan Kiasan"}]'::jsonb,
            3,
            'Jangan digunakan untuk lukisan simbolisme keagamaan; kelaskan di 755.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '753.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '753.7',
            'Lukisan yang Berhubungan dengan Mitos dan Legenda',
            NULL,
            '753.7 Lukisan yang Berhubungan dengan Mitos dan Legenda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '753' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":3,"raw_title":"753.7 Lukisan yang Berhubungan dengan Mitos dan Legenda"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '757.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '757.3',
            'Melukis Laki-laki, Melukis Pria',
            NULL,
            '757.3 Melukis Laki-laki, Melukis Pria',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '757' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Lukisan laki-laki, lukisan pria masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":4,"raw_title":"757.3 Melukis Laki-laki, Melukis Pria"}]'::jsonb,
            4,
            'Lukisan laki-laki, lukisan pria masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '757.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '757.4',
            'Melukis Perempuan, Melukis Wanita',
            NULL,
            '757.4 Melukis Perempuan, Melukis Wanita',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '757' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Lukisan perempuan, lukisan wanita masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":4,"raw_title":"757.4 Melukis Perempuan, Melukis Wanita"}]'::jsonb,
            4,
            'Lukisan perempuan, lukisan wanita masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '757.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '757.6',
            'Melukis Anak-anak',
            NULL,
            '757.6 Melukis Anak-anak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '757' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Lukisan anak-anak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":4,"raw_title":"757.6 Melukis Anak-anak"}]'::jsonb,
            4,
            'Lukisan anak-anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '757.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '757.8',
            'Lukisan Erotis, Melukis Erotis',
            NULL,
            '757.8 Lukisan Erotis, Melukis Erotis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '757' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Melukisan telanjang, lukisan telanjang masuk ke kelas ini."},{"type":"note","text":"Seni Lukis dan Lukisan dengan Objek Alam dan Objek Lainnya"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":4,"raw_title":"757.8 Lukisan Erotis, Melukis Erotis"}]'::jsonb,
            4,
            'Melukisan telanjang, lukisan telanjang masuk ke kelas ini.
Seni Lukis dan Lukisan dengan Objek Alam dan Objek Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.01',
            'Seni Lukis dan Lukisan sampai dengan Tahun 499',
            NULL,
            '759.01 Seni Lukis dan Lukisan sampai dengan Tahun 499',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Seni lukis zaman batu, seni lukis zaman prasejarah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":5,"raw_title":"759.01 Seni Lukis dan Lukisan sampai dengan Tahun 499"}]'::jsonb,
            5,
            'Seni lukis zaman batu, seni lukis zaman prasejarah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.1',
            'Seni Lukis dan Lukisan Amerika Utara',
            NULL,
            '759.1 Seni Lukis dan Lukisan Amerika Utara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Seni lukis dan lukisan Amerika Serikat dan Kanada masuk ke kelas ini."},{"type":"note","text":"Juga sejarah seni lukis dan lukisan Amerika Serikat dan Kanada."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":6,"raw_title":"759.1 Seni Lukis dan Lukisan Amerika Utara"}]'::jsonb,
            6,
            'Seni lukis dan lukisan Amerika Serikat dan Kanada masuk ke kelas ini.
Juga sejarah seni lukis dan lukisan Amerika Serikat dan Kanada.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.1 - 759.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.1 - 759.9',
            'Sejarah Seni Lukis dan Lukisan, Lokasi Geografis Tertentu Seni Lukis dan Lukisan',
            NULL,
            '759.1 - 759.9 Sejarah Seni Lukis dan Lukisan, Lokasi Geografis Tertentu Seni Lukis dan Lukisan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":6,"raw_title":"759.1 - 759.9 Sejarah Seni Lukis dan Lukisan, Lokasi Geografis Tertentu Seni Lukis dan Lukisan"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.02',
            'Seni Lukis dan Lukisan Tahun 500 sampai dengan Tahun 1399',
            NULL,
            '759.02 Seni Lukis dan Lukisan Tahun 500 sampai dengan Tahun 1399',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":5,"raw_title":"759.02 Seni Lukis dan Lukisan Tahun 500 sampai dengan Tahun 1399"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.2',
            'Seni Lukis dan Lukisan Britania Raya',
            NULL,
            '759.2 Seni Lukis dan Lukisan Britania Raya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Sejarah seni lukis dan lukisan Britania Raya masuk ke kelas ini."},{"type":"note","text":"Juga seni lukis dan lukisan Inggris, Skotlandia, Irlandia, dan Wales."},{"type":"note","text":"Juga sejarah seni lukis dan lukisan Inggris, Skotlandia, Irlandia, dan Wales."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":6,"raw_title":"759.2 Seni Lukis dan Lukisan Britania Raya"}]'::jsonb,
            6,
            'Sejarah seni lukis dan lukisan Britania Raya masuk ke kelas ini.
Juga seni lukis dan lukisan Inggris, Skotlandia, Irlandia, dan Wales.
Juga sejarah seni lukis dan lukisan Inggris, Skotlandia, Irlandia, dan Wales.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.03',
            'Seni Lukis dan Lukisan Tahun 1400 sampai dengan Tahun 1499, Seni Lukis Renaissance',
            NULL,
            '759.03 Seni Lukis dan Lukisan Tahun 1400 sampai dengan Tahun 1499, Seni Lukis Renaissance',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":6,"raw_title":"759.03 Seni Lukis dan Lukisan Tahun 1400 sampai dengan Tahun 1499, Seni Lukis Renaissance"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.3 - 759.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.3 - 759.8',
            'Seni Lukis dan Lukisan Eropa',
            NULL,
            '759.3 - 759.8 Seni Lukis dan Lukisan Eropa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Sejarah seni lukis dan lukisan di Eropa masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 759 dengan mengikuti angka 4 notasi 43 - 48 dari Tabel 2 ."},{"type":"example","text":"Contoh: seni lukis dan lukisan Peracis 759.4 (bukan 759.44)."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":7,"raw_title":"759.3 - 759.8 Seni Lukis dan Lukisan Eropa"}]'::jsonb,
            7,
            'Sejarah seni lukis dan lukisan di Eropa masuk ke kelas ini.
Tambahkan pada nomor dasar 759 dengan mengikuti angka 4 notasi 43 - 48 dari Tabel 2 .
Contoh: seni lukis dan lukisan Peracis 759.4 (bukan 759.44).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.04',
            'Seni Lukis dan Lukisan Tahun 1600 sampai dengan Tahun 1799',
            NULL,
            '759.04 Seni Lukis dan Lukisan Tahun 1600 sampai dengan Tahun 1799',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":6,"raw_title":"759.04 Seni Lukis dan Lukisan Tahun 1600 sampai dengan Tahun 1799"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.05',
            'Seni Lukis dan Lukisan Tahun 1800 sampai dengan Tahun 1899',
            NULL,
            '759.05 Seni Lukis dan Lukisan Tahun 1800 sampai dengan Tahun 1899',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":6,"raw_title":"759.05 Seni Lukis dan Lukisan Tahun 1800 sampai dengan Tahun 1899"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.06',
            'Seni Lukis dan Lukisan Tahun 1900 sampai dengan Tahun 1999, Seni Lukis Modern',
            NULL,
            '759.06 Seni Lukis dan Lukisan Tahun 1900 sampai dengan Tahun 1999, Seni Lukis Modern',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":6,"raw_title":"759.06 Seni Lukis dan Lukisan Tahun 1900 sampai dengan Tahun 1999, Seni Lukis Modern"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.07',
            'Seni Lukis dan Lukisan Tahun 2000 sampai dengan Tahun 2099',
            NULL,
            '759.07 Seni Lukis dan Lukisan Tahun 2000 sampai dengan Tahun 2099',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Sejarah Seni Lukis dan Lukisan, Lokasi Geografis Tertentu Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":6,"raw_title":"759.07 Seni Lukis dan Lukisan Tahun 2000 sampai dengan Tahun 2099"}]'::jsonb,
            6,
            'Sejarah Seni Lukis dan Lukisan, Lokasi Geografis Tertentu Seni Lukis dan Lukisan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.93 - 759.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.93 - 759.99',
            'Seni Lukis dan Lukisan dari Lokasi Lain',
            NULL,
            '759.93 - 759.99 Seni Lukis dan Lukisan dari Lokasi Lain',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Sejarah seni lukis dan lukisan dari lokasi lain masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 759.9 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: seni lukis dan lukisan Jepang 759.952, sejarah seni lukis dan lukisan Jepang 759.952."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":7,"raw_title":"759.93 - 759.99 Seni Lukis dan Lukisan dari Lokasi Lain"}]'::jsonb,
            7,
            'Sejarah seni lukis dan lukisan dari lokasi lain masuk ke kelas ini.
Tambahkan pada nomor dasar 759.9 notasi 3 - 9 dari Tabel 2 .
Contoh: seni lukis dan lukisan Jepang 759.952, sejarah seni lukis dan lukisan Jepang 759.952.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.9598',
            'Seni Lukis dan Lukisan Indonesia',
            NULL,
            '759.9598 Seni Lukis dan Lukisan Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Sejarah seni lukis dan lukisan Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 759.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: seni lukis dan lukisan Bali 759.959862, sejarah seni lukis dan lukisan Bali 759.959862."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":7,"raw_title":"759.9598 Seni Lukis dan Lukisan Indonesia"}]'::jsonb,
            7,
            'Sejarah seni lukis dan lukisan Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 759.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: seni lukis dan lukisan Bali 759.959862, sejarah seni lukis dan lukisan Bali 759.959862.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.58',
            'Pemalsuan Lukisan, Pengubahan Lukisan',
            NULL,
            '751.58 Pemalsuan Lukisan, Pengubahan Lukisan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":2,"raw_title":"751.58 Pemalsuan Lukisan, Pengubahan Lukisan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.62',
            'Konservasi, Preservasi, dan Restorasi Lukisan',
            NULL,
            '751.62 Konservasi, Preservasi, dan Restorasi Lukisan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":3,"raw_title":"751.62 Konservasi, Preservasi, dan Restorasi Lukisan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.73',
            'Lukisan Mural dan Fresco',
            NULL,
            '751.73 Lukisan Mural dan Fresco',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"},{"type":"note","text":"Lukisan dinding, lukisan tembok masuk ke kelas ini."},{"type":"note","text":"Juga lukisan jalanan."}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":3,"raw_title":"751.73 Lukisan Mural dan Fresco"}]'::jsonb,
            3,
            'Lukisan dinding, lukisan tembok masuk ke kelas ini.
Juga lukisan jalanan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.74',
            'Lukisan Panorama, Siklorama, dan Diorama',
            NULL,
            '751.74 Lukisan Panorama, Siklorama, dan Diorama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":3,"raw_title":"751.74 Lukisan Panorama, Siklorama, dan Diorama"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.75',
            'Lukisan Panggung',
            NULL,
            '751.75 Lukisan Panggung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":3,"raw_title":"751.75 Lukisan Panggung"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.76',
            'Lukisan Kaca',
            NULL,
            '751.76 Lukisan Kaca',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":3,"raw_title":"751.76 Lukisan Kaca"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.77',
            'Lukisan Miniatur',
            NULL,
            '751.77 Lukisan Miniatur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":3,"raw_title":"751.77 Lukisan Miniatur"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.493'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.493',
            'Melukis dengan Kolase',
            NULL,
            '751.493 Melukis dengan Kolase',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751.49' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":2,"raw_title":"751.493 Melukis dengan Kolase"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '751.494'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '751.494',
            'Melukis dengan Airbrush',
            NULL,
            '751.494 Melukis dengan Airbrush',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '751.49' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":2,"raw_title":"751.494 Melukis dengan Airbrush"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.022',
            'Seni Lukis dan Lukisan Tahun 1200 sampai dengan Tahun 1399, Seni Lukis Gothic',
            NULL,
            '759.022 Seni Lukis dan Lukisan Tahun 1200 sampai dengan Tahun 1399, Seni Lukis Gothic',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":6,"raw_title":"759.022 Seni Lukis dan Lukisan Tahun 1200 sampai dengan Tahun 1399, Seni Lukis Gothic"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.046'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.046',
            'Seni Lukis dan Lukisan Barok',
            NULL,
            '759.046 Seni Lukis dan Lukisan Barok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":6,"raw_title":"759.046 Seni Lukis dan Lukisan Barok"},{"file":"Kelas 750-759.pdf","page":6,"raw_title":"759.046 Seni Lukis dan Lukisan Rokoko"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.0212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.0212',
            'Seni Lukis dan Lukisan Zaman Awal Kekristenan',
            NULL,
            '759.0212 Seni Lukis dan Lukisan Zaman Awal Kekristenan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":5,"raw_title":"759.0212 Seni Lukis dan Lukisan Zaman Awal Kekristenan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.0214'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.0214',
            'Seni Lukis dan Lukisan Bizantium',
            NULL,
            '759.0214 Seni Lukis dan Lukisan Bizantium',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":6,"raw_title":"759.0214 Seni Lukis dan Lukisan Bizantium"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '759.0216'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '759.0216',
            'Seni Lukis dan Lukisan Romanesque',
            NULL,
            '759.0216 Seni Lukis dan Lukisan Romanesque',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '759.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Lukis dan Lukisan"}]'::jsonb,
            '[{"file":"Kelas 750-759.pdf","page":6,"raw_title":"759.0216 Seni Lukis dan Lukisan Romanesque"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 750–759 (Seni Lukis & Lukisan) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
