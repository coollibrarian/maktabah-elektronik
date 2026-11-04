-- ====================================================================
-- Maktabah Elektronik — DDC 840–849 (Kesusastraan Bahasa Prancis & Roman Terkait) (Bagian 05 dari 11)
-- Total Entri: 17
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '840'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '840',
            'Kesusastraan Prancis dan Kesusastraan Berbahasa Roman',
            NULL,
            '840 Kesusastraan Prancis dan Kesusastraan Berbahasa Roman',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"},{"type":"note","text":"Karya komprehensif tentang sastra Prancis masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Prancis; kelaskan di nomor 440."}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":1,"raw_title":"840 Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"}]'::jsonb,
            1,
            'Karya komprehensif tentang sastra Prancis masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Prancis; kelaskan di nomor 440.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '840.1 - 840.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '840.1 - 840.9',
            'Subdivisi Standar dari Kesusastraan Prancis',
            NULL,
            '840.1 - 840.9 Subdivisi Standar dari Kesusastraan Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":1,"raw_title":"840.1 - 840.9 Subdivisi Standar dari Kesusastraan Prancis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '840.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '840.3',
            'Kamus Sastra Prancis, Ensiklopedia Sastra Prancis, Konkordans Sastra Prancis',
            NULL,
            '840.3 Kamus Sastra Prancis, Ensiklopedia Sastra Prancis, Konkordans Sastra Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":1,"raw_title":"840.3 Kamus Sastra Prancis, Ensiklopedia Sastra Prancis, Konkordans Sastra Prancis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '840.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '840.5',
            'Terbitan Berseri Sastra Prancis, Terbitan Berkala Sastra Prancis',
            NULL,
            '840.5 Terbitan Berseri Sastra Prancis, Terbitan Berkala Sastra Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"},{"type":"note","text":"Majalah sastra Prancis, jurnal sastra Prancis, buletin sastra Prancis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":1,"raw_title":"840.5 Terbitan Berseri Sastra Prancis, Terbitan Berkala Sastra Prancis"}]'::jsonb,
            1,
            'Majalah sastra Prancis, jurnal sastra Prancis, buletin sastra Prancis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '840.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '840.7',
            'Pendidikan Sastra Prancis, Pelatihan Sastra Prancis',
            NULL,
            '840.7 Pendidikan Sastra Prancis, Pelatihan Sastra Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":1,"raw_title":"840.7 Pendidikan Sastra Prancis, Pelatihan Sastra Prancis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '840.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '840.9',
            'Sejarah Sastra Prancis',
            NULL,
            '840.9 Sejarah Sastra Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"},{"type":"note","text":"Bentuk Khusus dari Kesusastraan Prancis"}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":1,"raw_title":"840.9 Sejarah Sastra Prancis"}]'::jsonb,
            1,
            'Bentuk Khusus dari Kesusastraan Prancis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '841',
            'Puisi Prancis',
            NULL,
            '841 Puisi Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":2,"raw_title":"841 Puisi Prancis"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '842',
            'Drama Prancis, Sandiwara Prancis',
            NULL,
            '842 Drama Prancis, Sandiwara Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":2,"raw_title":"842 Drama Prancis, Sandiwara Prancis"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '843'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '843',
            'Fiksi Prancis, Prosa Prancis',
            NULL,
            '843 Fiksi Prancis, Prosa Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"},{"type":"note","text":"Novel Prancis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":2,"raw_title":"843 Fiksi Prancis, Prosa Prancis"}]'::jsonb,
            2,
            'Novel Prancis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '844'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '844',
            'Esai Prancis',
            NULL,
            '844 Esai Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":2,"raw_title":"844 Esai Prancis"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '845'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '845',
            'Pidato Prancis, Wacana Prancis',
            NULL,
            '845 Pidato Prancis, Wacana Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":2,"raw_title":"845 Pidato Prancis, Wacana Prancis"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '846'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '846',
            'Surat-surat Prancis',
            NULL,
            '846 Surat-surat Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":2,"raw_title":"846 Surat-surat Prancis"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '847'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '847',
            'Humor dan Satire Prancis',
            NULL,
            '847 Humor dan Satire Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":2,"raw_title":"847 Humor dan Satire Prancis"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '848'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '848',
            'Aneka Ragam Karya Tulis Prancis',
            NULL,
            '848 Aneka Ragam Karya Tulis Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":2,"raw_title":"848 Aneka Ragam Karya Tulis Prancis"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '849'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '849',
            'Kesusastraan Oksitan, Franco-Provencal, Langue D''oc',
            NULL,
            '849 Kesusastraan Oksitan, Franco-Provencal, Langue D''oc',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"},{"type":"note","text":"Karya komprehensif tentang sastra Oksitan, Fanco-Provencal, Langue D''oc masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 849 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Oksitan dan Fanco-Provencal 849.1, drama Oksitan dan Fanco-Provencal 849.2, fiksi Oksitan dan Fanco-Provencal"},{"type":"note","text":"849.3, esai Oksitan dan Fanco-Provencal 849.4, pidato Oksitan dan Fanco-Provencal 849.5, surat-surat Oksitan dan Fanco-Provencal"},{"type":"note","text":"849.6, humor dan satire Oksitan dan Fanco-Provencal 849.7, aneka ragam karya tulis Oksitan dan Fanco-Provencal 849.8."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Oksitan, Fanco-Provencal, Langue D''oc; kelaskan di nomor"},{"type":"note","text":"449."}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":2,"raw_title":"849 Kesusastraan Oksitan, Franco-Provencal, Langue D''oc"}]'::jsonb,
            2,
            'Karya komprehensif tentang sastra Oksitan, Fanco-Provencal, Langue D''oc masuk ke kelas ini.
Tambahkan pada nomor dasar 849 notasi dari Tabel 3 .
Contoh: puisi Oksitan dan Fanco-Provencal 849.1, drama Oksitan dan Fanco-Provencal 849.2, fiksi Oksitan dan Fanco-Provencal
849.3, esai Oksitan dan Fanco-Provencal 849.4, pidato Oksitan dan Fanco-Provencal 849.5, surat-surat Oksitan dan Fanco-Provencal
849.6, humor dan satire Oksitan dan Fanco-Provencal 849.7, aneka ragam karya tulis Oksitan dan Fanco-Provencal 849.8.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Oksitan, Fanco-Provencal, Langue D''oc; kelaskan di nomor
449.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '840.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '840.72',
            'Riset Penelitian Sastra Prancis',
            NULL,
            '840.72 Riset Penelitian Sastra Prancis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '840.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":1,"raw_title":"840.72 Riset Penelitian Sastra Prancis"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '849.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '849.9',
            'Kesusastraan Katalan',
            NULL,
            '849.9 Kesusastraan Katalan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '849' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Prancis dan Kesusastraan Berbahasa Roman"},{"type":"note","text":"Karya komprehensif tentang sastra Katalan masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 849.9 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Katalan 849.91, drama Katalan 849.92, fiksi Katalan 849.93, esai Katalan 849.94, pidato Katalan 849.95, surat-surat"},{"type":"note","text":"Katalan 849.96, humor dan satire Katalan 849.97, aneka ragam karya tulis Katalan 849.98."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Katalan; kelaskan di nomor 449.9."}]'::jsonb,
            '[{"file":"Kelas 840-849.pdf","page":2,"raw_title":"849.9 Kesusastraan Katalan"}]'::jsonb,
            2,
            'Karya komprehensif tentang sastra Katalan masuk ke kelas ini.
Tambahkan pada nomor dasar 849.9 notasi dari Tabel 3 .
Contoh: puisi Katalan 849.91, drama Katalan 849.92, fiksi Katalan 849.93, esai Katalan 849.94, pidato Katalan 849.95, surat-surat
Katalan 849.96, humor dan satire Katalan 849.97, aneka ragam karya tulis Katalan 849.98.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Katalan; kelaskan di nomor 449.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 840–849 (Kesusastraan Bahasa Prancis & Roman Terkait) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
