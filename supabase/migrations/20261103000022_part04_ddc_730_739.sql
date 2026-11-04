-- ====================================================================
-- Maktabah Elektronik — DDC 730–739 (Seni Patung, Keramik & Seni Logam) (Bagian 04 dari 13)
-- Total Entri: 90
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '730'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '730',
            'Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa',
            NULL,
            '730 Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni pahat, seni arca masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":1,"raw_title":"730 Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            1,
            'Seni pahat, seni arca masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '733.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '733.3',
            'Seni Patung dan Seni Pahat Yunani Kuno',
            NULL,
            '733.3 Seni Patung dan Seni Pahat Yunani Kuno',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni patung dan seni pahat Helenik kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":4,"raw_title":"733.3 Seni Patung dan Seni Pahat Yunani Kuno"}]'::jsonb,
            4,
            'Seni patung dan seni pahat Helenik kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '733.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '733.4',
            'Seni Patung dan Seni Pahat Etruska Kuno',
            NULL,
            '733.4 Seni Patung dan Seni Pahat Etruska Kuno',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":4,"raw_title":"733.4 Seni Patung dan Seni Pahat Etruska Kuno"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '733.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '733.5',
            'Seni Patung dan Seni Pahat Romawi Kuno',
            NULL,
            '733.5 Seni Patung dan Seni Pahat Romawi Kuno',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni patung dan seni pahat zaman kekaisaran Romawi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":4,"raw_title":"733.5 Seni Patung dan Seni Pahat Romawi Kuno"}]'::jsonb,
            4,
            'Seni patung dan seni pahat zaman kekaisaran Romawi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '735.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '735.21',
            'Seni Patung dan Seni Pahat Tahun 1400 sampai dengan Tahun 1799',
            NULL,
            '735.21 Seni Patung dan Seni Pahat Tahun 1400 sampai dengan Tahun 1799',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":5,"raw_title":"735.21 Seni Patung dan Seni Pahat Tahun 1400 sampai dengan Tahun 1799"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '735.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '735.22',
            'Seni Patung dan Seni Pahat Tahun 1800 sampai dengan Tahun 1899',
            NULL,
            '735.22 Seni Patung dan Seni Pahat Tahun 1800 sampai dengan Tahun 1899',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":5,"raw_title":"735.22 Seni Patung dan Seni Pahat Tahun 1800 sampai dengan Tahun 1899"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '735.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '735.23',
            'Seni Patung dan Seni Pahat Tahun 1900 sampai dengan Tahun 1999',
            NULL,
            '735.23 Seni Patung dan Seni Pahat Tahun 1900 sampai dengan Tahun 1999',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":5,"raw_title":"735.23 Seni Patung dan Seni Pahat Tahun 1900 sampai dengan Tahun 1999"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '735.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '735.24',
            'Seni Patung dan Seni Pahat Tahun 2000 sampai dengan Tahun 2099',
            NULL,
            '735.24 Seni Patung dan Seni Pahat Tahun 2000 sampai dengan Tahun 2099',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni Plastik Lainnya"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":5,"raw_title":"735.24 Seni Patung dan Seni Pahat Tahun 2000 sampai dengan Tahun 2099"}]'::jsonb,
            5,
            'Seni Plastik Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '730.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '730.1',
            'Filsafat dan Teori Seni Patung dan Seni Plastik',
            NULL,
            '730.1 Filsafat dan Teori Seni Patung dan Seni Plastik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Filsafat dan teori seni pahat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":1,"raw_title":"730.1 Filsafat dan Teori Seni Patung dan Seni Plastik"}]'::jsonb,
            1,
            'Filsafat dan teori seni pahat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '730.1 -730.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '730.1 -730.9',
            'Subdivisi Standar dari Seni Patung dan Seni Plastik',
            NULL,
            '730.1 -730.9 Subdivisi Standar dari Seni Patung dan Seni Plastik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":1,"raw_title":"730.1 -730.9 Subdivisi Standar dari Seni Patung dan Seni Plastik"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '730.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '730.3',
            'Kamus Seni Patung dan Seni Plastik, Ensiklopedia Seni Patung dan Seni Plastik, Konkordans Seni Patung dan Seni',
            NULL,
            '730.3 Kamus Seni Patung dan Seni Plastik, Ensiklopedia Seni Patung dan Seni Plastik, Konkordans Seni Patung dan Seni',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Plastik"},{"type":"note","text":"Kamus seni pahat, ensiklopedia seni pahat, konkordans seni pahat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":1,"raw_title":"730.3 Kamus Seni Patung dan Seni Plastik, Ensiklopedia Seni Patung dan Seni Plastik, Konkordans Seni Patung dan Seni"}]'::jsonb,
            1,
            'Plastik
Kamus seni pahat, ensiklopedia seni pahat, konkordans seni pahat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '730.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '730.5',
            'Terbitan Berseri Seni Patung dan Seni Plastik, Terbitan Berkala Seni Patung dan Seni Plastik',
            NULL,
            '730.5 Terbitan Berseri Seni Patung dan Seni Plastik, Terbitan Berkala Seni Patung dan Seni Plastik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Majalah seni patung dan seni plastik, jurnal seni patung dan seni plastik, buletin seni patung dan seni plastik masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah seni pahat, jurnal seni pahat, buletin seni pahat."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":1,"raw_title":"730.5 Terbitan Berseri Seni Patung dan Seni Plastik, Terbitan Berkala Seni Patung dan Seni Plastik"}]'::jsonb,
            1,
            'Majalah seni patung dan seni plastik, jurnal seni patung dan seni plastik, buletin seni patung dan seni plastik masuk ke kelas ini.
Begitu juga majalah seni pahat, jurnal seni pahat, buletin seni pahat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '730.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '730.7',
            'Pendidikan Seni Patung dan Seni Plastik, Pelatihan Seni Patung dan Seni Plastik',
            NULL,
            '730.7 Pendidikan Seni Patung dan Seni Plastik, Pelatihan Seni Patung dan Seni Plastik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Pendidikan seni pahat, pelatihan seni pahat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":1,"raw_title":"730.7 Pendidikan Seni Patung dan Seni Plastik, Pelatihan Seni Patung dan Seni Plastik"}]'::jsonb,
            1,
            'Pendidikan seni pahat, pelatihan seni pahat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '730.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '730.9',
            'Sejarah Seni Patung dan Seni Plastik, Lokasi Geografis Tertentu Seni Patung dan Seni Plastik',
            NULL,
            '730.9 Sejarah Seni Patung dan Seni Plastik, Lokasi Geografis Tertentu Seni Patung dan Seni Plastik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Sejarah seni pahat, lokasi geografis tertentu seni pahat masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: seni patung dan seni plastik di Indonesia 730.9598, sejarah seni pahat di Indonesia 730.9598."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":2,"raw_title":"730.9 Sejarah Seni Patung dan Seni Plastik, Lokasi Geografis Tertentu Seni Patung dan Seni Plastik"}]'::jsonb,
            2,
            'Sejarah seni pahat, lokasi geografis tertentu seni pahat masuk ke kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: seni patung dan seni plastik di Indonesia 730.9598, sejarah seni pahat di Indonesia 730.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '730.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '730.25',
            'Direktori Seni Patung dan Seni Plastik',
            NULL,
            '730.25 Direktori Seni Patung dan Seni Plastik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Direktori seni pahat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":1,"raw_title":"730.25 Direktori Seni Patung dan Seni Plastik"}]'::jsonb,
            1,
            'Direktori seni pahat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '731'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '731',
            'Proses dan Penyajian Seni Patung, Proses dan Penyajian Seni Pahat',
            NULL,
            '731 Proses dan Penyajian Seni Patung, Proses dan Penyajian Seni Pahat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":2,"raw_title":"731 Proses dan Penyajian Seni Patung, Proses dan Penyajian Seni Pahat"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '732'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '732',
            'Seni Patung dan Seni Pahat Zaman Kuno sampai dengan Tahun 500',
            NULL,
            '732 Seni Patung dan Seni Pahat Zaman Kuno sampai dengan Tahun 500',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Artefak kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":3,"raw_title":"732 Seni Patung dan Seni Pahat Zaman Kuno sampai dengan Tahun 500"}]'::jsonb,
            3,
            'Artefak kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '734'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '734',
            'Seni Patung dan Seni Pahat Tahun 500 sampai dengan Tahun 1399',
            NULL,
            '734 Seni Patung dan Seni Pahat Tahun 500 sampai dengan Tahun 1399',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni patung dan seni pahat Abad Pertengahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":4,"raw_title":"734 Seni Patung dan Seni Pahat Tahun 500 sampai dengan Tahun 1399"}]'::jsonb,
            4,
            'Seni patung dan seni pahat Abad Pertengahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '736'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '736',
            'Seni Ukir dan Ukiran',
            NULL,
            '736 Seni Ukir dan Ukiran',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Mengukir masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni ukir logam; kelaskan di 765."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":5,"raw_title":"736 Seni Ukir dan Ukiran"}]'::jsonb,
            5,
            'Mengukir masuk ke kelas ini.
Jangan digunakan untuk seni ukir logam; kelaskan di 765.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '737'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '737',
            'Numismatik dan Sigilografi',
            NULL,
            '737 Numismatik dan Sigilografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Numismatik: pengetauan atau cara-cara pengumpulan mata uang, koleksi mata uang."},{"type":"note","text":"Numismatik dan sigilografi atau numismatik saja masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sigilografi saja; kelaskan di 737.6."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":6,"raw_title":"737 Numismatik dan Sigilografi"}]'::jsonb,
            6,
            'Numismatik: pengetauan atau cara-cara pengumpulan mata uang, koleksi mata uang.
Numismatik dan sigilografi atau numismatik saja masuk ke kelas ini.
Jangan digunakan untuk sigilografi saja; kelaskan di 737.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738',
            'Seni Keramik',
            NULL,
            '738 Seni Keramik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Barang-barang tembikar masuk ke kelas ini."},{"type":"note","text":"Begitu juga kerajinan keramik."},{"type":"note","text":"Begitu juga pengrajin keramik."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":7,"raw_title":"738 Seni Keramik"}]'::jsonb,
            7,
            'Barang-barang tembikar masuk ke kelas ini.
Begitu juga kerajinan keramik.
Begitu juga pengrajin keramik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739',
            'Seni Logam, Kerajinan Logam',
            NULL,
            '739 Seni Logam, Kerajinan Logam',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"exclusion_note","text":"Jangan digunakan untuk kerajinan tangan dari logam; kelaskan di 745.56."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni ukir logam; kelaskan di 765."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":9,"raw_title":"739 Seni Logam, Kerajinan Logam"}]'::jsonb,
            9,
            'Jangan digunakan untuk kerajinan tangan dari logam; kelaskan di 745.56.
Jangan digunakan untuk seni ukir logam; kelaskan di 765.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '730.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '730.72',
            'Riset Penelitian Seni Patung dan Seni Plastik',
            NULL,
            '730.72 Riset Penelitian Seni Patung dan Seni Plastik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Eksperimen seni patung dan seni plastik masuk ke kelas ini."},{"type":"note","text":"Begitu juga riset penelitian seni pahat, eksperimen seni pahat."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":2,"raw_title":"730.72 Riset Penelitian Seni Patung dan Seni Plastik"}]'::jsonb,
            2,
            'Eksperimen seni patung dan seni plastik masuk ke kelas ini.
Begitu juga riset penelitian seni pahat, eksperimen seni pahat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '730.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '730.92',
            'Ahli Seni Patung dan Seni Plastik',
            NULL,
            '730.92 Ahli Seni Patung dan Seni Plastik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '730.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Nomor opsional: 927.3 biografi pematung, biografi pemahat."},{"type":"note","text":"Pematung, pemahat, perupa masuk ke kelas ini."},{"type":"note","text":"Seni Patung, Seni Pahat"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":2,"raw_title":"730.92 Ahli Seni Patung dan Seni Plastik"}]'::jsonb,
            2,
            'Nomor opsional: 927.3 biografi pematung, biografi pemahat.
Pematung, pemahat, perupa masuk ke kelas ini.
Seni Patung, Seni Pahat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '731.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '731.2',
            'Bahan-bahan Seni Patung',
            NULL,
            '731.2 Bahan-bahan Seni Patung',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '731' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Bahan-bahan seni pahat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":2,"raw_title":"731.2 Bahan-bahan Seni Patung"}]'::jsonb,
            2,
            'Bahan-bahan seni pahat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '731.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '731.3',
            'Peralatan dan Perlengkapan Seni Patung',
            NULL,
            '731.3 Peralatan dan Perlengkapan Seni Patung',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '731' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Peralatan dan perlengkapan seni pahat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":2,"raw_title":"731.3 Peralatan dan Perlengkapan Seni Patung"}]'::jsonb,
            2,
            'Peralatan dan perlengkapan seni pahat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '731.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '731.4',
            'Teknik Seni Patung, Prosedur Seni Patung',
            NULL,
            '731.4 Teknik Seni Patung, Prosedur Seni Patung',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '731' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Teknik seni pahat, prosedur seni pahat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":2,"raw_title":"731.4 Teknik Seni Patung, Prosedur Seni Patung"}]'::jsonb,
            2,
            'Teknik seni pahat, prosedur seni pahat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '731.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '731.5',
            'Bentuk-bentuk Teknik Patung dan Teknik Pahat',
            NULL,
            '731.5 Bentuk-bentuk Teknik Patung dan Teknik Pahat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '731' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Teknik pahat untuk relief, teknik pahat untuk gapura dan pintu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":3,"raw_title":"731.5 Bentuk-bentuk Teknik Patung dan Teknik Pahat"}]'::jsonb,
            3,
            'Teknik pahat untuk relief, teknik pahat untuk gapura dan pintu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '731.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '731.7',
            'Seni Patung dan Seni Pahat Khusus',
            NULL,
            '731.7 Seni Patung dan Seni Pahat Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '731' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni patung dekoratif, seni patung untuk taman, seni pahat topeng, seni pahat monumen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":3,"raw_title":"731.7 Seni Patung dan Seni Pahat Khusus"}]'::jsonb,
            3,
            'Seni patung dekoratif, seni patung untuk taman, seni pahat topeng, seni pahat monumen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '731.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '731.8',
            'Ikonografi dalam Seni Patung',
            NULL,
            '731.8 Ikonografi dalam Seni Patung',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '731' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Aliran dan Gaya Seni Patung"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":3,"raw_title":"731.8 Ikonografi dalam Seni Patung"}]'::jsonb,
            3,
            'Aliran dan Gaya Seni Patung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '732.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '732.2',
            'Seni Patung dan Seni Pahat Zaman Prasejarah',
            NULL,
            '732.2 Seni Patung dan Seni Pahat Zaman Prasejarah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '732' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni patung dan seni pahat zaman paleolitikum, seni patung dan seni pahat zaman batu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":3,"raw_title":"732.2 Seni Patung dan Seni Pahat Zaman Prasejarah"}]'::jsonb,
            3,
            'Seni patung dan seni pahat zaman paleolitikum, seni patung dan seni pahat zaman batu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '732.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '732.3',
            'Seni Patung dan Seni Pahat Palestina Kuno',
            NULL,
            '732.3 Seni Patung dan Seni Pahat Palestina Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '732' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni patung dan seni pahat Yahudi kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":3,"raw_title":"732.3 Seni Patung dan Seni Pahat Palestina Kuno"}]'::jsonb,
            3,
            'Seni patung dan seni pahat Yahudi kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '732.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '732.4',
            'Seni Patung dan Seni Pahat Asia Selatan dan Asia Tenggara Kuno',
            NULL,
            '732.4 Seni Patung dan Seni Pahat Asia Selatan dan Asia Tenggara Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '732' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni patung dan seni pahat India kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":3,"raw_title":"732.4 Seni Patung dan Seni Pahat Asia Selatan dan Asia Tenggara Kuno"}]'::jsonb,
            3,
            'Seni patung dan seni pahat India kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '732.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '732.5',
            'Seni Patung dan Seni Pahat Mesopotamia dan Persia Kuno',
            NULL,
            '732.5 Seni Patung dan Seni Pahat Mesopotamia dan Persia Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '732' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":3,"raw_title":"732.5 Seni Patung dan Seni Pahat Mesopotamia dan Persia Kuno"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '732.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '732.6',
            'Seni Patung dan Seni Pahat Eropa Kuno',
            NULL,
            '732.6 Seni Patung dan Seni Pahat Eropa Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '732' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni patung dan seni pahat Inggris kuno, seni patung dan seni pahat Jerman kuno, seni patung dan seni pahat Iberia kuno, seni patung"},{"type":"note","text":"dan seni pahat Slavia kuno masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni patung dan seni pahat Yunani kuno; kelaskan di 733.3."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni patung dan seni pahat Etruska kuno; kelaskan di 733.4."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni patung dan seni pahat Romawi kuno; kelaskan di 733.5."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":4,"raw_title":"732.6 Seni Patung dan Seni Pahat Eropa Kuno"}]'::jsonb,
            4,
            'Seni patung dan seni pahat Inggris kuno, seni patung dan seni pahat Jerman kuno, seni patung dan seni pahat Iberia kuno, seni patung
dan seni pahat Slavia kuno masuk ke kelas ini.
Jangan digunakan untuk seni patung dan seni pahat Yunani kuno; kelaskan di 733.3.
Jangan digunakan untuk seni patung dan seni pahat Etruska kuno; kelaskan di 733.4.
Jangan digunakan untuk seni patung dan seni pahat Romawi kuno; kelaskan di 733.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '732.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '732.7',
            'Seni Patung dan Seni Pahat Timur Kuno',
            NULL,
            '732.7 Seni Patung dan Seni Pahat Timur Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '732' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni patung dan seni pahat Cina Tiongkok kuno, seni patung dan seni pahat Jepang kuno, seni patung dan seni pahat Korea kuno"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":4,"raw_title":"732.7 Seni Patung dan Seni Pahat Timur Kuno"}]'::jsonb,
            4,
            'Seni patung dan seni pahat Cina Tiongkok kuno, seni patung dan seni pahat Jepang kuno, seni patung dan seni pahat Korea kuno
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '732.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '732.8',
            'Seni Patung dan Seni Pahat Mesir Kuno',
            NULL,
            '732.8 Seni Patung dan Seni Pahat Mesir Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '732' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":4,"raw_title":"732.8 Seni Patung dan Seni Pahat Mesir Kuno"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '732.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '732.9',
            'Seni Patung dan Seni Pahat Kuno di Area Lainnya',
            NULL,
            '732.9 Seni Patung dan Seni Pahat Kuno di Area Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '732' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":4,"raw_title":"732.9 Seni Patung dan Seni Pahat Kuno di Area Lainnya"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '734.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '734.24',
            'Seni Patung dan Seni Pahat Romanesque',
            NULL,
            '734.24 Seni Patung dan Seni Pahat Romanesque',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '734' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":5,"raw_title":"734.24 Seni Patung dan Seni Pahat Romanesque"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '734.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '734.25',
            'Seni Patung dan Seni Pahat Gothic',
            NULL,
            '734.25 Seni Patung dan Seni Pahat Gothic',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '734' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":5,"raw_title":"734.25 Seni Patung dan Seni Pahat Gothic"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '734.222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '734.222',
            'Seni Patung dan Seni Pahat Zaman Awal Kekristenan',
            NULL,
            '734.222 Seni Patung dan Seni Pahat Zaman Awal Kekristenan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '734' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":4,"raw_title":"734.222 Seni Patung dan Seni Pahat Zaman Awal Kekristenan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '734.224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '734.224',
            'Seni Patung dan Seni Pahat Bizantium',
            NULL,
            '734.224 Seni Patung dan Seni Pahat Bizantium',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '734' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":5,"raw_title":"734.224 Seni Patung dan Seni Pahat Bizantium"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '736.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '736.2',
            'Seni Mengukir dan Ukiran dari Batu Mulia',
            NULL,
            '736.2 Seni Mengukir dan Ukiran dari Batu Mulia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '736' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Mengukir dan ukiran dengan batu permata, batu jade, batu safir, dan lain-lain masuk ke kelas ini."},{"type":"note","text":"Begitu juga mengukir dan membuat batu akik."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":5,"raw_title":"736.2 Seni Mengukir dan Ukiran dari Batu Mulia"}]'::jsonb,
            5,
            'Mengukir dan ukiran dengan batu permata, batu jade, batu safir, dan lain-lain masuk ke kelas ini.
Begitu juga mengukir dan membuat batu akik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '736.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '736.4',
            'Seni Mengukir dan Ukiran dari Kayu',
            NULL,
            '736.4 Seni Mengukir dan Ukiran dari Kayu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '736' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":5,"raw_title":"736.4 Seni Mengukir dan Ukiran dari Kayu"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '736.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '736.5',
            'Seni Mengukir dan Ukiran dari Batu',
            NULL,
            '736.5 Seni Mengukir dan Ukiran dari Batu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '736' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":5,"raw_title":"736.5 Seni Mengukir dan Ukiran dari Batu"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '736.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '736.6',
            'Seni Mengukir dan Ukiran dari Gading, Tulang, Tanduk, dan Kerang',
            NULL,
            '736.6 Seni Mengukir dan Ukiran dari Gading, Tulang, Tanduk, dan Kerang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '736' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":6,"raw_title":"736.6 Seni Mengukir dan Ukiran dari Gading, Tulang, Tanduk, dan Kerang"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '736.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '736.7',
            'Kipas Hiasan, Kipas Ornamen',
            NULL,
            '736.7 Kipas Hiasan, Kipas Ornamen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '736' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":6,"raw_title":"736.7 Kipas Hiasan, Kipas Ornamen"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '736.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '736.9',
            'Seni Mengukir dan Ukiran dari Bahan Lain',
            NULL,
            '736.9 Seni Mengukir dan Ukiran dari Bahan Lain',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '736' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Mengukir dan ukiran dari es dan salju, mengukir dan ukiran dari sabun masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":6,"raw_title":"736.9 Seni Mengukir dan Ukiran dari Bahan Lain"}]'::jsonb,
            6,
            'Mengukir dan ukiran dari es dan salju, mengukir dan ukiran dari sabun masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '737.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '737.2',
            'Medali dan Benda yang Berkaitan',
            NULL,
            '737.2 Medali dan Benda yang Berkaitan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '737' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Pin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":6,"raw_title":"737.2 Medali dan Benda yang Berkaitan"}]'::jsonb,
            6,
            'Pin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '737.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '737.3',
            'Pajangan dan Token',
            NULL,
            '737.3 Pajangan dan Token',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '737' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":6,"raw_title":"737.3 Pajangan dan Token"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '737.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '737.4',
            'Koin',
            NULL,
            '737.4 Koin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '737' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Koin emas, koin kuno, mata uang kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":6,"raw_title":"737.4 Koin"}]'::jsonb,
            6,
            'Koin emas, koin kuno, mata uang kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '737.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '737.6',
            'Sigilografi',
            NULL,
            '737.6 Sigilografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '737' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Sigilografi: ilmu tentang stempel, segel, cap, dan materai."},{"type":"note","text":"Seni Keramik"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":7,"raw_title":"737.6 Sigilografi"}]'::jsonb,
            7,
            'Sigilografi: ilmu tentang stempel, segel, cap, dan materai.
Seni Keramik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738.01',
            'Filsafat dan Teori Seni Keramik',
            NULL,
            '738.01 Filsafat dan Teori Seni Keramik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":7,"raw_title":"738.01 Filsafat dan Teori Seni Keramik"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738.1',
            'Teknik Seni Keramik, Prosedur Seni Keramik',
            NULL,
            '738.1 Teknik Seni Keramik, Prosedur Seni Keramik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Peralatan dan perlengkapan seni keramik, bahan-bahan seni keramik, perawatan dan perbaikan seni keramik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":8,"raw_title":"738.1 Teknik Seni Keramik, Prosedur Seni Keramik"}]'::jsonb,
            8,
            'Peralatan dan perlengkapan seni keramik, bahan-bahan seni keramik, perawatan dan perbaikan seni keramik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738.01 -738.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738.01 -738.09',
            'Subdivisi Standar dari Seni Keramik',
            NULL,
            '738.01 -738.09 Subdivisi Standar dari Seni Keramik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":7,"raw_title":"738.01 -738.09 Subdivisi Standar dari Seni Keramik"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738.2',
            'Seni Porselen',
            NULL,
            '738.2 Seni Porselen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Kerajinan porselen, seni pembuatan vas masuk ke kelas ini."},{"type":"note","text":"Begitu juga pengrajin porselen."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":8,"raw_title":"738.2 Seni Porselen"}]'::jsonb,
            8,
            'Kerajinan porselen, seni pembuatan vas masuk ke kelas ini.
Begitu juga pengrajin porselen.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738.03',
            'Kamus Seni Keramik, Ensiklopedia Seni Keramik, Konkordans Seni Keramik',
            NULL,
            '738.03 Kamus Seni Keramik, Ensiklopedia Seni Keramik, Konkordans Seni Keramik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":7,"raw_title":"738.03 Kamus Seni Keramik, Ensiklopedia Seni Keramik, Konkordans Seni Keramik"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738.3',
            'Seni Tembikar dari Batu dan Tanah Liat',
            NULL,
            '738.3 Seni Tembikar dari Batu dan Tanah Liat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni seni pembuatan barang dari batu, seni pembuatan barang dari tanah liat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":8,"raw_title":"738.3 Seni Tembikar dari Batu dan Tanah Liat"}]'::jsonb,
            8,
            'Seni seni pembuatan barang dari batu, seni pembuatan barang dari tanah liat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738.4',
            'Seni Enamel',
            NULL,
            '738.4 Seni Enamel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":8,"raw_title":"738.4 Seni Enamel"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738.05',
            'Terbitan Berseri Seni Keramik, Terbitan Berkala Seni Keramik',
            NULL,
            '738.05 Terbitan Berseri Seni Keramik, Terbitan Berkala Seni Keramik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Majalah seni keramik, jurnal seni keramik, buletin seni keramik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":7,"raw_title":"738.05 Terbitan Berseri Seni Keramik, Terbitan Berkala Seni Keramik"}]'::jsonb,
            7,
            'Majalah seni keramik, jurnal seni keramik, buletin seni keramik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738.5',
            'Seni Mozaik',
            NULL,
            '738.5 Seni Mozaik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"exclusion_note","text":"Jangan digunakan untuk seni kaca; kelaskan di 748."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":8,"raw_title":"738.5 Seni Mozaik"}]'::jsonb,
            8,
            'Jangan digunakan untuk seni kaca; kelaskan di 748.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738.6',
            'Seni Hiasan Batu Bata dan Seni Hiasan Ubin',
            NULL,
            '738.6 Seni Hiasan Batu Bata dan Seni Hiasan Ubin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni Logam"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":8,"raw_title":"738.6 Seni Hiasan Batu Bata dan Seni Hiasan Ubin"}]'::jsonb,
            8,
            'Seni Logam'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738.07',
            'Pendidikan Seni Keramik, Pelatihan Seni Keramik',
            NULL,
            '738.07 Pendidikan Seni Keramik, Pelatihan Seni Keramik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":8,"raw_title":"738.07 Pendidikan Seni Keramik, Pelatihan Seni Keramik"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738.9',
            'Sejarah Seni Keramik, Lokasi Geografis Tertentu Seni Keramik',
            NULL,
            '738.9 Sejarah Seni Keramik, Lokasi Geografis Tertentu Seni Keramik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: seni keramik di Indonesia 738.9598, sejarah seni keramik di Indonesia 738.9598."},{"type":"note","text":"Teknik dan Prosedur Seni Keramik"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":8,"raw_title":"738.9 Sejarah Seni Keramik, Lokasi Geografis Tertentu Seni Keramik"}]'::jsonb,
            8,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: seni keramik di Indonesia 738.9598, sejarah seni keramik di Indonesia 738.9598.
Teknik dan Prosedur Seni Keramik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738.025',
            'Direktori Seni Keramik',
            NULL,
            '738.025 Direktori Seni Keramik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":7,"raw_title":"738.025 Direktori Seni Keramik"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.1',
            'Teknik Seni Logam, Prosedur Seni Logam',
            NULL,
            '739.1 Teknik Seni Logam, Prosedur Seni Logam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Peralatan dan perlengkapan kerajinan logam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":10,"raw_title":"739.1 Teknik Seni Logam, Prosedur Seni Logam"}]'::jsonb,
            10,
            'Peralatan dan perlengkapan kerajinan logam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.01 -739.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.01 -739.09',
            'Subdivisi Standar dari Seni Keramik',
            NULL,
            '739.01 -739.09 Subdivisi Standar dari Seni Keramik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":9,"raw_title":"739.01 -739.09 Subdivisi Standar dari Seni Keramik"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.2',
            'Seni Logam Mulia, Kerajinan Logam Mulia',
            NULL,
            '739.2 Seni Logam Mulia, Kerajinan Logam Mulia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":10,"raw_title":"739.2 Seni Logam Mulia, Kerajinan Logam Mulia"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.03',
            'Kamus Seni Logam, Ensiklopedia Seni Logam, Konkordans Seni Logam',
            NULL,
            '739.03 Kamus Seni Logam, Ensiklopedia Seni Logam, Konkordans Seni Logam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":9,"raw_title":"739.03 Kamus Seni Logam, Ensiklopedia Seni Logam, Konkordans Seni Logam"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.4',
            'Seni Logam Besi',
            NULL,
            '739.4 Seni Logam Besi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Kerajinan besi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":10,"raw_title":"739.4 Seni Logam Besi"}]'::jsonb,
            10,
            'Kerajinan besi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.05',
            'Terbitan Berseri Seni Logam, Terbitan Berkala Seni Logam',
            NULL,
            '739.05 Terbitan Berseri Seni Logam, Terbitan Berkala Seni Logam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Majalah seni logam, jurnal seni logam, buletin seni logam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":9,"raw_title":"739.05 Terbitan Berseri Seni Logam, Terbitan Berkala Seni Logam"}]'::jsonb,
            9,
            'Majalah seni logam, jurnal seni logam, buletin seni logam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.5',
            'Seni Kerajinan Logam dari Bahan Selain Besi',
            NULL,
            '739.5 Seni Kerajinan Logam dari Bahan Selain Besi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":10,"raw_title":"739.5 Seni Kerajinan Logam dari Bahan Selain Besi"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.07',
            'Pendidikan Seni Logam, Pelatihan Seni Logam',
            NULL,
            '739.07 Pendidikan Seni Logam, Pelatihan Seni Logam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":9,"raw_title":"739.07 Pendidikan Seni Logam, Pelatihan Seni Logam"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.7',
            'Seni Kerajinan Senjata dan Kerajinan Baju Besi',
            NULL,
            '739.7 Seni Kerajinan Senjata dan Kerajinan Baju Besi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni kerajinan senjata dan kerajinan baju besi atau seni kerajinan senjata saja masuk ke kelas ini."},{"type":"note","text":"Begitu juga seni kerajinan senjata tradisional."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni kerajinan baju besi; kelaskan di 739.75."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":10,"raw_title":"739.7 Seni Kerajinan Senjata dan Kerajinan Baju Besi"}]'::jsonb,
            10,
            'Seni kerajinan senjata dan kerajinan baju besi atau seni kerajinan senjata saja masuk ke kelas ini.
Begitu juga seni kerajinan senjata tradisional.
Jangan digunakan untuk seni kerajinan baju besi; kelaskan di 739.75.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.09',
            'Sejarah Seni Logam, Lokasi Geografis Tertentu Seni Logam',
            NULL,
            '739.09 Sejarah Seni Logam, Lokasi Geografis Tertentu Seni Logam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: seni logam di Indonesia 739.09598, sejarah seni logam di Indonesia 739.09598."},{"type":"note","text":"Teknik Seni Logam, Prosedur Seni Logam"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":9,"raw_title":"739.09 Sejarah Seni Logam, Lokasi Geografis Tertentu Seni Logam"}]'::jsonb,
            9,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: seni logam di Indonesia 739.09598, sejarah seni logam di Indonesia 739.09598.
Teknik Seni Logam, Prosedur Seni Logam'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.028',
            'Bahan-bahan Seni Logam',
            NULL,
            '739.028 Bahan-bahan Seni Logam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":9,"raw_title":"739.028 Bahan-bahan Seni Logam"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '732.409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '732.409598',
            'Seni Patung dan Seni Pahat Indonesia Kuno',
            NULL,
            '732.409598 Seni Patung dan Seni Pahat Indonesia Kuno',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '732.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni patung dan seni pahat di Indonesia kuno masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 732.409 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: seni patung dan seni pahat Jawa kuno 732.4095982, seni patung dan seni pahat Tana Toraja kuno 732.4095984731."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":3,"raw_title":"732.409598 Seni Patung dan Seni Pahat Indonesia Kuno"}]'::jsonb,
            3,
            'Seni patung dan seni pahat di Indonesia kuno masuk ke kelas ini.
Tambahkan pada nomor dasar 732.409 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: seni patung dan seni pahat Jawa kuno 732.4095982, seni patung dan seni pahat Tana Toraja kuno 732.4095984731.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '736.982'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '736.982',
            'Origami',
            NULL,
            '736.982 Origami',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '736.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni melipat kertas masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk kerajinan tangan dengan kertas; kelaskan di 745.54."},{"type":"note","text":"Numismatik dan Sigilografi"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":6,"raw_title":"736.982 Origami"}]'::jsonb,
            6,
            'Seni melipat kertas masuk ke kelas ini.
Jangan digunakan untuk kerajinan tangan dengan kertas; kelaskan di 745.54.
Numismatik dan Sigilografi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '737.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '737.49',
            'Koin Kuno di Lokasi Tertentu',
            NULL,
            '737.49 Koin Kuno di Lokasi Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '737.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Tambahkan pada nomor dasar 737.49 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: mata uang kuno Mesir 737.4932."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":6,"raw_title":"737.49 Koin Kuno di Lokasi Tertentu"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 737.49 notasi 3 - 9 dari Tabel 2 .
Contoh: mata uang kuno Mesir 737.4932.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '737.49598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '737.49598',
            'Koin Kuno Indonesia',
            NULL,
            '737.49598 Koin Kuno Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '737.49' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Mata uang kuno Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 737.49 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: mata uang kuno Majapahit di Mojokerto 737.495982852."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":7,"raw_title":"737.49598 Koin Kuno Indonesia"}]'::jsonb,
            7,
            'Mata uang kuno Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 737.49 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: mata uang kuno Majapahit di Mojokerto 737.495982852.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '738.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '738.072',
            'Riset Penelitian Seni Keramik',
            NULL,
            '738.072 Riset Penelitian Seni Keramik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '738.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Eksperimen seni keramik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":8,"raw_title":"738.072 Riset Penelitian Seni Keramik"}]'::jsonb,
            8,
            'Eksperimen seni keramik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.22',
            'Kerajinan Emas',
            NULL,
            '739.22 Kerajinan Emas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":10,"raw_title":"739.22 Kerajinan Emas"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.23',
            'Kerajinan Perak',
            NULL,
            '739.23 Kerajinan Perak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":10,"raw_title":"739.23 Kerajinan Perak"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.24',
            'Kerajinan Platinum, Kerajinan Platina',
            NULL,
            '739.24 Kerajinan Platinum, Kerajinan Platina',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":10,"raw_title":"739.24 Kerajinan Platinum, Kerajinan Platina"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.27',
            'Seni Pembuatan Perhiasan',
            NULL,
            '739.27 Seni Pembuatan Perhiasan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Seni kerajinan perhiasan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":10,"raw_title":"739.27 Seni Pembuatan Perhiasan"}]'::jsonb,
            10,
            'Seni kerajinan perhiasan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.072',
            'Riset Penelitian Seni Logam',
            NULL,
            '739.072 Riset Penelitian Seni Logam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Eksperimen seni logam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":9,"raw_title":"739.072 Riset Penelitian Seni Logam"}]'::jsonb,
            9,
            'Eksperimen seni logam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.72',
            'Seni Kerajinan Senjata dengan Mata Pisau',
            NULL,
            '739.72 Seni Kerajinan Senjata dengan Mata Pisau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Kapak, pisau masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":10,"raw_title":"739.72 Seni Kerajinan Senjata dengan Mata Pisau"}]'::jsonb,
            10,
            'Kapak, pisau masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.75',
            'Seni Kerajinan Baju Besi, Seni Pembuatan Baju Besi',
            NULL,
            '739.75 Seni Kerajinan Baju Besi, Seni Pembuatan Baju Besi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Pembuatan baju zirah, pembuatan baju perang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":11,"raw_title":"739.75 Seni Kerajinan Baju Besi, Seni Pembuatan Baju Besi"}]'::jsonb,
            11,
            'Pembuatan baju zirah, pembuatan baju perang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.722'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.722',
            'Seni Pembuatan Pedang',
            NULL,
            '739.722 Seni Pembuatan Pedang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739.72' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"},{"type":"note","text":"Samurai, katana masuk ke kelas ini."},{"type":"note","text":"Begitu juga keris, badik, celurit, rencong, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":10,"raw_title":"739.722 Seni Pembuatan Pedang"}]'::jsonb,
            10,
            'Samurai, katana masuk ke kelas ini.
Begitu juga keris, badik, celurit, rencong, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '739.752'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '739.752',
            'Seni Pembuatan Perisai',
            NULL,
            '739.752 Seni Pembuatan Perisai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '739.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Patung dan Seni yang Berkaitan, Seni Plastik, Seni Rupa"}]'::jsonb,
            '[{"file":"Kelas 730-739.pdf","page":11,"raw_title":"739.752 Seni Pembuatan Perisai"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 730–739 (Seni Patung, Keramik & Seni Logam) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
