-- ====================================================================
-- Maktabah Elektronik — DDC 360–363 (Masalah Sosial, Layanan Sosial, Keselamatan Umum) (Bagian 11 dari 16)
-- Total Entri: 125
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '360'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '360',
            'Permasalahan Sosial dan Layanan Sosial; Asosiasi',
            NULL,
            '360 Permasalahan Sosial dan Layanan Sosial; Asosiasi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":1,"raw_title":"360 Permasalahan Sosial dan Layanan Sosial; Asosiasi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361',
            'Permasalahan Sosial dan Layanan Sosial pada Umumnya',
            NULL,
            '361 Permasalahan Sosial dan Layanan Sosial pada Umumnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '360' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang perencanaan dan pengembangan sosioekonomi masuk ke kelas ini."},{"type":"note","text":"Begitu juga kesejahteraan sosial, layanan sosial, bantuan sosial, konseling sosial, bimbingan sosial."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":1,"raw_title":"361 Permasalahan Sosial dan Layanan Sosial pada Umumnya"}]'::jsonb,
            1,
            'Karya interdisipliner tentang perencanaan dan pengembangan sosioekonomi masuk ke kelas ini.
Begitu juga kesejahteraan sosial, layanan sosial, bantuan sosial, konseling sosial, bimbingan sosial.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362',
            'Permasalahan Sosial dan Layanan Sosial Khusus',
            NULL,
            '362 Permasalahan Sosial dan Layanan Sosial Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '360' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pengendalian sosial masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":3,"raw_title":"362 Permasalahan Sosial dan Layanan Sosial Khusus"}]'::jsonb,
            3,
            'Pengendalian sosial masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363',
            'Permasalahan Sosial dan Layanan Sosial Lainnya',
            NULL,
            '363 Permasalahan Sosial dan Layanan Sosial Lainnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '360' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pekerjaan umum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":9,"raw_title":"363 Permasalahan Sosial dan Layanan Sosial Lainnya"}]'::jsonb,
            9,
            'Pekerjaan umum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.001',
            'Filsafat dan Teori Permasalahan Sosial',
            NULL,
            '361.001 Filsafat dan Teori Permasalahan Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":1,"raw_title":"361.001 Filsafat dan Teori Permasalahan Sosial"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.1',
            'Permasalahan Sosial, Masalah Sosial, Patologi Sosial',
            NULL,
            '361.1 Permasalahan Sosial, Masalah Sosial, Patologi Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Permasalahan sosial pada umumnya, penyimpangan sosial pada umumnya masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":2,"raw_title":"361.1 Permasalahan Sosial, Masalah Sosial, Patologi Sosial"}]'::jsonb,
            2,
            'Permasalahan sosial pada umumnya, penyimpangan sosial pada umumnya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.001 - 361.008'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.001 - 361.008',
            'Subdivisi Standar dari Permasalahan Sosial dan Layanan Sosial',
            NULL,
            '361.001 - 361.008 Subdivisi Standar dari Permasalahan Sosial dan Layanan Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":1,"raw_title":"361.001 - 361.008 Subdivisi Standar dari Permasalahan Sosial dan Layanan Sosial"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.2',
            'Aksi Sosial',
            NULL,
            '361.2 Aksi Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":2,"raw_title":"361.2 Aksi Sosial"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.003',
            'Kamus Permasalahan Sosial, Ensiklopedia Permasalahan Sosial, Konkordans Permasalahan Sosial',
            NULL,
            '361.003 Kamus Permasalahan Sosial, Ensiklopedia Permasalahan Sosial, Konkordans Permasalahan Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kamus layanan sosial, ensiklopedia layanan sosial, konkordans layanan sosial masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":1,"raw_title":"361.003 Kamus Permasalahan Sosial, Ensiklopedia Permasalahan Sosial, Konkordans Permasalahan Sosial"}]'::jsonb,
            1,
            'Kamus layanan sosial, ensiklopedia layanan sosial, konkordans layanan sosial masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.3',
            'Kerja Sosial',
            NULL,
            '361.3 Kerja Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":2,"raw_title":"361.3 Kerja Sosial"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.4',
            'Kelompok Kerja',
            NULL,
            '361.4 Kelompok Kerja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":2,"raw_title":"361.4 Kelompok Kerja"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.005',
            'Terbitan Berseri Permasalahan Sosial, Terbitan Berkala Permasalahan Sosial',
            NULL,
            '361.005 Terbitan Berseri Permasalahan Sosial, Terbitan Berkala Permasalahan Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Majalah permasalahan sosial, jurnal permasalahan sosial, buletin permasalahan sosial masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah layanan sosial, jurnal layanan sosial, buletin layanan sosial."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":1,"raw_title":"361.005 Terbitan Berseri Permasalahan Sosial, Terbitan Berkala Permasalahan Sosial"}]'::jsonb,
            1,
            'Majalah permasalahan sosial, jurnal permasalahan sosial, buletin permasalahan sosial masuk ke kelas ini.
Begitu juga majalah layanan sosial, jurnal layanan sosial, buletin layanan sosial.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.6',
            'Aksi Sosial Pemerintah',
            NULL,
            '361.6 Aksi Sosial Pemerintah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Politik sosial, kebijakan sosial pemerintah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":2,"raw_title":"361.6 Aksi Sosial Pemerintah"}]'::jsonb,
            2,
            'Politik sosial, kebijakan sosial pemerintah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.007',
            'Pendidikan Permasalahan Sosial dan Layanan Sosial, Pelatihanan Permasalahan Sosial dan Layanan Sosial',
            NULL,
            '361.007 Pendidikan Permasalahan Sosial dan Layanan Sosial, Pelatihanan Permasalahan Sosial dan Layanan Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":2,"raw_title":"361.007 Pendidikan Permasalahan Sosial dan Layanan Sosial, Pelatihanan Permasalahan Sosial dan Layanan Sosial"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.7',
            'Aksi Sosial Lembaga Swasta',
            NULL,
            '361.7 Aksi Sosial Lembaga Swasta',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Tanggung jawab sosial perusahaan/corporate social responsibility/CSR masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":2,"raw_title":"361.7 Aksi Sosial Lembaga Swasta"}]'::jsonb,
            2,
            'Tanggung jawab sosial perusahaan/corporate social responsibility/CSR masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.8',
            'Aksi Sosial Masyarakat',
            NULL,
            '361.8 Aksi Sosial Masyarakat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Penggalangan dana masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":3,"raw_title":"361.8 Aksi Sosial Masyarakat"}]'::jsonb,
            3,
            'Penggalangan dana masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.9',
            'Permasalahan Sosial di Lokasi Tertentu, Aksi Sosial di Lokasi Tertentu',
            NULL,
            '361.9 Permasalahan Sosial di Lokasi Tertentu, Aksi Sosial di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Tambahkan nomor dasar 361.9 notasi 01 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: aksi sosial di Arizona 361.9791."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":3,"raw_title":"361.9 Permasalahan Sosial di Lokasi Tertentu, Aksi Sosial di Lokasi Tertentu"}]'::jsonb,
            3,
            'Tambahkan nomor dasar 361.9 notasi 01 - 9 dari Tabel 2 .
Contoh: aksi sosial di Arizona 361.9791.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.0021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.0021',
            'Statistik Permasalahan Sosial, Statistik Layanan Sosial',
            NULL,
            '361.0021 Statistik Permasalahan Sosial, Statistik Layanan Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":1,"raw_title":"361.0021 Statistik Permasalahan Sosial, Statistik Layanan Sosial"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.0025',
            'Direktori Permasalahan Sosial, Direktori Layanan Sosial',
            NULL,
            '361.0025 Direktori Permasalahan Sosial, Direktori Layanan Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":1,"raw_title":"361.0025 Direktori Permasalahan Sosial, Direktori Layanan Sosial"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.1',
            'Layanan yang Berhubungan dengan Sakit Fisik, Layanan Medis',
            NULL,
            '362.1 Layanan yang Berhubungan dengan Sakit Fisik, Layanan Medis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang layanan penanganan penyakit dan kecacatan, karya interdisipliner tentang orang sakit dan disabilitas"},{"type":"note","text":"masuk ke kelas ini."},{"type":"note","text":"Begitu juga layanan kesehatan, layanan kepada pasien."},{"type":"exclusion_note","text":"Jangan digunakan untuk permasalahan dan layanan untuk disabilitas, difabel, penyandang cacat; kelaskan di 362.4."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":3,"raw_title":"362.1 Layanan yang Berhubungan dengan Sakit Fisik, Layanan Medis"}]'::jsonb,
            3,
            'Karya interdisipliner tentang layanan penanganan penyakit dan kecacatan, karya interdisipliner tentang orang sakit dan disabilitas
masuk ke kelas ini.
Begitu juga layanan kesehatan, layanan kepada pasien.
Jangan digunakan untuk permasalahan dan layanan untuk disabilitas, difabel, penyandang cacat; kelaskan di 362.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.2',
            'Layanan yang Berhubungan dengan Sakit Jiwa',
            NULL,
            '362.2 Layanan yang Berhubungan dengan Sakit Jiwa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Permasalahan dan layanan yang berhubungan dengan cacat mental masuk ke kelas ini."},{"type":"note","text":"Begitu juga layanan kepada pasien sakit jiwa."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":5,"raw_title":"362.2 Layanan yang Berhubungan dengan Sakit Jiwa"}]'::jsonb,
            5,
            'Permasalahan dan layanan yang berhubungan dengan cacat mental masuk ke kelas ini.
Begitu juga layanan kepada pasien sakit jiwa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.3',
            'Layanan yang Berhubungan dengan Keterbelakangan Mental',
            NULL,
            '362.3 Layanan yang Berhubungan dengan Keterbelakangan Mental',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang layanan yang berhubungan dengan retardasi mental masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":6,"raw_title":"362.3 Layanan yang Berhubungan dengan Keterbelakangan Mental"}]'::jsonb,
            6,
            'Karya komprehensif tentang layanan yang berhubungan dengan retardasi mental masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.4',
            'Layanan kepada Penyandang Disabilitas',
            NULL,
            '362.4 Layanan kepada Penyandang Disabilitas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang permasalahan dan layanan untuk difabel, permasalahan dan layanan untuk penyandang cacat masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":6,"raw_title":"362.4 Layanan kepada Penyandang Disabilitas"}]'::jsonb,
            6,
            'Karya komprehensif tentang permasalahan dan layanan untuk difabel, permasalahan dan layanan untuk penyandang cacat masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.5',
            'Permasalahan dan Layanan kepada Orang Miskin, Kemiskinan',
            NULL,
            '362.5 Permasalahan dan Layanan kepada Orang Miskin, Kemiskinan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Permasalahan kesenjangan sosial masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":6,"raw_title":"362.5 Permasalahan dan Layanan kepada Orang Miskin, Kemiskinan"}]'::jsonb,
            6,
            'Permasalahan kesenjangan sosial masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.6',
            'Layanan kepada Orang Lanjut Usia',
            NULL,
            '362.6 Layanan kepada Orang Lanjut Usia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Permasalahan dan layanan kepada manusia usia lanjut/manula, gerontologi sosial masuk ke kelas ini."},{"type":"note","text":"Begitu juga kekerasan kepada orang tua."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":7,"raw_title":"362.6 Layanan kepada Orang Lanjut Usia"}]'::jsonb,
            7,
            'Permasalahan dan layanan kepada manusia usia lanjut/manula, gerontologi sosial masuk ke kelas ini.
Begitu juga kekerasan kepada orang tua.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.7',
            'Permasalahan dan Layanan kepada Anak dan Remaja',
            NULL,
            '362.7 Permasalahan dan Layanan kepada Anak dan Remaja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Layanan kepada anak-anak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":7,"raw_title":"362.7 Permasalahan dan Layanan kepada Anak dan Remaja"}]'::jsonb,
            7,
            'Layanan kepada anak-anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.8',
            'Permasalahan dan Layanan kepada Kelompok Lain',
            NULL,
            '362.8 Permasalahan dan Layanan kepada Kelompok Lain',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":8,"raw_title":"362.8 Permasalahan dan Layanan kepada Kelompok Lain"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.9',
            'Permasalahan Sosial di Lokasi Tertentu, Aksi Sosial di Lokasi Tertentu',
            NULL,
            '362.9 Permasalahan Sosial di Lokasi Tertentu, Aksi Sosial di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Layanan sosial di lokasi tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan nomor dasar 362.9 notasi 01 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kesejahteraan sosial di Prancis 362.944, permasalahan sosial di Prancis 362.944, layanan sosial di Amerika Serikat 362.973."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":9,"raw_title":"362.9 Permasalahan Sosial di Lokasi Tertentu, Aksi Sosial di Lokasi Tertentu"}]'::jsonb,
            9,
            'Layanan sosial di lokasi tertentu masuk ke kelas ini.
Tambahkan nomor dasar 362.9 notasi 01 - 9 dari Tabel 2 .
Contoh: kesejahteraan sosial di Prancis 362.944, permasalahan sosial di Prancis 362.944, layanan sosial di Amerika Serikat 362.973.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.1',
            'Program Keamanan Publik, Program Keselamatan Publik',
            NULL,
            '363.1 Program Keamanan Publik, Program Keselamatan Publik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang keamanan dan keselamatan umum masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang investigasi keamanan dan investigasi keselamatan."},{"type":"note","text":"Begitu juga keamanan berkendara, program keselamatan penumpang, keselamatan transportasi, keselamatan jalan raya, keamanan"},{"type":"note","text":"sosial, keselamatan publik."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":9,"raw_title":"363.1 Program Keamanan Publik, Program Keselamatan Publik"}]'::jsonb,
            9,
            'Karya interdisipliner tentang keamanan dan keselamatan umum masuk ke kelas ini.
Begitu juga karya komprehensif tentang investigasi keamanan dan investigasi keselamatan.
Begitu juga keamanan berkendara, program keselamatan penumpang, keselamatan transportasi, keselamatan jalan raya, keamanan
sosial, keselamatan publik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.2',
            'Layanan Kepolisian, Pelayanan Polisi',
            NULL,
            '363.2 Layanan Kepolisian, Pelayanan Polisi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Layanan pembuatan surat catatan kepolisian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":11,"raw_title":"363.2 Layanan Kepolisian, Pelayanan Polisi"}]'::jsonb,
            11,
            'Layanan pembuatan surat catatan kepolisian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.3',
            'Aspek Keamanan Publik Lainnya',
            NULL,
            '363.3 Aspek Keamanan Publik Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":11,"raw_title":"363.3 Aspek Keamanan Publik Lainnya"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.4',
            'Kontroversi yang Berhubungan dengan Moral',
            NULL,
            '363.4 Kontroversi yang Berhubungan dengan Moral',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Penanganan masalah sosial, penanggulangan masalah sosial penyakit masyarakat masuk ke kelas ini."},{"type":"note","text":"Begitu juga permasalahan seks pranikah, permasalahan hubungan seks bebas, perselingkuhan, kumpul kebo, permasalahan"},{"type":"note","text":"pernikahan sesama jenis, permasalahan homoseks dan lesbian, permasalahan lesbi, gay, biseksual dan transgender/LGBT."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":13,"raw_title":"363.4 Kontroversi yang Berhubungan dengan Moral"}]'::jsonb,
            13,
            'Penanganan masalah sosial, penanggulangan masalah sosial penyakit masyarakat masuk ke kelas ini.
Begitu juga permasalahan seks pranikah, permasalahan hubungan seks bebas, perselingkuhan, kumpul kebo, permasalahan
pernikahan sesama jenis, permasalahan homoseks dan lesbian, permasalahan lesbi, gay, biseksual dan transgender/LGBT.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.5',
            'Permasalahan Perumahan',
            NULL,
            '363.5 Permasalahan Perumahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Masalah pemukiman, masalah penyediaan rumah, masalah penggusuran rumah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":13,"raw_title":"363.5 Permasalahan Perumahan"}]'::jsonb,
            13,
            'Masalah pemukiman, masalah penyediaan rumah, masalah penggusuran rumah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.6',
            'Permasalahan Utilitas Umum',
            NULL,
            '363.6 Permasalahan Utilitas Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Masalah penyediaan taman dan layanan rekreasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":13,"raw_title":"363.6 Permasalahan Utilitas Umum"}]'::jsonb,
            13,
            'Masalah penyediaan taman dan layanan rekreasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.7',
            'Permasalahan Lingkungan',
            NULL,
            '363.7 Permasalahan Lingkungan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pelestarian lingkungan, dampak limbah, dampak sampah, dampak polusi bagi lingkungan masuk ke kelas ini."},{"type":"note","text":"Begitu juga permasalahan lingkungan kumuh, permasalahan pemukiman kumuh, kerusakan lingkungan."},{"type":"exclusion_note","text":"Jangan gunakana untuk karya interdisipliner tentang polusi; kelaskan di 363.73."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":14,"raw_title":"363.7 Permasalahan Lingkungan"}]'::jsonb,
            14,
            'Pelestarian lingkungan, dampak limbah, dampak sampah, dampak polusi bagi lingkungan masuk ke kelas ini.
Begitu juga permasalahan lingkungan kumuh, permasalahan pemukiman kumuh, kerusakan lingkungan.
Jangan gunakana untuk karya interdisipliner tentang polusi; kelaskan di 363.73.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.8',
            'Persediaan Bahan Makanan',
            NULL,
            '363.8 Persediaan Bahan Makanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Masalah penyediaan makanan, kekurangan pangan, penanggulangan kelaparan masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya interdisipliner tentang gizi dan nutrisi."},{"type":"note","text":"Begitu juga masalah kurang gizi, masalah kelaparan, masalah stunting."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":15,"raw_title":"363.8 Persediaan Bahan Makanan"}]'::jsonb,
            15,
            'Masalah penyediaan makanan, kekurangan pangan, penanggulangan kelaparan masuk ke kelas ini.
Begitu juga karya interdisipliner tentang gizi dan nutrisi.
Begitu juga masalah kurang gizi, masalah kelaparan, masalah stunting.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.9',
            'Permasalahan Kependudukan',
            NULL,
            '363.9 Permasalahan Kependudukan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pengawasan pertumbuhan penduduk, masalah kelebihan dan kepadatan penduduk masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":15,"raw_title":"363.9 Permasalahan Kependudukan"}]'::jsonb,
            15,
            'Pengawasan pertumbuhan penduduk, masalah kelebihan dan kepadatan penduduk masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.24',
            'Gerakan Reformasi',
            NULL,
            '361.24 Gerakan Reformasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":2,"raw_title":"361.24 Gerakan Reformasi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.0072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.0072',
            'Riset Penelitian Permasalahan Sosial, Eksperimen Permasalahan Sosial',
            NULL,
            '361.0072 Riset Penelitian Permasalahan Sosial, Eksperimen Permasalahan Sosial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361.007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Riset penelitian layanan sosial, eksperimen layanan sosial masuk ke kelas ini."},{"type":"note","text":"Permasalahan Sosial"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":2,"raw_title":"361.0072 Riset Penelitian Permasalahan Sosial, Eksperimen Permasalahan Sosial"}]'::jsonb,
            2,
            'Riset penelitian layanan sosial, eksperimen layanan sosial masuk ke kelas ini.
Permasalahan Sosial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.74',
            'Filantropi Perseorangan, Kedermawanan Individu',
            NULL,
            '361.74 Filantropi Perseorangan, Kedermawanan Individu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Yayasan amal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":2,"raw_title":"361.74 Filantropi Perseorangan, Kedermawanan Individu"}]'::jsonb,
            2,
            'Yayasan amal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.765'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.765',
            'Donasi, Sumbangan',
            NULL,
            '361.765 Donasi, Sumbangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":2,"raw_title":"361.765 Donasi, Sumbangan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.772'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.772',
            'Palang Merah Internasional',
            NULL,
            '361.772 Palang Merah Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Bulan Sabit Merah Internasional masuk ke kelas ini."},{"type":"note","text":"Begitu juga Palang Merah Indonesia/PMI, Medical Emergency Rescue Committe/Mer-C, Bulan Sabit Merah Indonesia/BSMI."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":3,"raw_title":"361.772 Palang Merah Internasional"}]'::jsonb,
            3,
            'Bulan Sabit Merah Internasional masuk ke kelas ini.
Begitu juga Palang Merah Indonesia/PMI, Medical Emergency Rescue Committe/Mer-C, Bulan Sabit Merah Indonesia/BSMI.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '361.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '361.9598',
            'Permasalahan Sosial di Indonesia, Aksi Sosial di Indonesia',
            NULL,
            '361.9598 Permasalahan Sosial di Indonesia, Aksi Sosial di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '361.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Unjuk rasa di Indonesia, demonstrasi di Indonesia, aksi massa di Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga penggalangan dana di Indonesia."},{"type":"note","text":"Tambahkan pada nomor dasar 361.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: demonstrasi dan unjuk rasa di Surabaya 361.95982861."},{"type":"note","text":"Permasalahan Sosial dan Layanan Sosial Khusus"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":3,"raw_title":"361.9598 Permasalahan Sosial di Indonesia, Aksi Sosial di Indonesia"}]'::jsonb,
            3,
            'Unjuk rasa di Indonesia, demonstrasi di Indonesia, aksi massa di Indonesia masuk ke kelas ini.
Begitu juga penggalangan dana di Indonesia.
Tambahkan pada nomor dasar 361.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: demonstrasi dan unjuk rasa di Surabaya 361.95982861.
Permasalahan Sosial dan Layanan Sosial Khusus'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.11',
            'Rumah Sakit dan Instansi yang Berkaitan',
            NULL,
            '362.11 Rumah Sakit dan Instansi yang Berkaitan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang rumah sakit dan layanan rumah sakit masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":4,"raw_title":"362.11 Rumah Sakit dan Instansi yang Berkaitan"}]'::jsonb,
            4,
            'Karya komprehensif tentang rumah sakit dan layanan rumah sakit masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.12',
            'Klinik Kesehatan, Layanan Kesehatan Masyarakat',
            NULL,
            '362.12 Klinik Kesehatan, Layanan Kesehatan Masyarakat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang klinik kesehatan dan layanan kesehatan masyarakat masuk ke kelas ini."},{"type":"note","text":"Begitu juga layanan puskesmas/pusat kesehatan masyarakat, layanan posyandu/pos pelayanan terpadu, layanan dokter, layanan"},{"type":"note","text":"kesehatan komunitas."},{"type":"note","text":"Begitu juga fasilitas kesehatan, fasilitas rumah sakit."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":4,"raw_title":"362.12 Klinik Kesehatan, Layanan Kesehatan Masyarakat"}]'::jsonb,
            4,
            'Karya komprehensif tentang klinik kesehatan dan layanan kesehatan masyarakat masuk ke kelas ini.
Begitu juga layanan puskesmas/pusat kesehatan masyarakat, layanan posyandu/pos pelayanan terpadu, layanan dokter, layanan
kesehatan komunitas.
Begitu juga fasilitas kesehatan, fasilitas rumah sakit.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.14',
            'Layanan Kunjungan Kesehatan',
            NULL,
            '362.14 Layanan Kunjungan Kesehatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":4,"raw_title":"362.14 Layanan Kunjungan Kesehatan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.17',
            'Layanan Kesehatan Khusus',
            NULL,
            '362.17 Layanan Kesehatan Khusus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Layanan intensif, layanan terpusat, layanan gizi, layanan terapi, layanan farmasi, layanan rehabilitasi masuk ke kelas ini."},{"type":"note","text":"Begitu juga bank darah, bank mata, bank organ."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang gizi dan nutrisi; kelaskan di 363.8."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":4,"raw_title":"362.17 Layanan Kesehatan Khusus"}]'::jsonb,
            4,
            'Layanan intensif, layanan terpusat, layanan gizi, layanan terapi, layanan farmasi, layanan rehabilitasi masuk ke kelas ini.
Begitu juga bank darah, bank mata, bank organ.
Jangan digunakan untuk karya interdisipliner tentang gizi dan nutrisi; kelaskan di 363.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.18',
            'Layanan Gawat Darurat',
            NULL,
            '362.18 Layanan Gawat Darurat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Layanan ambulans, layanan pertolongan pertama keadaan darurat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":4,"raw_title":"362.18 Layanan Gawat Darurat"}]'::jsonb,
            4,
            'Layanan ambulans, layanan pertolongan pertama keadaan darurat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.19',
            'Layanan kepada Pasien dengan Kondisi Tertentu',
            NULL,
            '362.19 Layanan kepada Pasien dengan Kondisi Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Layanan kepada pasien dengan penyakit tertentu masuk ke kelas ini."},{"type":"note","text":"Begitu juga pasien yang hidup dengan sakit fisik."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":4,"raw_title":"362.19 Layanan kepada Pasien dengan Kondisi Tertentu"}]'::jsonb,
            4,
            'Layanan kepada pasien dengan penyakit tertentu masuk ke kelas ini.
Begitu juga pasien yang hidup dengan sakit fisik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.21',
            'Fasilitas Rumah Sakit Jiwa',
            NULL,
            '362.21 Fasilitas Rumah Sakit Jiwa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Layanan dokter jiwa, layanan rumah sakit jiwa/RSJ masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":5,"raw_title":"362.21 Fasilitas Rumah Sakit Jiwa"}]'::jsonb,
            5,
            'Layanan dokter jiwa, layanan rumah sakit jiwa/RSJ masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.22',
            'Layanan Keperawatan Jiwa untuk Masyarakat',
            NULL,
            '362.22 Layanan Keperawatan Jiwa untuk Masyarakat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Klinik psikiatri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":5,"raw_title":"362.22 Layanan Keperawatan Jiwa untuk Masyarakat"}]'::jsonb,
            5,
            'Klinik psikiatri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.23',
            'Sanatorium',
            NULL,
            '362.23 Sanatorium',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":5,"raw_title":"362.23 Sanatorium"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.25',
            'Sakit Saraf',
            NULL,
            '362.25 Sakit Saraf',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Layanan kepada pasien sakit saraf masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":5,"raw_title":"362.25 Sakit Saraf"}]'::jsonb,
            5,
            'Layanan kepada pasien sakit saraf masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.28',
            'Bunuh Diri, Tingkah Laku Bunuh Diri, Perilaku Bunuh Diri',
            NULL,
            '362.28 Bunuh Diri, Tingkah Laku Bunuh Diri, Perilaku Bunuh Diri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":5,"raw_title":"362.28 Bunuh Diri, Tingkah Laku Bunuh Diri, Perilaku Bunuh Diri"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.29',
            'Penyalahgunaan Bahan Kimia',
            NULL,
            '362.29 Penyalahgunaan Bahan Kimia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang penyalahgunaan bahan kimia dan obat-obatan masuk ke kelas ini."},{"type":"note","text":"Begitu juga penyalahgunaan mariyuana."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":5,"raw_title":"362.29 Penyalahgunaan Bahan Kimia"}]'::jsonb,
            5,
            'Karya interdisipliner tentang penyalahgunaan bahan kimia dan obat-obatan masuk ke kelas ini.
Begitu juga penyalahgunaan mariyuana.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.61',
            'Perawatan di Rumah kepada Orang Lanjut Usia',
            NULL,
            '362.61 Perawatan di Rumah kepada Orang Lanjut Usia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Layanan panti jompo masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":7,"raw_title":"362.61 Perawatan di Rumah kepada Orang Lanjut Usia"}]'::jsonb,
            7,
            'Layanan panti jompo masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.71',
            'Bantuan Langsung Anak dan Remaja',
            NULL,
            '362.71 Bantuan Langsung Anak dan Remaja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Bantuan langsung untuk keluarga yang mempunyai anak, tunjangan anak masuk ke kelas ini."},{"type":"note","text":"Begitu juga tempat penitipan anak."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":7,"raw_title":"362.71 Bantuan Langsung Anak dan Remaja"}]'::jsonb,
            7,
            'Bantuan langsung untuk keluarga yang mempunyai anak, tunjangan anak masuk ke kelas ini.
Begitu juga tempat penitipan anak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.73',
            'Layanan Panti Asuhan',
            NULL,
            '362.73 Layanan Panti Asuhan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Permasalahan anak yatim piatu, permasalahan anak telantar, permasalahan anak jalanan/anjal masuk ke kelas ini."},{"type":"note","text":"Begitu juga layanan panti asuhan yatim piatu, layanan panti anak telantar, layanan panti anak jalanan."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":7,"raw_title":"362.73 Layanan Panti Asuhan"}]'::jsonb,
            7,
            'Permasalahan anak yatim piatu, permasalahan anak telantar, permasalahan anak jalanan/anjal masuk ke kelas ini.
Begitu juga layanan panti asuhan yatim piatu, layanan panti anak telantar, layanan panti anak jalanan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.74',
            'Permasalahan Remaja',
            NULL,
            '362.74 Permasalahan Remaja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Permasalahan anak, anak minggat, anak bermasalah, remaja bermasalah masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk kenakalan anak dan remaja; kelaskan di 364.36."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":7,"raw_title":"362.74 Permasalahan Remaja"}]'::jsonb,
            7,
            'Permasalahan anak, anak minggat, anak bermasalah, remaja bermasalah masuk ke kelas ini.
Jangan digunakan untuk kenakalan anak dan remaja; kelaskan di 364.36.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.76',
            'Anak Korban Pelecehan',
            NULL,
            '362.76 Anak Korban Pelecehan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Anak korban pelecehan seksual masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":7,"raw_title":"362.76 Anak Korban Pelecehan"}]'::jsonb,
            7,
            'Anak korban pelecehan seksual masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.82',
            'Permasalahan dalam Keluarga',
            NULL,
            '362.82 Permasalahan dalam Keluarga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Permasalahan keluarga, keluarga berantakan, orang tua tunggal, anak hilang, penculikan anak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":8,"raw_title":"362.82 Permasalahan dalam Keluarga"}]'::jsonb,
            8,
            'Permasalahan keluarga, keluarga berantakan, orang tua tunggal, anak hilang, penculikan anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.83',
            'Permasalahan dan Layanan kepada Wanita dan Perempuan',
            NULL,
            '362.83 Permasalahan dan Layanan kepada Wanita dan Perempuan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Masalah kekerasan terhadap wanita dan perempuan masuk ke kelas ini."},{"type":"note","text":"Begitu juga kekerasan dalam rumah tangga/KDRT."},{"type":"exclusion_note","text":"Jangan digunakan untuk kejahatan seksual; kelaskan di 364.153."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":8,"raw_title":"362.83 Permasalahan dan Layanan kepada Wanita dan Perempuan"}]'::jsonb,
            8,
            'Masalah kekerasan terhadap wanita dan perempuan masuk ke kelas ini.
Begitu juga kekerasan dalam rumah tangga/KDRT.
Jangan digunakan untuk kejahatan seksual; kelaskan di 364.153.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.85',
            'Permasalahan Tenaga Kerja',
            NULL,
            '362.85 Permasalahan Tenaga Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Permasalahan buruh migran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":8,"raw_title":"362.85 Permasalahan Tenaga Kerja"}]'::jsonb,
            8,
            'Permasalahan buruh migran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.86',
            'Permasalahan dan Layanan kepada Veteran',
            NULL,
            '362.86 Permasalahan dan Layanan kepada Veteran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":8,"raw_title":"362.86 Permasalahan dan Layanan kepada Veteran"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.87',
            'Permasalahan dan Layanan kepada Pengungsi',
            NULL,
            '362.87 Permasalahan dan Layanan kepada Pengungsi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Permasalahan dan layanan kepada korban penindasan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":8,"raw_title":"362.87 Permasalahan dan Layanan kepada Pengungsi"}]'::jsonb,
            8,
            'Permasalahan dan layanan kepada korban penindasan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.88',
            'Permasalahan dan Layanan kepada Korban Kriminal dan Korban Perang',
            NULL,
            '362.88 Permasalahan dan Layanan kepada Korban Kriminal dan Korban Perang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Permasalahan dan layanan untuk korban kejahatan atau untuk korban perang saja masuk ke kelas ini."},{"type":"note","text":"Begitu juga viktimologi."},{"type":"note","text":"Viktimologi: ilmu yang mempelajari tentang korban termasuk hubungan antara korban dan pelaku serta hal-hal yang berkaitan seperti"},{"type":"note","text":"sistem peradilan dan kelompok sosial lainnya."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":8,"raw_title":"362.88 Permasalahan dan Layanan kepada Korban Kriminal dan Korban Perang"}]'::jsonb,
            8,
            'Permasalahan dan layanan untuk korban kejahatan atau untuk korban perang saja masuk ke kelas ini.
Begitu juga viktimologi.
Viktimologi: ilmu yang mempelajari tentang korban termasuk hubungan antara korban dan pelaku serta hal-hal yang berkaitan seperti
sistem peradilan dan kelompok sosial lainnya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.292'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.292',
            'Permasalahan Alkohol, Permasalahan Minuman Keras, Alkoholisme',
            NULL,
            '362.292 Permasalahan Alkohol, Permasalahan Minuman Keras, Alkoholisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.29' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang alkoholik dan alkoholisme masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyalahgunaan minuman keras dan mabuk-mabukan; kelaskan di 364.173."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":5,"raw_title":"362.292 Permasalahan Alkohol, Permasalahan Minuman Keras, Alkoholisme"}]'::jsonb,
            5,
            'Karya interdisipliner tentang alkoholik dan alkoholisme masuk ke kelas ini.
Jangan digunakan untuk penyalahgunaan minuman keras dan mabuk-mabukan; kelaskan di 364.173.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.293'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.293',
            'Permasalahan Narkotik, Narkoba, Narkotika dan Obat-obatan Terlarang',
            NULL,
            '362.293 Permasalahan Narkotik, Narkoba, Narkotika dan Obat-obatan Terlarang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.29' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang obat terlarang, NAPZA (narkotika, psikotropika dan zat adiktif) masuk ke kelas ini."},{"type":"note","text":"Begitu juga opium, heroin, morfin, ganja, cannabis, kokain, sabu-sabu, pil koplo, ekstasi, candu, dan lain-lain."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyalahgunaan narkotika; kelaskan di 364.177."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":6,"raw_title":"362.293 Permasalahan Narkotik, Narkoba, Narkotika dan Obat-obatan Terlarang"}]'::jsonb,
            6,
            'Karya komprehensif tentang obat terlarang, NAPZA (narkotika, psikotropika dan zat adiktif) masuk ke kelas ini.
Begitu juga opium, heroin, morfin, ganja, cannabis, kokain, sabu-sabu, pil koplo, ekstasi, candu, dan lain-lain.
Jangan digunakan untuk penyalahgunaan narkotika; kelaskan di 364.177.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.294'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.294',
            'Penyalahgunaan Halusinogen',
            NULL,
            '362.294 Penyalahgunaan Halusinogen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.29' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang penyalahgunaan zat penyebab halusinasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":6,"raw_title":"362.294 Penyalahgunaan Halusinogen"}]'::jsonb,
            6,
            'Karya komprehensif tentang penyalahgunaan zat penyebab halusinasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.296'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.296',
            'Permasalahan Tembakau, Permasalahan Rokok',
            NULL,
            '362.296 Permasalahan Tembakau, Permasalahan Rokok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.29' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang permasalahan rokok, merokok dan perokok masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":6,"raw_title":"362.296 Permasalahan Tembakau, Permasalahan Rokok"}]'::jsonb,
            6,
            'Karya komprehensif tentang permasalahan rokok, merokok dan perokok masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.592'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.592',
            'Permasalahan dan Layanan kepada Tuna Wisma',
            NULL,
            '362.592 Permasalahan dan Layanan kepada Tuna Wisma',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Permasalahan gelandangan dan orang-orang telantar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":6,"raw_title":"362.592 Permasalahan dan Layanan kepada Tuna Wisma"}]'::jsonb,
            6,
            'Permasalahan gelandangan dan orang-orang telantar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.594'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.594',
            'Permasalahan dan Layanan kepada Pengangguran',
            NULL,
            '362.594 Permasalahan dan Layanan kepada Pengangguran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Permasalahan pengangguran, permasalahan tuna karya masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":6,"raw_title":"362.594 Permasalahan dan Layanan kepada Pengangguran"}]'::jsonb,
            6,
            'Permasalahan pengangguran, permasalahan tuna karya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.734'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.734',
            'Adopsi',
            NULL,
            '362.734 Adopsi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.73' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"exclusion_note","text":"Jangan digunakan untuk kejahatan adopsi; kelaskan di 364.18."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":7,"raw_title":"362.734 Adopsi"}]'::jsonb,
            7,
            'Jangan digunakan untuk kejahatan adopsi; kelaskan di 364.18.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.883'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.883',
            'Pencegahan terhadap Pemerkosaan',
            NULL,
            '362.883 Pencegahan terhadap Pemerkosaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.88' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":9,"raw_title":"362.883 Pencegahan terhadap Pemerkosaan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.1068'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.1068',
            'Manajemen Layanan Kesehatan',
            NULL,
            '362.1068 Manajemen Layanan Kesehatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Manajemen rumah sakit, manajemen puskesmas, manajemen klinik layanan kesehatan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang rumah sakit; kelaskan di 362.11."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":3,"raw_title":"362.1068 Manajemen Layanan Kesehatan"}]'::jsonb,
            3,
            'Manajemen rumah sakit, manajemen puskesmas, manajemen klinik layanan kesehatan masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang rumah sakit; kelaskan di 362.11.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.1982'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.1982',
            'Layanan kepada Ibu Hamil',
            NULL,
            '362.1982 Layanan kepada Ibu Hamil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.19' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":4,"raw_title":"362.1982 Layanan kepada Ibu Hamil"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.8286'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.8286',
            'Layanan Konsultasi Pernikahan',
            NULL,
            '362.8286 Layanan Konsultasi Pernikahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":8,"raw_title":"362.8286 Layanan Konsultasi Pernikahan"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.9598',
            'Kesejahteraan Sosial di Indonesia, Permasalahan Sosial di Indonesia',
            NULL,
            '362.9598 Kesejahteraan Sosial di Indonesia, Permasalahan Sosial di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Layanan sosial di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 362.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: kesejahteraan sosial di Banjarmasin 362.95983611, permasalahan sosial di Polewali Mandar 362.95984632, layanan sosial di"},{"type":"note","text":"Kota Mataram 362.95986511."},{"type":"note","text":"Permasalahan Sosial dan Layanan Sosial Lainnya"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":9,"raw_title":"362.9598 Kesejahteraan Sosial di Indonesia, Permasalahan Sosial di Indonesia"}]'::jsonb,
            9,
            'Layanan sosial di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 362.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: kesejahteraan sosial di Banjarmasin 362.95983611, permasalahan sosial di Polewali Mandar 362.95984632, layanan sosial di
Kota Mataram 362.95986511.
Permasalahan Sosial dan Layanan Sosial Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.19888'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.19888',
            'Layanan Permasalahan Aborsi',
            NULL,
            '362.19888 Layanan Permasalahan Aborsi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.19' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang aborsi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk kejahatan aborsi; kelaskan di 364.185."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":5,"raw_title":"362.19888 Layanan Permasalahan Aborsi"}]'::jsonb,
            5,
            'Karya interdisipliner tentang aborsi masuk ke kelas ini.
Jangan digunakan untuk kejahatan aborsi; kelaskan di 364.185.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '362.20425'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '362.20425',
            'Psikiatri Sosial',
            NULL,
            '362.20425 Psikiatri Sosial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '362.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":5,"raw_title":"362.20425 Psikiatri Sosial"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.11',
            'Kecelakaan yang Berhubungan dengan Pekerjaan dan Industri',
            NULL,
            '363.11 Kecelakaan yang Berhubungan dengan Pekerjaan dan Industri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kecelakaan kerja, kecelakaan produksi masuk ke kelas ini."},{"type":"note","text":"Begitu juga program keamanan terhadap kecelakaan kerja."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":9,"raw_title":"363.11 Kecelakaan yang Berhubungan dengan Pekerjaan dan Industri"}]'::jsonb,
            9,
            'Kecelakaan kerja, kecelakaan produksi masuk ke kelas ini.
Begitu juga program keamanan terhadap kecelakaan kerja.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.12',
            'Kecelakaan Transportasi',
            NULL,
            '363.12 Kecelakaan Transportasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"exclusion_note","text":"Jangan digunakan untuk kecelakaan lalu lintas; kelaskan di 363.125."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":9,"raw_title":"363.12 Kecelakaan Transportasi"}]'::jsonb,
            9,
            'Jangan digunakan untuk kecelakaan lalu lintas; kelaskan di 363.125.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.13',
            'Kecelakaan di Rumah',
            NULL,
            '363.13 Kecelakaan di Rumah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":10,"raw_title":"363.13 Kecelakaan di Rumah"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.14',
            'Kecelakaan Olahraga dan Kecelakaan Rekreasi',
            NULL,
            '363.14 Kecelakaan Olahraga dan Kecelakaan Rekreasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":10,"raw_title":"363.14 Kecelakaan Olahraga dan Kecelakaan Rekreasi"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.17',
            'Kecelakaan yang Berhubungan dengan Benda',
            NULL,
            '363.17 Kecelakaan yang Berhubungan dengan Benda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang kecelakaan manufaktur masuk ke kelas ini."},{"type":"note","text":"Begitu juga keracunan bahan kimia."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":10,"raw_title":"363.17 Kecelakaan yang Berhubungan dengan Benda"}]'::jsonb,
            10,
            'Karya interdisipliner tentang kecelakaan manufaktur masuk ke kelas ini.
Begitu juga keracunan bahan kimia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.18',
            'Kecelakaan yang Berhubungan dengan Mesin',
            NULL,
            '363.18 Kecelakaan yang Berhubungan dengan Mesin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kecelakaan karena mesin pabrik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":10,"raw_title":"363.18 Kecelakaan yang Berhubungan dengan Mesin"}]'::jsonb,
            10,
            'Kecelakaan karena mesin pabrik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.19',
            'Kecelakaan yang Berhubungan dengan Produk Berbahaya',
            NULL,
            '363.19 Kecelakaan yang Berhubungan dengan Produk Berbahaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Keracunan makanan, keracunan minuman, keracunan obat-obatan, keracunan kosmetik masuk ke kelas ini."},{"type":"note","text":"Layanan Kepolisian"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":10,"raw_title":"363.19 Kecelakaan yang Berhubungan dengan Produk Berbahaya"}]'::jsonb,
            10,
            'Keracunan makanan, keracunan minuman, keracunan obat-obatan, keracunan kosmetik masuk ke kelas ini.
Layanan Kepolisian'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.22',
            'Personal Kepolisian, Polisi',
            NULL,
            '363.22 Personal Kepolisian, Polisi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Manajemen personalia kepolisian, tugas kepolisian, aktivitas kepolisian masuk ke kelas ini."},{"type":"note","text":"Begitu juga brimob, akademi polisi/akpol."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":11,"raw_title":"363.22 Personal Kepolisian, Polisi"}]'::jsonb,
            11,
            'Manajemen personalia kepolisian, tugas kepolisian, aktivitas kepolisian masuk ke kelas ini.
Begitu juga brimob, akademi polisi/akpol.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.23',
            'Fungsi Kepolisian',
            NULL,
            '363.23 Fungsi Kepolisian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Patroli, penegak hukum, penegakan hukum, pencegah kejahatan, pencegahan kejahatan, pengatur lalu lintas, pengaturan lalu lintas"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":11,"raw_title":"363.23 Fungsi Kepolisian"}]'::jsonb,
            11,
            'Patroli, penegak hukum, penegakan hukum, pencegah kejahatan, pencegahan kejahatan, pengatur lalu lintas, pengaturan lalu lintas
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.25',
            'Investigasi Kriminal, Penyelidikan Kriminal',
            NULL,
            '363.25 Investigasi Kriminal, Penyelidikan Kriminal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Detektif, interogasi kriminal, identifikasi kriminal, penyidikan kejahatan, penyelidikan kejahatan masuk ke kelas ini."},{"type":"note","text":"Begitu juga ilmu forensik."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":11,"raw_title":"363.25 Investigasi Kriminal, Penyelidikan Kriminal"}]'::jsonb,
            11,
            'Detektif, interogasi kriminal, identifikasi kriminal, penyidikan kejahatan, penyelidikan kejahatan masuk ke kelas ini.
Begitu juga ilmu forensik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.28',
            'Lembaga-lembaga Kepolisian Lainnya',
            NULL,
            '363.28 Lembaga-lembaga Kepolisian Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Marshall, sheriff, polisi rahasia, detektif swasta masuk ke kelas ini."},{"type":"note","text":"Begitu juga satuan polisi pamong praja/satpol PP, tukang parkir."},{"type":"note","text":"Aspek Keamanan Publik Lainnya"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":11,"raw_title":"363.28 Lembaga-lembaga Kepolisian Lainnya"}]'::jsonb,
            11,
            'Marshall, sheriff, polisi rahasia, detektif swasta masuk ke kelas ini.
Begitu juga satuan polisi pamong praja/satpol PP, tukang parkir.
Aspek Keamanan Publik Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.31',
            'Kebijakan Sensor',
            NULL,
            '363.31 Kebijakan Sensor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang sensor masuk ke kelas ini."},{"type":"note","text":"Begitu juga pengendalian informasi, pengendalian pers."},{"type":"note","text":"Begitu juga lembaga sensor."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":11,"raw_title":"363.31 Kebijakan Sensor"}]'::jsonb,
            11,
            'Karya interdisipliner tentang sensor masuk ke kelas ini.
Begitu juga pengendalian informasi, pengendalian pers.
Begitu juga lembaga sensor.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.32',
            'Keamanan Publik terhadap Konflik Sosial',
            NULL,
            '363.32 Keamanan Publik terhadap Konflik Sosial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pengamanan dari kekerasan, pengamanan dari kerusuhan, pengamanan dari demonstrasi, pengamanan dari huru-hara masuk ke kelas"},{"type":"note","text":"ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":12,"raw_title":"363.32 Keamanan Publik terhadap Konflik Sosial"}]'::jsonb,
            12,
            'Pengamanan dari kekerasan, pengamanan dari kerusuhan, pengamanan dari demonstrasi, pengamanan dari huru-hara masuk ke kelas
ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.33',
            'Pengawasan Bahan Peladak, Pengawasan Senjata Api',
            NULL,
            '363.33 Pengawasan Bahan Peladak, Pengawasan Senjata Api',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang kontrol senjata api masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":12,"raw_title":"363.33 Pengawasan Bahan Peladak, Pengawasan Senjata Api"}]'::jsonb,
            12,
            'Karya interdisipliner tentang kontrol senjata api masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.34',
            'Pengamanan dari Bencana',
            NULL,
            '363.34 Pengamanan dari Bencana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Penanganan bencana masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":12,"raw_title":"363.34 Pengamanan dari Bencana"}]'::jsonb,
            12,
            'Penanganan bencana masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.35',
            'Pertahanan Sipil, Hansip',
            NULL,
            '363.35 Pertahanan Sipil, Hansip',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":13,"raw_title":"363.35 Pertahanan Sipil, Hansip"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.37',
            'Bahaya Api, Kebakaran, Pengamanan dari Bencana Kebakaran',
            NULL,
            '363.37 Bahaya Api, Kebakaran, Pengamanan dari Bencana Kebakaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pencegahan bahaya kebakaran, penanggulangan bahaya kebakaran masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang api masuk ke kelas ini."},{"type":"note","text":"Begitu juga petugas pemadam kebakaran/damkar."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":13,"raw_title":"363.37 Bahaya Api, Kebakaran, Pengamanan dari Bencana Kebakaran"}]'::jsonb,
            13,
            'Pencegahan bahaya kebakaran, penanggulangan bahaya kebakaran masuk ke kelas ini.
Karya komprehensif tentang api masuk ke kelas ini.
Begitu juga petugas pemadam kebakaran/damkar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.47',
            'Cabul, Kecabulan, Porno, dan Pornografi',
            NULL,
            '363.47 Cabul, Kecabulan, Porno, dan Pornografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang pornografi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk kejahatan pornografi; kelaskan di 364.174."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":13,"raw_title":"363.47 Cabul, Kecabulan, Porno, dan Pornografi"}]'::jsonb,
            13,
            'Karya komprehensif tentang pornografi masuk ke kelas ini.
Jangan digunakan untuk kejahatan pornografi; kelaskan di 364.174.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.61',
            'Persediaan Air',
            NULL,
            '363.61 Persediaan Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang persediaan air masuk ke kelas ini."},{"type":"note","text":"Begitu juga masalah penyediaan air bersih, penyediaan air minum."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":14,"raw_title":"363.61 Persediaan Air"}]'::jsonb,
            14,
            'Karya komprehensif tentang persediaan air masuk ke kelas ini.
Begitu juga masalah penyediaan air bersih, penyediaan air minum.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.72',
            'Permasalahan Sanitasi',
            NULL,
            '363.72 Permasalahan Sanitasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":14,"raw_title":"363.72 Permasalahan Sanitasi"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.73',
            'Polusi',
            NULL,
            '363.73 Polusi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang polusi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":14,"raw_title":"363.73 Polusi"}]'::jsonb,
            14,
            'Karya interdisipliner tentang polusi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.74',
            'Permasalahan Kebisingan',
            NULL,
            '363.74 Permasalahan Kebisingan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":15,"raw_title":"363.74 Permasalahan Kebisingan"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.75',
            'Layanan Pengurusan Jenazah, Layanan Pengurusan Mayat',
            NULL,
            '363.75 Layanan Pengurusan Jenazah, Layanan Pengurusan Mayat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Layanan pengurusan kepada orang mati, layanan kematian masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang mayat dan jenazah orang mati masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":15,"raw_title":"363.75 Layanan Pengurusan Jenazah, Layanan Pengurusan Mayat"}]'::jsonb,
            15,
            'Layanan pengurusan kepada orang mati, layanan kematian masuk ke kelas ini.
Karya komprehensif tentang mayat dan jenazah orang mati masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.78',
            'Pengawasan Hama, Pengendalian Hama, Pengamanan dari Hama',
            NULL,
            '363.78 Pengawasan Hama, Pengendalian Hama, Pengamanan dari Hama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang pengendalian hama, karya interdisipliner tentang pengamanan terhadap hama masuk ke kelas ini."},{"type":"note","text":"Begitu juga tempat pengurungan hewan, program pembasmian nyamuk demam berdarah, program pembasmian tikus."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":15,"raw_title":"363.78 Pengawasan Hama, Pengendalian Hama, Pengamanan dari Hama"}]'::jsonb,
            15,
            'Karya interdisipliner tentang pengendalian hama, karya interdisipliner tentang pengamanan terhadap hama masuk ke kelas ini.
Begitu juga tempat pengurungan hewan, program pembasmian nyamuk demam berdarah, program pembasmian tikus.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.96',
            'Pengaturan Kelahiran, Pembatasan Kelahiran, Keluarga Berencana, KB',
            NULL,
            '363.96 Pengaturan Kelahiran, Pembatasan Kelahiran, Keluarga Berencana, KB',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang keluarga berencana masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":15,"raw_title":"363.96 Pengaturan Kelahiran, Pembatasan Kelahiran, Keluarga Berencana, KB"}]'::jsonb,
            15,
            'Karya komprehensif tentang keluarga berencana masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.122',
            'Kecelakaan Kereta Api',
            NULL,
            '363.122 Kecelakaan Kereta Api',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":10,"raw_title":"363.122 Kecelakaan Kereta Api"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.123',
            'Kecelakaan Transportasi Air',
            NULL,
            '363.123 Kecelakaan Transportasi Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kecelakaan kapal, kapal tenggelam, kapal karam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":10,"raw_title":"363.123 Kecelakaan Transportasi Air"}]'::jsonb,
            10,
            'Kecelakaan kapal, kapal tenggelam, kapal karam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.124',
            'Kecelakaan Transportasi Udara, Kecelakaan Penerbangan',
            NULL,
            '363.124 Kecelakaan Transportasi Udara, Kecelakaan Penerbangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kecelakaan pesawat terbang, pesawat jatuh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":10,"raw_title":"363.124 Kecelakaan Transportasi Udara, Kecelakaan Penerbangan"}]'::jsonb,
            10,
            'Kecelakaan pesawat terbang, pesawat jatuh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.125'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.125',
            'Kecelakaan di Jalan Raya',
            NULL,
            '363.125 Kecelakaan di Jalan Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kecelakaan lalu lintas, ugal-ugalan di jalan, pengemudi mabuk, pengendara di bawah umur masuk ke kelas ini."},{"type":"note","text":"Begitu juga kecelakaan mobil, kecelakaan sepeda motor, tabrakan, tabrak lari."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":10,"raw_title":"363.125 Kecelakaan di Jalan Raya"}]'::jsonb,
            10,
            'Kecelakaan lalu lintas, ugal-ugalan di jalan, pengemudi mabuk, pengendara di bawah umur masuk ke kelas ini.
Begitu juga kecelakaan mobil, kecelakaan sepeda motor, tabrakan, tabrak lari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.325'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.325',
            'Teror, Terorisme, Terorisme Siber',
            NULL,
            '363.325 Teror, Terorisme, Terorisme Siber',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.32' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang teror, terorisme dan terorisme internet, kejahatan siber masuk ke kelas ini."},{"type":"note","text":"Begitu juga pengamanan dari terorisme."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":12,"raw_title":"363.325 Teror, Terorisme, Terorisme Siber"}]'::jsonb,
            12,
            'Karya interdisipliner tentang teror, terorisme dan terorisme internet, kejahatan siber masuk ke kelas ini.
Begitu juga pengamanan dari terorisme.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.728'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.728',
            'Permasalahan Sampah',
            NULL,
            '363.728 Permasalahan Sampah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.72' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Manajemen sampah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":14,"raw_title":"363.728 Permasalahan Sampah"}]'::jsonb,
            14,
            'Manajemen sampah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.737'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.737',
            'Pencegahan Polusi',
            NULL,
            '363.737 Pencegahan Polusi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.73' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":14,"raw_title":"363.737 Pencegahan Polusi"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.738'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.738',
            'Polutan, Penyebab Polusi',
            NULL,
            '363.738 Polutan, Penyebab Polusi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.73' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pencemaran di darat, pencemaran di laut, pencemaran di udara, pencemaran di tanah, polusi darat, polusi air, polusi udara, polusi"},{"type":"note","text":"tanah masuk ke kelas ini."},{"type":"note","text":"Begitu juga hujan asam, emisi gas buang, polutan kimia."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":14,"raw_title":"363.738 Polutan, Penyebab Polusi"}]'::jsonb,
            14,
            'Pencemaran di darat, pencemaran di laut, pencemaran di udara, pencemaran di tanah, polusi darat, polusi air, polusi udara, polusi
tanah masuk ke kelas ini.
Begitu juga hujan asam, emisi gas buang, polutan kimia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.3481'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.3481',
            'Operasi Penyelamatan dari Bencana',
            NULL,
            '363.3481 Operasi Penyelamatan dari Bencana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang penyelamatan bencana masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":12,"raw_title":"363.3481 Operasi Penyelamatan dari Bencana"}]'::jsonb,
            12,
            'Karya komprehensif tentang penyelamatan bencana masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.3492'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.3492',
            'Pengamanan dari Bencana Badai dan Angin Topan',
            NULL,
            '363.3492 Pengamanan dari Bencana Badai dan Angin Topan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pengamanan dari badai debu dan kabut asap masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":12,"raw_title":"363.3492 Pengamanan dari Bencana Badai dan Angin Topan"}]'::jsonb,
            12,
            'Pengamanan dari badai debu dan kabut asap masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.3493'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.3493',
            'Pengamanan dari Bencana Banjir',
            NULL,
            '363.3493 Pengamanan dari Bencana Banjir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang banjir masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":12,"raw_title":"363.3493 Pengamanan dari Bencana Banjir"}]'::jsonb,
            12,
            'Karya komprehensif tentang banjir masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.3494'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.3494',
            'Pengamanan dari Bencana Tsunami',
            NULL,
            '363.3494 Pengamanan dari Bencana Tsunami',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":12,"raw_title":"363.3494 Pengamanan dari Bencana Tsunami"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.3495'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.3495',
            'Pengamanan dari Bencana Alam dan Gunung Meletus',
            NULL,
            '363.3495 Pengamanan dari Bencana Alam dan Gunung Meletus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pengamanan dari bencana gunung meletus masuk ke kelas ini."},{"type":"note","text":"Begitu juga pengamanan dari gempa bumi, pengamanan dari tanah longsor."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":12,"raw_title":"363.3495 Pengamanan dari Bencana Alam dan Gunung Meletus"}]'::jsonb,
            12,
            'Pengamanan dari bencana gunung meletus masuk ke kelas ini.
Begitu juga pengamanan dari gempa bumi, pengamanan dari tanah longsor.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.7288'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.7288',
            'Pembuangan Sampah dan Pembuangan Limbah',
            NULL,
            '363.7288 Pembuangan Sampah dan Pembuangan Limbah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.728' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":14,"raw_title":"363.7288 Pembuangan Sampah dan Pembuangan Limbah"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.7289'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.7289',
            'Sampah Radioaktif',
            NULL,
            '363.7289 Sampah Radioaktif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.728' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":14,"raw_title":"363.7289 Sampah Radioaktif"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.20601'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.20601',
            'Interpol, Polisi Internasional',
            NULL,
            '363.20601 Interpol, Polisi Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":11,"raw_title":"363.20601 Interpol, Polisi Internasional"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.73874'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.73874',
            'Masalah Pemanasan Global, Efek Rumah Kaca',
            NULL,
            '363.73874 Masalah Pemanasan Global, Efek Rumah Kaca',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang pemanasan global masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":15,"raw_title":"363.73874 Masalah Pemanasan Global, Efek Rumah Kaca"}]'::jsonb,
            15,
            'Karya interdisipliner tentang pemanasan global masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.73875'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.73875',
            'Penyusutan Lapisan Ozon',
            NULL,
            '363.73875 Penyusutan Lapisan Ozon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.738' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang permasalahan lapisan ozon masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":15,"raw_title":"363.73875 Penyusutan Lapisan Ozon"}]'::jsonb,
            15,
            'Karya interdisipliner tentang permasalahan lapisan ozon masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.3509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.3509598',
            'Pertahanan Sipil di Indonesia',
            NULL,
            '363.3509598 Pertahanan Sipil di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.35' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Hasip, perlindungan masyarakat/Linmas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":13,"raw_title":"363.3509598 Pertahanan Sipil di Indonesia"}]'::jsonb,
            13,
            'Hasip, perlindungan masyarakat/Linmas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '363.9609598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '363.9609598',
            'Pengaturan Kelahiran, Pembatasan Kelahiran di Indonesia',
            NULL,
            '363.9609598 Pengaturan Kelahiran, Pembatasan Kelahiran di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '363.96' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Progam keluarga berencana/KB di Indonesia masuk ke kelas ini."},{"type":"note","text":"Kriminologi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":15,"raw_title":"363.9609598 Pengaturan Kelahiran, Pembatasan Kelahiran di Indonesia"}]'::jsonb,
            15,
            'Progam keluarga berencana/KB di Indonesia masuk ke kelas ini.
Kriminologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 360–363 (Masalah Sosial, Layanan Sosial, Keselamatan Umum) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
