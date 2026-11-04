-- ====================================================================
-- Maktabah Elektronik — DDC 720–729 (Arsitektur & Desain Struktur) (Bagian 03 dari 13)
-- Total Entri: 99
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720',
            'Arsitektur',
            NULL,
            '720 Arsitektur',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Karya komprehensif tentang arsitektur masuk ke kelas ini."},{"type":"note","text":"Karya interdisipliner tentang desain dan konstuksi bangunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":1,"raw_title":"720 Arsitektur"}]'::jsonb,
            1,
            'Karya komprehensif tentang arsitektur masuk ke kelas ini.
Karya interdisipliner tentang desain dan konstuksi bangunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '724.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '724.1',
            'Arsitektur Tahun 1400 sampai dengan Tahun 1799, Arsitektur Modern',
            NULL,
            '724.1 Arsitektur Tahun 1400 sampai dengan Tahun 1799, Arsitektur Modern',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur zaman kolonial, arsitektur zaman Renaissance, arsitektur zaman Baroque, arsitektur zaman Rococo, arsitektur zaman"},{"type":"note","text":"Gregoria masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":6,"raw_title":"724.1 Arsitektur Tahun 1400 sampai dengan Tahun 1799, Arsitektur Modern"}]'::jsonb,
            6,
            'Arsitektur zaman kolonial, arsitektur zaman Renaissance, arsitektur zaman Baroque, arsitektur zaman Rococo, arsitektur zaman
Gregoria masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '724.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '724.2',
            'Arsitektur Zaman Kebangkitan Klasik, Arsitektur Neoklasik',
            NULL,
            '724.2 Arsitektur Zaman Kebangkitan Klasik, Arsitektur Neoklasik',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur zaman kebangkitan Romawi dan kebangkitan Yunani klasik masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk arsitektur Romawi kuno; kelaskan di 722.7."},{"type":"exclusion_note","text":"Jangan digunakan untuk arsitektur Yunani kuno; kelaskan di 722.8."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":6,"raw_title":"724.2 Arsitektur Zaman Kebangkitan Klasik, Arsitektur Neoklasik"}]'::jsonb,
            6,
            'Arsitektur zaman kebangkitan Romawi dan kebangkitan Yunani klasik masuk ke kelas ini.
Jangan digunakan untuk arsitektur Romawi kuno; kelaskan di 722.7.
Jangan digunakan untuk arsitektur Yunani kuno; kelaskan di 722.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '724.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '724.3',
            'Arsitektur Zaman Kebangkitan Gothic',
            NULL,
            '724.3 Arsitektur Zaman Kebangkitan Gothic',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"exclusion_note","text":"Jangan digunakan untuk arsitektur Gothic; kelaskan di 723.5."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":6,"raw_title":"724.3 Arsitektur Zaman Kebangkitan Gothic"}]'::jsonb,
            6,
            'Jangan digunakan untuk arsitektur Gothic; kelaskan di 723.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '724.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '724.5',
            'Arsitektur Tahun 1800 sampai dengan Tahun 1899',
            NULL,
            '724.5 Arsitektur Tahun 1800 sampai dengan Tahun 1899',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur eklektisisme, arsitektur Victoria, arsitektur Renaissance baru, arsitektur Romanesque baru masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk arsitektur zaman Renaissance; kelaskan di 724.1."},{"type":"exclusion_note","text":"Jangan digunakan untuk arsitektur zaman Romanesque; kelaskan di 723.4."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":6,"raw_title":"724.5 Arsitektur Tahun 1800 sampai dengan Tahun 1899"}]'::jsonb,
            6,
            'Arsitektur eklektisisme, arsitektur Victoria, arsitektur Renaissance baru, arsitektur Romanesque baru masuk ke kelas ini.
Jangan digunakan untuk arsitektur zaman Renaissance; kelaskan di 724.1.
Jangan digunakan untuk arsitektur zaman Romanesque; kelaskan di 723.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '724.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '724.6',
            'Arsitektur Tahun 1900 sampai dengan Tahun 1999',
            NULL,
            '724.6 Arsitektur Tahun 1900 sampai dengan Tahun 1999',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur art nouveau, arsitektur fungsionalisme, arsitektur ekspressionisme, arsitektur internasional masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":6,"raw_title":"724.6 Arsitektur Tahun 1900 sampai dengan Tahun 1999"}]'::jsonb,
            6,
            'Arsitektur art nouveau, arsitektur fungsionalisme, arsitektur ekspressionisme, arsitektur internasional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '724.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '724.7',
            'Arsitektur Tahun 2000 sampai dengan Tahun 2099',
            'Periode 2000 - 2099',
            '724.7 Periode 2000 - 2099/Arsitektur Tahun 2000 sampai dengan Tahun 2099',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur Struktur Tertentu"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":6,"raw_title":"724.7 Periode 2000 - 2099/Arsitektur Tahun 2000 sampai dengan Tahun 2099"}]'::jsonb,
            6,
            'Arsitektur Struktur Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.1',
            'Filsafat dan Teori Arsitektur',
            NULL,
            '720.1 Filsafat dan Teori Arsitektur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":1,"raw_title":"720.1 Filsafat dan Teori Arsitektur"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.1 - 720.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.1 - 720.9',
            'Subdivisi Standar dari Arsitektur',
            NULL,
            '720.1 - 720.9 Subdivisi Standar dari Arsitektur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":1,"raw_title":"720.1 - 720.9 Subdivisi Standar dari Arsitektur"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.03',
            'Kamus Arsitektur, Ensiklopedia Arsitektur, Konkordans Arsitektur',
            NULL,
            '720.03 Kamus Arsitektur, Ensiklopedia Arsitektur, Konkordans Arsitektur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":2,"raw_title":"720.03 Kamus Arsitektur, Ensiklopedia Arsitektur, Konkordans Arsitektur"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.4',
            'Topik Khusus Arsitektur',
            NULL,
            '720.4 Topik Khusus Arsitektur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":2,"raw_title":"720.4 Topik Khusus Arsitektur"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.5',
            'Terbitan Berseri Arsitektur, Terbitan Berkala Arsitektur',
            NULL,
            '720.5 Terbitan Berseri Arsitektur, Terbitan Berkala Arsitektur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Majalah arsitektur, jurnal arsitektur, buletin arsitektur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":2,"raw_title":"720.5 Terbitan Berseri Arsitektur, Terbitan Berkala Arsitektur"}]'::jsonb,
            2,
            'Majalah arsitektur, jurnal arsitektur, buletin arsitektur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.6',
            'Organisasi dan Manajemen Arsitektur',
            NULL,
            '720.6 Organisasi dan Manajemen Arsitektur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":2,"raw_title":"720.6 Organisasi dan Manajemen Arsitektur"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.7',
            'Pendidikan Arsitektur, Pelatihan Arsitektur',
            NULL,
            '720.7 Pendidikan Arsitektur, Pelatihan Arsitektur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":3,"raw_title":"720.7 Pendidikan Arsitektur, Pelatihan Arsitektur"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.9',
            'Sejarah Arsitektur, Lokasi Geografis Tertentu Arsitektur',
            NULL,
            '720.9 Sejarah Arsitektur, Lokasi Geografis Tertentu Arsitektur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: arsitektur di Indonesia 720.9598, sejarah arsitektur di Indonesia 720.9598."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":3,"raw_title":"720.9 Sejarah Arsitektur, Lokasi Geografis Tertentu Arsitektur"}]'::jsonb,
            3,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: arsitektur di Indonesia 720.9598, sejarah arsitektur di Indonesia 720.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.022',
            'Ilustrasi Arsitektur, Model Arsitektur, Miniatur Arsitektur',
            NULL,
            '720.022 Ilustrasi Arsitektur, Model Arsitektur, Miniatur Arsitektur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Maket arsitektur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":1,"raw_title":"720.022 Ilustrasi Arsitektur, Model Arsitektur, Miniatur Arsitektur"}]'::jsonb,
            1,
            'Maket arsitektur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.025',
            'Direktori Arsitektur',
            NULL,
            '720.025 Direktori Arsitektur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":1,"raw_title":"720.025 Direktori Arsitektur"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.028',
            'Teknik dan Prosedur Arsitektur',
            NULL,
            '720.028 Teknik dan Prosedur Arsitektur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Denah rancangan, rancangan utama masuk ke kelas ini."},{"type":"note","text":"Begitu juga proses komputerisasi arsitektur."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":1,"raw_title":"720.028 Teknik dan Prosedur Arsitektur"}]'::jsonb,
            1,
            'Denah rancangan, rancangan utama masuk ke kelas ini.
Begitu juga proses komputerisasi arsitektur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '721'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '721',
            'Bahan Dasar Arsitektur, Elemen Struktural Arsitektur',
            NULL,
            '721 Bahan Dasar Arsitektur, Elemen Struktural Arsitektur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Konstruksi arsitektur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":3,"raw_title":"721 Bahan Dasar Arsitektur, Elemen Struktural Arsitektur"}]'::jsonb,
            3,
            'Konstruksi arsitektur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '722'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '722',
            'Arsitektur Zaman Kuno, Arsitektur Purba',
            NULL,
            '722 Arsitektur Zaman Kuno, Arsitektur Purba',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":4,"raw_title":"722 Arsitektur Zaman Kuno, Arsitektur Purba"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '723'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '723',
            'Arsitektur Tahun 300 sampai dengan Tahun 1399',
            NULL,
            '723 Arsitektur Tahun 300 sampai dengan Tahun 1399',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur Abad Pertengahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":5,"raw_title":"723 Arsitektur Tahun 300 sampai dengan Tahun 1399"}]'::jsonb,
            5,
            'Arsitektur Abad Pertengahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '725'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '725',
            'Arsitektur Struktur Umum',
            NULL,
            '725 Arsitektur Struktur Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":6,"raw_title":"725 Arsitektur Struktur Umum"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '726'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '726',
            'Arsitektur Bangunan Keagamaan',
            NULL,
            '726 Arsitektur Bangunan Keagamaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":8,"raw_title":"726 Arsitektur Bangunan Keagamaan"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '727'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '727',
            'Arsitektur Gedung Institusi Pendidikan dan Penelitian',
            NULL,
            '727 Arsitektur Gedung Institusi Pendidikan dan Penelitian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur gedung sekolah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":9,"raw_title":"727 Arsitektur Gedung Institusi Pendidikan dan Penelitian"}]'::jsonb,
            9,
            'Arsitektur gedung sekolah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '728'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '728',
            'Arsitektur Domestik',
            NULL,
            '728 Arsitektur Domestik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":10,"raw_title":"728 Arsitektur Domestik"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '729'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '729',
            'Desain dan Pola Bangunan',
            NULL,
            '729 Desain dan Pola Bangunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":11,"raw_title":"729 Desain dan Pola Bangunan"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.48',
            'Arsitektur Bangunan dengan Atrium',
            NULL,
            '720.48 Arsitektur Bangunan dengan Atrium',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur bangunan melingkar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":2,"raw_title":"720.48 Arsitektur Bangunan dengan Atrium"}]'::jsonb,
            2,
            'Arsitektur bangunan melingkar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.72',
            'Riset Penelitian Arsitektur',
            NULL,
            '720.72 Riset Penelitian Arsitektur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Eksperimen arsitektur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":3,"raw_title":"720.72 Riset Penelitian Arsitektur"}]'::jsonb,
            3,
            'Eksperimen arsitektur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.92',
            'Arsitek, Ahli Arsitektur',
            NULL,
            '720.92 Arsitek, Ahli Arsitektur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Nomor opsional: 927.2 biografi arsitek, biografi ahli arsitektur."},{"type":"note","text":"Aspek Khusus tentang Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":3,"raw_title":"720.92 Arsitek, Ahli Arsitektur"}]'::jsonb,
            3,
            'Nomor opsional: 927.2 biografi arsitek, biografi ahli arsitektur.
Aspek Khusus tentang Arsitektur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.0284'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.0284',
            'Gambar Arsitektur',
            NULL,
            '720.0284 Gambar Arsitektur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720.028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Menggambar arsitektur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":1,"raw_title":"720.0284 Gambar Arsitektur"}]'::jsonb,
            1,
            'Menggambar arsitektur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.0288'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.0288',
            'Perawatan dan Perbaikan Arsitektur',
            NULL,
            '720.0288 Perawatan dan Perbaikan Arsitektur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720.028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Perawatan dan perbaikan rutin masuk ke kelas ini."},{"type":"note","text":"Begitu juga konservasi, preservasi, dan restorasi arsitektur."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":2,"raw_title":"720.0288 Perawatan dan Perbaikan Arsitektur"}]'::jsonb,
            2,
            'Perawatan dan perbaikan rutin masuk ke kelas ini.
Begitu juga konservasi, preservasi, dan restorasi arsitektur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.442',
            'Arsitektur Bangunan Portabel',
            NULL,
            '720.442 Arsitektur Bangunan Portabel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur bangunan yang dapat berpindah dan dipindahkan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":2,"raw_title":"720.442 Arsitektur Bangunan Portabel"}]'::jsonb,
            2,
            'Arsitektur bangunan yang dapat berpindah dan dipindahkan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.444'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.444',
            'Arsitektur Bangunan Temporer',
            NULL,
            '720.444 Arsitektur Bangunan Temporer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur bangunan sementara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":2,"raw_title":"720.444 Arsitektur Bangunan Temporer"}]'::jsonb,
            2,
            'Arsitektur bangunan sementara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.473'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.473',
            'Arsitektur Bawah Tanah',
            NULL,
            '720.473 Arsitektur Bawah Tanah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur ruang bawah tanah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":2,"raw_title":"720.473 Arsitektur Bawah Tanah"}]'::jsonb,
            2,
            'Arsitektur ruang bawah tanah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '721.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '721.1',
            'Arsitektur Pondasi',
            NULL,
            '721.1 Arsitektur Pondasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '721' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":3,"raw_title":"721.1 Arsitektur Pondasi"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '721.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '721.2',
            'Arsitektur Dinding',
            NULL,
            '721.2 Arsitektur Dinding',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '721' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":3,"raw_title":"721.2 Arsitektur Dinding"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '721.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '721.3',
            'Arsitektur Konstruksi Tiang dan Pilar',
            NULL,
            '721.3 Arsitektur Konstruksi Tiang dan Pilar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '721' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":3,"raw_title":"721.3 Arsitektur Konstruksi Tiang dan Pilar"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '721.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '721.4',
            'Arsitektur Konstruksi Kubah dan Relung',
            NULL,
            '721.4 Arsitektur Konstruksi Kubah dan Relung',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '721' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":3,"raw_title":"721.4 Arsitektur Konstruksi Kubah dan Relung"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '721.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '721.5',
            'Arsitektur Struktur Atap',
            NULL,
            '721.5 Arsitektur Struktur Atap',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '721' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":3,"raw_title":"721.5 Arsitektur Struktur Atap"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '721.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '721.6',
            'Arsitektur Lantai',
            NULL,
            '721.6 Arsitektur Lantai',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '721' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":3,"raw_title":"721.6 Arsitektur Lantai"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '721.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '721.7',
            'Arsitektur Langit-langit dan Loteng',
            NULL,
            '721.7 Arsitektur Langit-langit dan Loteng',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '721' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":4,"raw_title":"721.7 Arsitektur Langit-langit dan Loteng"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '721.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '721.8',
            'Arsitektur Elemen Lainnya',
            NULL,
            '721.8 Arsitektur Elemen Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '721' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur pintu, tangga, jendela, balkon, beranda, pagar masuk ke kelas ini."},{"type":"note","text":"Begitu juga arsitektur dek, arsitektur tungku perapian, arsitektur elevator dan lift."},{"type":"note","text":"Aliran dan Gaya Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":4,"raw_title":"721.8 Arsitektur Elemen Lainnya"}]'::jsonb,
            4,
            'Arsitektur pintu, tangga, jendela, balkon, beranda, pagar masuk ke kelas ini.
Begitu juga arsitektur dek, arsitektur tungku perapian, arsitektur elevator dan lift.
Aliran dan Gaya Arsitektur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '722.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '722.1',
            'Arsitektur Timur Kuno',
            NULL,
            '722.1 Arsitektur Timur Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '722' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur Cina Tiongkok kuno, arsitektur Jepang kuno, arsitektur Korea kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":4,"raw_title":"722.1 Arsitektur Timur Kuno"}]'::jsonb,
            4,
            'Arsitektur Cina Tiongkok kuno, arsitektur Jepang kuno, arsitektur Korea kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '722.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '722.2',
            'Arsitektur Mesir Kuno',
            NULL,
            '722.2 Arsitektur Mesir Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '722' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":4,"raw_title":"722.2 Arsitektur Mesir Kuno"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '722.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '722.3',
            'Arsitektur Semit Kuno',
            NULL,
            '722.3 Arsitektur Semit Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '722' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur Phoenician kuno, arsitektur Kartago, arsitektur Utica dan Syprus kuno, arsitektur Yahudi, arsitektur Palestina kuno masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":4,"raw_title":"722.3 Arsitektur Semit Kuno"}]'::jsonb,
            4,
            'Arsitektur Phoenician kuno, arsitektur Kartago, arsitektur Utica dan Syprus kuno, arsitektur Yahudi, arsitektur Palestina kuno masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '722.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '722.4',
            'Arsitektur Asia Selatan dan Asia Tenggara Kuno',
            NULL,
            '722.4 Arsitektur Asia Selatan dan Asia Tenggara Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '722' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur India kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":4,"raw_title":"722.4 Arsitektur Asia Selatan dan Asia Tenggara Kuno"}]'::jsonb,
            4,
            'Arsitektur India kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '722.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '722.5',
            'Arsitektur Timur Tengah Kuno',
            NULL,
            '722.5 Arsitektur Timur Tengah Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '722' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur Mesopotamia kuno, arsitektur Persia dan Assyria kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":5,"raw_title":"722.5 Arsitektur Timur Tengah Kuno"}]'::jsonb,
            5,
            'Arsitektur Mesopotamia kuno, arsitektur Persia dan Assyria kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '722.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '722.6',
            'Arsitektur Barat Kuno',
            NULL,
            '722.6 Arsitektur Barat Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '722' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur Aegea, arsitektur Minoa dan Mycenae kuno, arsitektur Etruska kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":5,"raw_title":"722.6 Arsitektur Barat Kuno"}]'::jsonb,
            5,
            'Arsitektur Aegea, arsitektur Minoa dan Mycenae kuno, arsitektur Etruska kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '722.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '722.7',
            'Arsitektur Roma Kuno',
            NULL,
            '722.7 Arsitektur Roma Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '722' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur imperium Romawi kuno, arsitektur semenanjung Italia kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":5,"raw_title":"722.7 Arsitektur Roma Kuno"}]'::jsonb,
            5,
            'Arsitektur imperium Romawi kuno, arsitektur semenanjung Italia kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '722.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '722.8',
            'Arsitektur Yunani Kuno dan Arsitektur Helenik Kuno',
            NULL,
            '722.8 Arsitektur Yunani Kuno dan Arsitektur Helenik Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '722' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":5,"raw_title":"722.8 Arsitektur Yunani Kuno dan Arsitektur Helenik Kuno"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '722.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '722.9',
            'Arsitektur Barat Kuno Lainnya',
            NULL,
            '722.9 Arsitektur Barat Kuno Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '722' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur Anglo-Saxon kuno, arsitektur Skandinavia, arsitektur Rusia kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":5,"raw_title":"722.9 Arsitektur Barat Kuno Lainnya"}]'::jsonb,
            5,
            'Arsitektur Anglo-Saxon kuno, arsitektur Skandinavia, arsitektur Rusia kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '723.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '723.1',
            'Arsitektur Zaman Awal Kekristenan',
            NULL,
            '723.1 Arsitektur Zaman Awal Kekristenan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '723' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":5,"raw_title":"723.1 Arsitektur Zaman Awal Kekristenan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '723.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '723.2',
            'Arsitektur Zaman Bizantium',
            NULL,
            '723.2 Arsitektur Zaman Bizantium',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '723' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":5,"raw_title":"723.2 Arsitektur Zaman Bizantium"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '723.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '723.3',
            'Arsitektur Zaman Islam, Arsitektur Islam',
            NULL,
            '723.3 Arsitektur Zaman Islam, Arsitektur Islam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '723' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur zaman Kekhalifahan Islam, arsitektur bangsa Moor masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":5,"raw_title":"723.3 Arsitektur Zaman Islam, Arsitektur Islam"}]'::jsonb,
            5,
            'Arsitektur zaman Kekhalifahan Islam, arsitektur bangsa Moor masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '723.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '723.4',
            'Arsitektur Romanesque dan Arsitektur Norman',
            NULL,
            '723.4 Arsitektur Romanesque dan Arsitektur Norman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '723' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":5,"raw_title":"723.4 Arsitektur Romanesque dan Arsitektur Norman"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '723.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '723.5',
            'Arsitektur Gothic',
            NULL,
            '723.5 Arsitektur Gothic',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '723' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":5,"raw_title":"723.5 Arsitektur Gothic"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '725.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '725.1',
            'Arsitektur Gedung Pemerintahan',
            NULL,
            '725.1 Arsitektur Gedung Pemerintahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '725' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur gedung dewan, arsitektur gedung kepresidenan, arsitektur gedung pengadilan, arsitektur gedung kedutaan, arsitektur gedung"},{"type":"note","text":"kantor pos, arsitektur gedung kemiliteran dan kepolisian, arsitektur gedung pemadam kebakaran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":6,"raw_title":"725.1 Arsitektur Gedung Pemerintahan"}]'::jsonb,
            6,
            'Arsitektur gedung dewan, arsitektur gedung kepresidenan, arsitektur gedung pengadilan, arsitektur gedung kedutaan, arsitektur gedung
kantor pos, arsitektur gedung kemiliteran dan kepolisian, arsitektur gedung pemadam kebakaran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '725.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '725.2',
            'Arsitektur Gedung Perdagangan dan Komunikasi',
            NULL,
            '725.2 Arsitektur Gedung Perdagangan dan Komunikasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '725' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur gedung pertokoan dan mal, arsitektur gedung perkantoran dan telekomunikasi, arsitektur gedung perbankan dan lembaga"},{"type":"note","text":"keuangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":7,"raw_title":"725.2 Arsitektur Gedung Perdagangan dan Komunikasi"}]'::jsonb,
            7,
            'Arsitektur gedung pertokoan dan mal, arsitektur gedung perkantoran dan telekomunikasi, arsitektur gedung perbankan dan lembaga
keuangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '725.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '725.3',
            'Arsitektur Gedung Sarana Transportasi',
            NULL,
            '725.3 Arsitektur Gedung Sarana Transportasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '725' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur gedung sarana pengangkutan (dok, terminal, hangar, dan lain-lain) masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":7,"raw_title":"725.3 Arsitektur Gedung Sarana Transportasi"}]'::jsonb,
            7,
            'Arsitektur gedung sarana pengangkutan (dok, terminal, hangar, dan lain-lain) masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '725.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '725.4',
            'Arsitektur Gedung Industri',
            NULL,
            '725.4 Arsitektur Gedung Industri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '725' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur pabrik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":7,"raw_title":"725.4 Arsitektur Gedung Industri"}]'::jsonb,
            7,
            'Arsitektur pabrik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '725.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '725.5',
            'Arsitektur Rumah Sakit dan Gedung Kesehatan',
            NULL,
            '725.5 Arsitektur Rumah Sakit dan Gedung Kesehatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '725' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur rumah sakit dan arsitektur klinik layanan kesehatan lainnya masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":7,"raw_title":"725.5 Arsitektur Rumah Sakit dan Gedung Kesehatan"}]'::jsonb,
            7,
            'Arsitektur rumah sakit dan arsitektur klinik layanan kesehatan lainnya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '725.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '725.6',
            'Arsitektur Rumah Tahanan, Arsitektur Gedung Penjara',
            NULL,
            '725.6 Arsitektur Rumah Tahanan, Arsitektur Gedung Penjara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '725' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":7,"raw_title":"725.6 Arsitektur Rumah Tahanan, Arsitektur Gedung Penjara"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '725.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '725.7',
            'Arsitektur Fasilitas Refreshing',
            NULL,
            '725.7 Arsitektur Fasilitas Refreshing',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '725' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur restoran, arsitektur kolam renang, arsitektur bar dan pub, arsitektur kasino masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":7,"raw_title":"725.7 Arsitektur Fasilitas Refreshing"}]'::jsonb,
            7,
            'Arsitektur restoran, arsitektur kolam renang, arsitektur bar dan pub, arsitektur kasino masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '725.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '725.8',
            'Arsitektur Gedung Rekreasi',
            NULL,
            '725.8 Arsitektur Gedung Rekreasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '725' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur sport center, arsitektur gedung konser, gedung bioskop, arsitektur gedung opera, arsitektur auditorium, arsitektur gymnasium,"},{"type":"note","text":"arsitektur gedung olahraga, arsitektur stadion masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":7,"raw_title":"725.8 Arsitektur Gedung Rekreasi"}]'::jsonb,
            7,
            'Arsitektur sport center, arsitektur gedung konser, gedung bioskop, arsitektur gedung opera, arsitektur auditorium, arsitektur gymnasium,
arsitektur gedung olahraga, arsitektur stadion masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '725.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '725.9',
            'Arsitektur Struktur Umum Lainnya',
            NULL,
            '725.9 Arsitektur Struktur Umum Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '725' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur gedung pertemuan, arsitektur gedung pameran, arsitektur bangunan monumen, arsitektur gapura dan dinding kota, arsitektur"},{"type":"note","text":"menara lonceng, arsitektur menara jam, arsitektur jembatan masuk ke kelas ini."},{"type":"note","text":"Arsitektur Bangunan Keagamaan"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":8,"raw_title":"725.9 Arsitektur Struktur Umum Lainnya"}]'::jsonb,
            8,
            'Arsitektur gedung pertemuan, arsitektur gedung pameran, arsitektur bangunan monumen, arsitektur gapura dan dinding kota, arsitektur
menara lonceng, arsitektur menara jam, arsitektur jembatan masuk ke kelas ini.
Arsitektur Bangunan Keagamaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '726.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '726.1',
            'Arsitektur Kuil dan Candi',
            NULL,
            '726.1 Arsitektur Kuil dan Candi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '726' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur kelenteng, arsitektur pagoda masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":8,"raw_title":"726.1 Arsitektur Kuil dan Candi"}]'::jsonb,
            8,
            'Arsitektur kelenteng, arsitektur pagoda masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '726.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '726.2',
            'Arsitektur Masjid dan Menara Masjid',
            NULL,
            '726.2 Arsitektur Masjid dan Menara Masjid',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '726' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":8,"raw_title":"726.2 Arsitektur Masjid dan Menara Masjid"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '726.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '726.3',
            'Arsitektur Sinagog dan Kuil Yahudi',
            NULL,
            '726.3 Arsitektur Sinagog dan Kuil Yahudi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '726' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":8,"raw_title":"726.3 Arsitektur Sinagog dan Kuil Yahudi"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '726.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '726.5',
            'Arsitektur Gereja',
            NULL,
            '726.5 Arsitektur Gereja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '726' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":8,"raw_title":"726.5 Arsitektur Gereja"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '726.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '726.6',
            'Arsitektur Katedral',
            NULL,
            '726.6 Arsitektur Katedral',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '726' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":8,"raw_title":"726.6 Arsitektur Katedral"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '726.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '726.7',
            'Arsitektur Biara',
            NULL,
            '726.7 Arsitektur Biara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '726' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":9,"raw_title":"726.7 Arsitektur Biara"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '726.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '726.8',
            'Arsitektur Rumah Persemayaman dan Pemakaman',
            NULL,
            '726.8 Arsitektur Rumah Persemayaman dan Pemakaman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '726' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur kamar mayat, arsitektur makam, arsitektur kuburan masuk ke kelas ini."},{"type":"note","text":"Arsitektur Gedung Institusi Pendidikan dan Penelitian"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":9,"raw_title":"726.8 Arsitektur Rumah Persemayaman dan Pemakaman"}]'::jsonb,
            9,
            'Arsitektur kamar mayat, arsitektur makam, arsitektur kuburan masuk ke kelas ini.
Arsitektur Gedung Institusi Pendidikan dan Penelitian'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '727.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '727.1',
            'Arsitektur Gedung Pendidikan Dasar',
            NULL,
            '727.1 Arsitektur Gedung Pendidikan Dasar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '727' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":9,"raw_title":"727.1 Arsitektur Gedung Pendidikan Dasar"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '727.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '727.2',
            'Arsitektur Gedung Pendidikan Lanjutan',
            NULL,
            '727.2 Arsitektur Gedung Pendidikan Lanjutan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '727' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":9,"raw_title":"727.2 Arsitektur Gedung Pendidikan Lanjutan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '727.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '727.3',
            'Arsitektur Gedung Kampus dan Universitas',
            NULL,
            '727.3 Arsitektur Gedung Kampus dan Universitas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '727' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":9,"raw_title":"727.3 Arsitektur Gedung Kampus dan Universitas"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '727.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '727.4',
            'Arsitektur Gedung Pendidikan Kejuruan dan Teknik',
            NULL,
            '727.4 Arsitektur Gedung Pendidikan Kejuruan dan Teknik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '727' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":9,"raw_title":"727.4 Arsitektur Gedung Pendidikan Kejuruan dan Teknik"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '727.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '727.5',
            'Arsitektur Gedung Penelitian',
            NULL,
            '727.5 Arsitektur Gedung Penelitian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '727' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur laboratorium, arsitektur observatorium masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":9,"raw_title":"727.5 Arsitektur Gedung Penelitian"}]'::jsonb,
            9,
            'Arsitektur laboratorium, arsitektur observatorium masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '727.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '727.6',
            'Arsitektur Gedung Museum',
            NULL,
            '727.6 Arsitektur Gedung Museum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '727' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":9,"raw_title":"727.6 Arsitektur Gedung Museum"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '727.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '727.7',
            'Arsitektur Galeri dan Gedung Kesenian',
            NULL,
            '727.7 Arsitektur Galeri dan Gedung Kesenian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '727' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":9,"raw_title":"727.7 Arsitektur Galeri dan Gedung Kesenian"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '727.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '727.8',
            'Arsitektur Gedung Perpustakaan',
            NULL,
            '727.8 Arsitektur Gedung Perpustakaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '727' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":9,"raw_title":"727.8 Arsitektur Gedung Perpustakaan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '727.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '727.9',
            'Arsitektur Gedung Institusi Pendidikan dan Penelitian Lainnya',
            NULL,
            '727.9 Arsitektur Gedung Institusi Pendidikan dan Penelitian Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '727' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":10,"raw_title":"727.9 Arsitektur Gedung Institusi Pendidikan dan Penelitian Lainnya"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '728.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '728.1',
            'Arsitektur Rumah Murah',
            NULL,
            '728.1 Arsitektur Rumah Murah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '728' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":10,"raw_title":"728.1 Arsitektur Rumah Murah"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '728.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '728.3',
            'Arsitektur Rumah Konvensional',
            NULL,
            '728.3 Arsitektur Rumah Konvensional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '728' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur rumah tinggal, arsitektur rumah hunian, arsitektur perumahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":10,"raw_title":"728.3 Arsitektur Rumah Konvensional"}]'::jsonb,
            10,
            'Arsitektur rumah tinggal, arsitektur rumah hunian, arsitektur perumahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '728.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '728.4',
            'Arsitektur Rumah Klub',
            NULL,
            '728.4 Arsitektur Rumah Klub',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '728' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":10,"raw_title":"728.4 Arsitektur Rumah Klub"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '728.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '728.5',
            'Arsitektur Hotel dan Motel',
            NULL,
            '728.5 Arsitektur Hotel dan Motel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '728' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"exclusion_note","text":"Jangan digunakan untuk arsitektur pencakar langit; kelaskan di 720.4."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":10,"raw_title":"728.5 Arsitektur Hotel dan Motel"}]'::jsonb,
            10,
            'Jangan digunakan untuk arsitektur pencakar langit; kelaskan di 720.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '728.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '728.6',
            'Arsitektur Bangunan Pertanian',
            NULL,
            '728.6 Arsitektur Bangunan Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '728' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":10,"raw_title":"728.6 Arsitektur Bangunan Pertanian"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '728.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '728.8',
            'Arsitektur Bangunan Pribadi',
            NULL,
            '728.8 Arsitektur Bangunan Pribadi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '728' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur kastil, arsitektur vila, arsitektur mansion, arsitektur istana masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":10,"raw_title":"728.8 Arsitektur Bangunan Pribadi"}]'::jsonb,
            10,
            'Arsitektur kastil, arsitektur vila, arsitektur mansion, arsitektur istana masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '728.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '728.9',
            'Arsitektur Struktur Domestik Lainnya',
            NULL,
            '728.9 Arsitektur Struktur Domestik Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '728' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur greenhouse, arsitektur konservatorium, arsitektur birdhouse/arsitektur rumah burung, arsitektur sauna, arsitektur kolam"},{"type":"note","text":"renang, arsitektur garasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":10,"raw_title":"728.9 Arsitektur Struktur Domestik Lainnya"}]'::jsonb,
            10,
            'Arsitektur greenhouse, arsitektur konservatorium, arsitektur birdhouse/arsitektur rumah burung, arsitektur sauna, arsitektur kolam
renang, arsitektur garasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '729.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '729.1',
            'Desain Vertikal',
            NULL,
            '729.1 Desain Vertikal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '729' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":11,"raw_title":"729.1 Desain Vertikal"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '729.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '729.2',
            'Desain Horizontal',
            NULL,
            '729.2 Desain Horizontal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '729' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":11,"raw_title":"729.2 Desain Horizontal"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '720.483'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '720.483',
            'Arsitektur Bangunan Tinggi',
            NULL,
            '720.483 Arsitektur Bangunan Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '720.48' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur pencakar langit masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":2,"raw_title":"720.483 Arsitektur Bangunan Tinggi"}]'::jsonb,
            2,
            'Arsitektur pencakar langit masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '722.409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '722.409598',
            'Arsitektur Indonesia Kuno',
            NULL,
            '722.409598 Arsitektur Indonesia Kuno',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '722.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur rumah adat di Indonesia, arsitektur rumah tradisional di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 722.409 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: arsitektur rumah gadang rumah adat Padang 722.4095981342, arsitektur rumah joglo rumah tradisional Jawa 722.4095982."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":4,"raw_title":"722.409598 Arsitektur Indonesia Kuno"}]'::jsonb,
            4,
            'Arsitektur rumah adat di Indonesia, arsitektur rumah tradisional di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 722.409 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: arsitektur rumah gadang rumah adat Padang 722.4095981342, arsitektur rumah joglo rumah tradisional Jawa 722.4095982.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '725.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '725.33',
            'Arsitektur Gedung Sarana Penyimpanan',
            NULL,
            '725.33 Arsitektur Gedung Sarana Penyimpanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '725.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur gudang masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang gudang penyimpanan."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":7,"raw_title":"725.33 Arsitektur Gedung Sarana Penyimpanan"}]'::jsonb,
            7,
            'Arsitektur gudang masuk ke kelas ini.
Begitu juga karya komprehensif tentang gudang penyimpanan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '726.109598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '726.109598',
            'Arsitektur Kuil dan Candi di Indonesia',
            NULL,
            '726.109598 Arsitektur Kuil dan Candi di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '726.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur candi Borobudur, candi Prambanan, dan lain-lain masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":8,"raw_title":"726.109598 Arsitektur Kuil dan Candi di Indonesia"}]'::jsonb,
            8,
            'Arsitektur candi Borobudur, candi Prambanan, dan lain-lain masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '726.209598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '726.209598',
            'Arsitektur Masjid dan Menara Masjid di Indonesia',
            NULL,
            '726.209598 Arsitektur Masjid dan Menara Masjid di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '726.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":8,"raw_title":"726.209598 Arsitektur Masjid dan Menara Masjid di Indonesia"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '726.509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '726.509598',
            'Arsitektur Gereja di Indonesia',
            NULL,
            '726.509598 Arsitektur Gereja di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '726.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":8,"raw_title":"726.509598 Arsitektur Gereja di Indonesia"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '726.609598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '726.609598',
            'Arsitektur Katedral di Indonesia',
            NULL,
            '726.609598 Arsitektur Katedral di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '726.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":8,"raw_title":"726.609598 Arsitektur Katedral di Indonesia"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '728.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '728.37',
            'Arsitektur Cottage',
            NULL,
            '728.37 Arsitektur Cottage',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '728.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"},{"type":"note","text":"Arsitektur flat, arsitektur condominium, arsitektur bungalow masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":10,"raw_title":"728.37 Arsitektur Cottage"}]'::jsonb,
            10,
            'Arsitektur flat, arsitektur condominium, arsitektur bungalow masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '728.314'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '728.314',
            'Arsitektur Apartemen',
            NULL,
            '728.314 Arsitektur Apartemen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '728.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur"}]'::jsonb,
            '[{"file":"Kelas 720-729.pdf","page":10,"raw_title":"728.314 Arsitektur Apartemen"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 720–729 (Arsitektur & Desain Struktur) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
