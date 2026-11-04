-- ====================================================================
-- Maktabah Elektronik — DDC 860–869 (Kesusastraan Bahasa Spanyol & Portugis) (Bagian 07 dari 11)
-- Total Entri: 34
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '860'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '860',
            'Kesusastraan Spanyol, Portugis, dan Galisia',
            NULL,
            '860 Kesusastraan Spanyol, Portugis, dan Galisia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"},{"type":"note","text":"Karya komprehensif tentang sastra Spanyol masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Spanyol; kelaskan di nomor 460."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang sastra Portugis; kelaskan di nomor 869."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang sastra Galisia; kelaskan di nomor 869.9."}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":1,"raw_title":"860 Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            1,
            'Karya komprehensif tentang sastra Spanyol masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Spanyol; kelaskan di nomor 460.
Jangan digunakan untuk karya komprehensif tentang sastra Portugis; kelaskan di nomor 869.
Jangan digunakan untuk karya komprehensif tentang sastra Galisia; kelaskan di nomor 869.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '860.1 - 860.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '860.1 - 860.9',
            'Subdivisi Standar dari Kesusastraan Spanyol',
            NULL,
            '860.1 - 860.9 Subdivisi Standar dari Kesusastraan Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":1,"raw_title":"860.1 - 860.9 Subdivisi Standar dari Kesusastraan Spanyol"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '860.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '860.3',
            'Kamus Sastra Spanyol, Ensiklopedia Sastra Spanyol, Konkordans Sastra Spanyol',
            NULL,
            '860.3 Kamus Sastra Spanyol, Ensiklopedia Sastra Spanyol, Konkordans Sastra Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":1,"raw_title":"860.3 Kamus Sastra Spanyol, Ensiklopedia Sastra Spanyol, Konkordans Sastra Spanyol"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '860.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '860.5',
            'Terbitan Berseri Sastra Spanyol, Terbitan Berkala Sastra Spanyol',
            NULL,
            '860.5 Terbitan Berseri Sastra Spanyol, Terbitan Berkala Sastra Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"},{"type":"note","text":"Majalah sastra Spanyol, jurnal sastra Spanyol, buletin sastra Spanyol masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":1,"raw_title":"860.5 Terbitan Berseri Sastra Spanyol, Terbitan Berkala Sastra Spanyol"}]'::jsonb,
            1,
            'Majalah sastra Spanyol, jurnal sastra Spanyol, buletin sastra Spanyol masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '860.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '860.7',
            'Pendidikan Sastra Spanyol, Pelatihan Sastra Spanyol',
            NULL,
            '860.7 Pendidikan Sastra Spanyol, Pelatihan Sastra Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":1,"raw_title":"860.7 Pendidikan Sastra Spanyol, Pelatihan Sastra Spanyol"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '860.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '860.9',
            'Sejarah Sastra Spanyol',
            NULL,
            '860.9 Sejarah Sastra Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"},{"type":"note","text":"Bentuk Khusus dari Kesusastraan Spanyol"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":1,"raw_title":"860.9 Sejarah Sastra Spanyol"}]'::jsonb,
            1,
            'Bentuk Khusus dari Kesusastraan Spanyol'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '861'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '861',
            'Puisi Spanyol',
            NULL,
            '861 Puisi Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":2,"raw_title":"861 Puisi Spanyol"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '862'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '862',
            'Drama Spanyol, Sandiwara Spanyol',
            NULL,
            '862 Drama Spanyol, Sandiwara Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":2,"raw_title":"862 Drama Spanyol, Sandiwara Spanyol"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '863'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '863',
            'Fiksi Spanyol, Prosa Spanyol',
            NULL,
            '863 Fiksi Spanyol, Prosa Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"},{"type":"note","text":"Novel Spanyol masuk ke kelas ini."},{"type":"example","text":"Contoh: Don Quixote."}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":2,"raw_title":"863 Fiksi Spanyol, Prosa Spanyol"}]'::jsonb,
            2,
            'Novel Spanyol masuk ke kelas ini.
Contoh: Don Quixote.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '864'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '864',
            'Esai Spanyol',
            NULL,
            '864 Esai Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":2,"raw_title":"864 Esai Spanyol"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '865'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '865',
            'Pidato Spanyol, Wacana Spanyol',
            NULL,
            '865 Pidato Spanyol, Wacana Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":2,"raw_title":"865 Pidato Spanyol, Wacana Spanyol"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '866'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '866',
            'Surat-surat Spanyol',
            NULL,
            '866 Surat-surat Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":2,"raw_title":"866 Surat-surat Spanyol"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '867'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '867',
            'Humor dan Satire Spanyol',
            NULL,
            '867 Humor dan Satire Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":2,"raw_title":"867 Humor dan Satire Spanyol"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '868'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '868',
            'Aneka Ragam Karya Tulis Spanyol',
            NULL,
            '868 Aneka Ragam Karya Tulis Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":2,"raw_title":"868 Aneka Ragam Karya Tulis Spanyol"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869',
            'Kesusastraan Portugis, Kesusastraan Portugal',
            NULL,
            '869 Kesusastraan Portugis, Kesusastraan Portugal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"},{"type":"note","text":"Karya komprehensif tentang sastra Portugis, karya komprehensif tentang sastra Portugal masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Portugis dan karya komprehensif tentang bahasa dan sastra"},{"type":"note","text":"Portugas; kelaskan di nomor 469."}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":2,"raw_title":"869 Kesusastraan Portugis, Kesusastraan Portugal"}]'::jsonb,
            2,
            'Karya komprehensif tentang sastra Portugis, karya komprehensif tentang sastra Portugal masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Portugis dan karya komprehensif tentang bahasa dan sastra
Portugas; kelaskan di nomor 469.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '860.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '860.72',
            'Riset Penelitian Sastra Spanyol',
            NULL,
            '860.72 Riset Penelitian Sastra Spanyol',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '860.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":1,"raw_title":"860.72 Riset Penelitian Sastra Spanyol"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.1',
            'Puisi Portugis',
            NULL,
            '869.1 Puisi Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":3,"raw_title":"869.1 Puisi Portugis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.01 - 869.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.01 - 869.09',
            'Subdivisi Standar dari Kesusastraan Portugis',
            NULL,
            '869.01 - 869.09 Subdivisi Standar dari Kesusastraan Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":3,"raw_title":"869.01 - 869.09 Subdivisi Standar dari Kesusastraan Portugis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.2',
            'Drama Portugis, Sandiwara Portugis',
            NULL,
            '869.2 Drama Portugis, Sandiwara Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":3,"raw_title":"869.2 Drama Portugis, Sandiwara Portugis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.03',
            'Kamus Sastra Portugis, Ensiklopedia Sastra Portugis, Konkordans Sastra Portugis',
            NULL,
            '869.03 Kamus Sastra Portugis, Ensiklopedia Sastra Portugis, Konkordans Sastra Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":3,"raw_title":"869.03 Kamus Sastra Portugis, Ensiklopedia Sastra Portugis, Konkordans Sastra Portugis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.3',
            'Fiksi Portugis, Prosa Portugis',
            NULL,
            '869.3 Fiksi Portugis, Prosa Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"},{"type":"note","text":"Novel Portugis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":3,"raw_title":"869.3 Fiksi Portugis, Prosa Portugis"}]'::jsonb,
            3,
            'Novel Portugis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.4',
            'Esai Portugis',
            NULL,
            '869.4 Esai Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":3,"raw_title":"869.4 Esai Portugis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.05',
            'Terbitan Berseri Sastra Portugis, Terbitan Berkala Sastra Portugis',
            NULL,
            '869.05 Terbitan Berseri Sastra Portugis, Terbitan Berkala Sastra Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"},{"type":"note","text":"Majalah sastra Portugis, jurnal sastra Portugis, buletin sastra Portugis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":3,"raw_title":"869.05 Terbitan Berseri Sastra Portugis, Terbitan Berkala Sastra Portugis"}]'::jsonb,
            3,
            'Majalah sastra Portugis, jurnal sastra Portugis, buletin sastra Portugis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.5',
            'Pidato Portugis, Wacana Portugis',
            NULL,
            '869.5 Pidato Portugis, Wacana Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":3,"raw_title":"869.5 Pidato Portugis, Wacana Portugis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.6',
            'Surat-surat Portugis',
            NULL,
            '869.6 Surat-surat Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":3,"raw_title":"869.6 Surat-surat Portugis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.07',
            'Pendidikan Sastra Portugis',
            NULL,
            '869.07 Pendidikan Sastra Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":3,"raw_title":"869.07 Pendidikan Sastra Portugis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.7',
            'Humor dan Satire Portugis',
            NULL,
            '869.7 Humor dan Satire Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":4,"raw_title":"869.7 Humor dan Satire Portugis"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.8',
            'Aneka Ragam Karya Tulis Portugis',
            NULL,
            '869.8 Aneka Ragam Karya Tulis Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":4,"raw_title":"869.8 Aneka Ragam Karya Tulis Portugis"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.09',
            'Sejarah Sastra Portugis',
            NULL,
            '869.09 Sejarah Sastra Portugis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"},{"type":"note","text":"Bentuk Khusus dari Kesusastraan Portugis"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":3,"raw_title":"869.09 Sejarah Sastra Portugis"}]'::jsonb,
            3,
            'Bentuk Khusus dari Kesusastraan Portugis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.9',
            'Kesusastraan Galisia, Kesusastraan Gallega',
            NULL,
            '869.9 Kesusastraan Galisia, Kesusastraan Gallega',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"},{"type":"note","text":"Karya komprehensif tentang sastra Galisia dan Gallega masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 869.9 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Galisia dan Gallega 869.91, drama Galisia dan Gallega 869.92, fiksi Galisia dan Gallega 869.93, esai Galisia dan Gallega"},{"type":"note","text":"869.94, pidato Galisia dan Gallega 869.95, surat-surat Galisia dan Gallega 869.96, humor dan satire Galisia dan Gallega 869.97, aneka"},{"type":"note","text":"ragam karya tulis Galisia dan Gallega 869.98."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Galisia dan Gallega; kelaskan di nomor 469.9."}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":4,"raw_title":"869.9 Kesusastraan Galisia, Kesusastraan Gallega"}]'::jsonb,
            4,
            'Karya komprehensif tentang sastra Galisia dan Gallega masuk ke kelas ini.
Tambahkan pada nomor dasar 869.9 notasi dari Tabel 3 .
Contoh: puisi Galisia dan Gallega 869.91, drama Galisia dan Gallega 869.92, fiksi Galisia dan Gallega 869.93, esai Galisia dan Gallega
869.94, pidato Galisia dan Gallega 869.95, surat-surat Galisia dan Gallega 869.96, humor dan satire Galisia dan Gallega 869.97, aneka
ragam karya tulis Galisia dan Gallega 869.98.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Galisia dan Gallega; kelaskan di nomor 469.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.072',
            'Riset Penelitian Sastra Portugis',
            NULL,
            '869.072 Riset Penelitian Sastra Portugis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":3,"raw_title":"869.072 Riset Penelitian Sastra Portugis"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.992'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.992',
            'Sastra Hispanik Amerika Utara',
            NULL,
            '869.992 Sastra Hispanik Amerika Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"},{"type":"note","text":"Kesusastraan Portugis"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":2,"raw_title":"869.992 Sastra Hispanik Amerika Utara"}]'::jsonb,
            2,
            'Kesusastraan Portugis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.8991'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.8991',
            'Sastra Portugal Portugis',
            NULL,
            '869.8991 Sastra Portugal Portugis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":4,"raw_title":"869.8991 Sastra Portugal Portugis"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '869.8992'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '869.8992',
            'Sastra Brazilia Portugis',
            NULL,
            '869.8992 Sastra Brazilia Portugis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '869.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Spanyol, Portugis, dan Galisia"},{"type":"note","text":"Kesusastraan Galisia"}]'::jsonb,
            '[{"file":"Kelas 860-869.pdf","page":4,"raw_title":"869.8992 Sastra Brazilia Portugis"}]'::jsonb,
            4,
            'Kesusastraan Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 860–869 (Kesusastraan Bahasa Spanyol & Portugis) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
