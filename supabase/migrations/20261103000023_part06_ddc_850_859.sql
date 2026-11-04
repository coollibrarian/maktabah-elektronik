-- ====================================================================
-- Maktabah Elektronik — DDC 850–859 (Kesusastraan Bahasa Italia, Rumania & Retoroman) (Bagian 06 dari 11)
-- Total Entri: 22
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '850'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '850',
            'Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika',
            NULL,
            '850 Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"},{"type":"note","text":"Karya komprehensif tentang sastra Italia masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Italia; kelaskan di nomor 450."}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":1,"raw_title":"850 Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"}]'::jsonb,
            1,
            'Karya komprehensif tentang sastra Italia masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Italia; kelaskan di nomor 450.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '850.1 - 850.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '850.1 - 850.9',
            'Subdivisi Standar dari Kesusastraan Italia',
            NULL,
            '850.1 - 850.9 Subdivisi Standar dari Kesusastraan Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":1,"raw_title":"850.1 - 850.9 Subdivisi Standar dari Kesusastraan Italia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '850.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '850.3',
            'Kamus Sastra Italia, Ensiklopedia Sastra Italia, Konkordans Sastra Italia',
            NULL,
            '850.3 Kamus Sastra Italia, Ensiklopedia Sastra Italia, Konkordans Sastra Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":1,"raw_title":"850.3 Kamus Sastra Italia, Ensiklopedia Sastra Italia, Konkordans Sastra Italia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '850.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '850.5',
            'Terbitan Berseri Sastra Italia, Terbitan Berkala Sastra Italia',
            NULL,
            '850.5 Terbitan Berseri Sastra Italia, Terbitan Berkala Sastra Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"},{"type":"note","text":"Majalah sastra Italia, jurnal sastra Italia, buletin sastra Italia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":1,"raw_title":"850.5 Terbitan Berseri Sastra Italia, Terbitan Berkala Sastra Italia"}]'::jsonb,
            1,
            'Majalah sastra Italia, jurnal sastra Italia, buletin sastra Italia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '850.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '850.7',
            'Pendidikan Sastra Italia, Pelatihan Sastra Italia',
            NULL,
            '850.7 Pendidikan Sastra Italia, Pelatihan Sastra Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":1,"raw_title":"850.7 Pendidikan Sastra Italia, Pelatihan Sastra Italia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '850.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '850.9',
            'Sejarah Sastra Italia',
            NULL,
            '850.9 Sejarah Sastra Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"},{"type":"note","text":"Bentuk Khusus dari Kesusastraan Italia"}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":1,"raw_title":"850.9 Sejarah Sastra Italia"}]'::jsonb,
            1,
            'Bentuk Khusus dari Kesusastraan Italia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '851'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '851',
            'Puisi Italia',
            NULL,
            '851 Puisi Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":2,"raw_title":"851 Puisi Italia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '852',
            'Drama Italia, Sandiwara Italia',
            NULL,
            '852 Drama Italia, Sandiwara Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":2,"raw_title":"852 Drama Italia, Sandiwara Italia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '853'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '853',
            'Fiksi Italia, Prosa Italia',
            NULL,
            '853 Fiksi Italia, Prosa Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"},{"type":"note","text":"Novel Italia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":2,"raw_title":"853 Fiksi Italia, Prosa Italia"}]'::jsonb,
            2,
            'Novel Italia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '854'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '854',
            'Esai Italia',
            NULL,
            '854 Esai Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":2,"raw_title":"854 Esai Italia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '855'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '855',
            'Pidato Italia, Wacana Italia',
            NULL,
            '855 Pidato Italia, Wacana Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":2,"raw_title":"855 Pidato Italia, Wacana Italia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '856'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '856',
            'Surat-surat Italia',
            NULL,
            '856 Surat-surat Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":2,"raw_title":"856 Surat-surat Italia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '857'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '857',
            'Humor dan Satire Italia',
            NULL,
            '857 Humor dan Satire Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":2,"raw_title":"857 Humor dan Satire Italia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '858'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '858',
            'Aneka Ragam Karya Tulis Italia',
            NULL,
            '858 Aneka Ragam Karya Tulis Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"},{"type":"note","text":"Kesusastraan Italia Lainnya"}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":2,"raw_title":"858 Aneka Ragam Karya Tulis Italia"}]'::jsonb,
            2,
            'Kesusastraan Italia Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '859'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '859',
            'Kesusastraan Romania',
            NULL,
            '859 Kesusastraan Romania',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"},{"type":"note","text":"Karya komprehensif tentang sastra Romania masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 859 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Romania 859.1, drama Romania 859.2, fiksi Romania 859.3, esai Romania 859.4, pidato Romania 859.5, surat-surat"},{"type":"note","text":"Romania 859.6, humor dan satire Romania 859.7, aneka ragam karya tulis Romania 859.8."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Romania; kelaskan di nomor 459."}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":2,"raw_title":"859 Kesusastraan Romania"}]'::jsonb,
            2,
            'Karya komprehensif tentang sastra Romania masuk ke kelas ini.
Tambahkan pada nomor dasar 859 notasi dari Tabel 3 .
Contoh: puisi Romania 859.1, drama Romania 859.2, fiksi Romania 859.3, esai Romania 859.4, pidato Romania 859.5, surat-surat
Romania 859.6, humor dan satire Romania 859.7, aneka ragam karya tulis Romania 859.8.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Romania; kelaskan di nomor 459.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '850.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '850.72',
            'Riset Penelitian Sastra Italia',
            NULL,
            '850.72 Riset Penelitian Sastra Italia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '850.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":1,"raw_title":"850.72 Riset Penelitian Sastra Italia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '859.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '859.9',
            'Kesusastraan Rhaetia',
            NULL,
            '859.9 Kesusastraan Rhaetia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '859' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"},{"type":"note","text":"Karya komprehensif tentang sastra Rhaetia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 859.9 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Rhaetia 859.91, drama Rhaetia 859.92, fiksi Rhaetia 859.93, esai Rhaetia 859.94, pidato Rhaetia 859.95, surat-surat"},{"type":"note","text":"Rhaetia 859.96, humor dan satire Rhaetia 859.97, aneka ragam karya tulis Rhaetia 859.98."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Rhaetia; kelaskan di nomor 459.9."}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":2,"raw_title":"859.9 Kesusastraan Rhaetia"}]'::jsonb,
            2,
            'Karya komprehensif tentang sastra Rhaetia masuk ke kelas ini.
Tambahkan pada nomor dasar 859.9 notasi dari Tabel 3 .
Contoh: puisi Rhaetia 859.91, drama Rhaetia 859.92, fiksi Rhaetia 859.93, esai Rhaetia 859.94, pidato Rhaetia 859.95, surat-surat
Rhaetia 859.96, humor dan satire Rhaetia 859.97, aneka ragam karya tulis Rhaetia 859.98.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Rhaetia; kelaskan di nomor 459.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '859.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '859.92',
            'Kesusastraan Friulia',
            NULL,
            '859.92 Kesusastraan Friulia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '859.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"},{"type":"note","text":"Karya komprehensif tentang sastra Friulia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 859.92 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Friulia 859.921, drama Friulia 859.922, fiksi Friulia 859.923, esai Friulia 859.924, pidato Friulia 859.925, surat-surat Friulia"},{"type":"note","text":"859.926, humor dan satire Friulia 859.927, aneka ragam karya tulis Friulia 859.928."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Friulia; kelaskan di nomor 459.92."}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":3,"raw_title":"859.92 Kesusastraan Friulia"}]'::jsonb,
            3,
            'Karya komprehensif tentang sastra Friulia masuk ke kelas ini.
Tambahkan pada nomor dasar 859.92 notasi dari Tabel 3 .
Contoh: puisi Friulia 859.921, drama Friulia 859.922, fiksi Friulia 859.923, esai Friulia 859.924, pidato Friulia 859.925, surat-surat Friulia
859.926, humor dan satire Friulia 859.927, aneka ragam karya tulis Friulia 859.928.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Friulia; kelaskan di nomor 459.92.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '859.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '859.94',
            'Kesusastraan Ladin',
            NULL,
            '859.94 Kesusastraan Ladin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '859.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"},{"type":"note","text":"Karya komprehensif tentang sastra Ladin masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 859.94 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Ladin 859.941, drama Ladin 859.942, fiksi Ladin 859.943, esai Ladin 859.944, pidato Ladin 859.945, surat-surat Ladin"},{"type":"note","text":"859.946, humor dan satire Ladin 859.947, aneka ragam karya tulis Ladin 859.948."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Ladin; kelaskan di nomor 459.94."}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":3,"raw_title":"859.94 Kesusastraan Ladin"}]'::jsonb,
            3,
            'Karya komprehensif tentang sastra Ladin masuk ke kelas ini.
Tambahkan pada nomor dasar 859.94 notasi dari Tabel 3 .
Contoh: puisi Ladin 859.941, drama Ladin 859.942, fiksi Ladin 859.943, esai Ladin 859.944, pidato Ladin 859.945, surat-surat Ladin
859.946, humor dan satire Ladin 859.947, aneka ragam karya tulis Ladin 859.948.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Ladin; kelaskan di nomor 459.94.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '859.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '859.96',
            'Kesusastraan Romansch',
            NULL,
            '859.96 Kesusastraan Romansch',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '859.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"},{"type":"note","text":"Karya komprehensif tentang sastra Romansch masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 859.96 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Romansch 859.961, drama Romansch 859.962, fiksi Romansch 859.963, esai Romansch 859.964, pidato Romansch"},{"type":"note","text":"859.965, surat-surat Romansch 859.966, humor dan satire Romansch 859.967, aneka ragam karya tulis Romansch 859.968."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Romansch; kelaskan di nomor 459.96."}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":3,"raw_title":"859.96 Kesusastraan Romansch"}]'::jsonb,
            3,
            'Karya komprehensif tentang sastra Romansch masuk ke kelas ini.
Tambahkan pada nomor dasar 859.96 notasi dari Tabel 3 .
Contoh: puisi Romansch 859.961, drama Romansch 859.962, fiksi Romansch 859.963, esai Romansch 859.964, pidato Romansch
859.965, surat-surat Romansch 859.966, humor dan satire Romansch 859.967, aneka ragam karya tulis Romansch 859.968.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Romansch; kelaskan di nomor 459.96.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '859.982'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '859.982',
            'Kesusastraan Sardinia',
            NULL,
            '859.982 Kesusastraan Sardinia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '859.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"},{"type":"note","text":"Karya komprehensif tentang sastra Sardinia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 859.982 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Sardinia 859.9821, drama Sardinia 859.9822, fiksi Sardinia 859.9823, esai Sardinia 859.9824, pidato Sardinia 859.9825,"},{"type":"note","text":"surat-surat Sardinia 859.9826, humor dan satire Sardinia 859.9827, aneka ragam karya tulis Sardinia 859.9828."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Sardinia; kelaskan di nomor 459.982."}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":3,"raw_title":"859.982 Kesusastraan Sardinia"}]'::jsonb,
            3,
            'Karya komprehensif tentang sastra Sardinia masuk ke kelas ini.
Tambahkan pada nomor dasar 859.982 notasi dari Tabel 3 .
Contoh: puisi Sardinia 859.9821, drama Sardinia 859.9822, fiksi Sardinia 859.9823, esai Sardinia 859.9824, pidato Sardinia 859.9825,
surat-surat Sardinia 859.9826, humor dan satire Sardinia 859.9827, aneka ragam karya tulis Sardinia 859.9828.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Sardinia; kelaskan di nomor 459.982.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '859.984'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '859.984',
            'Kesusastraan Korsika',
            NULL,
            '859.984 Kesusastraan Korsika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '859.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsika"},{"type":"note","text":"Karya komprehensif tentang sastra Korsika masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 859.984 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Korsika 859.9841, drama Korsika 859.9842, fiksi Korsika 859.9843, esai Korsika 859.9844, pidato Korsika 859.9845,"},{"type":"note","text":"surat-surat Korsika 859.9846, humor dan satire Korsika 859.9847, aneka ragam karya tulis Korsika 859.9848."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Korsika; kelaskan di nomor 459.984."}]'::jsonb,
            '[{"file":"Kelas 850-859.pdf","page":4,"raw_title":"859.984 Kesusastraan Korsika"}]'::jsonb,
            4,
            'Karya komprehensif tentang sastra Korsika masuk ke kelas ini.
Tambahkan pada nomor dasar 859.984 notasi dari Tabel 3 .
Contoh: puisi Korsika 859.9841, drama Korsika 859.9842, fiksi Korsika 859.9843, esai Korsika 859.9844, pidato Korsika 859.9845,
surat-surat Korsika 859.9846, humor dan satire Korsika 859.9847, aneka ragam karya tulis Korsika 859.9848.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Korsika; kelaskan di nomor 459.984.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 850–859 (Kesusastraan Bahasa Italia, Rumania & Retoroman) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
