-- ====================================================================
-- Maktabah Elektronik — DDC 621.4–621.9 (Teknik Mesin, Termal, Pabrikasi & Perkakas) (Bagian 12 dari 24)
-- Total Entri: 55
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.4',
            'Alat Penggerak Utama dan Teknik Panas',
            NULL,
            '621.4 Alat Penggerak Utama dan Teknik Panas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"alat penggerak utama dan teknik panas atau alat penggerak utama saja masuk ke kelas ini"},{"type":"note","text":"Begitu juga mesin dan permesinan, sistem pendorong"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik panas; kelaskan di nomor 621.402"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik mesin; kelaskan di 621.8"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":17,"raw_title":"621.4 Alat Penggerak Utama dan Teknik Panas"}]'::jsonb,
            17,
            'alat penggerak utama dan teknik panas atau alat penggerak utama saja masuk ke kelas ini
Begitu juga mesin dan permesinan, sistem pendorong
Jangan digunakan untuk teknik panas; kelaskan di nomor 621.402
Jangan digunakan untuk teknik mesin; kelaskan di 621.8'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.8',
            'Teknik Mesin',
            NULL,
            '621.8 Teknik Mesin',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":20,"raw_title":"621.8 Teknik Mesin"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.9',
            'Perkakas, Alat-alat',
            NULL,
            '621.9 Perkakas, Alat-alat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pembuatan peralatan masuk ke kelas ini"},{"type":"note","text":"Begitu juga alat perakit"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":22,"raw_title":"621.9 Perkakas, Alat-alat"}]'::jsonb,
            22,
            'pembuatan peralatan masuk ke kelas ini
Begitu juga alat perakit'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.51',
            'Teknologi Pneumatik',
            NULL,
            '621.51 Teknologi Pneumatik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknologi pemampat udara, kompresor udara masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":19,"raw_title":"621.51 Teknologi Pneumatik"}]'::jsonb,
            19,
            'teknologi pemampat udara, kompresor udara masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.55',
            'Teknologi Vakum',
            NULL,
            '621.55 Teknologi Vakum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pompa vakum masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":20,"raw_title":"621.55 Teknologi Vakum"}]'::jsonb,
            20,
            'pompa vakum masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.56',
            'Teknologi Suhu Rendah',
            NULL,
            '621.56 Teknologi Suhu Rendah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"mesin pendingin masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":20,"raw_title":"621.56 Teknologi Suhu Rendah"}]'::jsonb,
            20,
            'mesin pendingin masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.57',
            'Pembeku dan Lemari Es',
            NULL,
            '621.57 Pembeku dan Lemari Es',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"kulkas masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":20,"raw_title":"621.57 Pembeku dan Lemari Es"}]'::jsonb,
            20,
            'kulkas masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.58',
            'Pabrik Es, Teknologi Pembuatan Es',
            NULL,
            '621.58 Pabrik Es, Teknologi Pembuatan Es',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":20,"raw_title":"621.58 Pabrik Es, Teknologi Pembuatan Es"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.59'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.59',
            'Teknologi Kriogenika',
            NULL,
            '621.59 Teknologi Kriogenika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Kriogenika: cabang ilmu fisika yang mempelajari sifat zat pada suhu yang sangat rendah"},{"type":"note","text":"Teknologi Peniup, Teknologi Kipas, Teknologi Pompa"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":20,"raw_title":"621.59 Teknologi Kriogenika"}]'::jsonb,
            20,
            'Kriogenika: cabang ilmu fisika yang mempelajari sifat zat pada suhu yang sangat rendah
Teknologi Peniup, Teknologi Kipas, Teknologi Pompa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.61',
            'Teknologi Alat Peniup dan Kipas',
            NULL,
            '621.61 Teknologi Alat Peniup dan Kipas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"alat tiup putar, alat tiup sentrifugal, kipas putar, kipas sentrifugal masuk ke kelas ini"},{"type":"note","text":"Begitu juga kipas angin"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":20,"raw_title":"621.61 Teknologi Alat Peniup dan Kipas"}]'::jsonb,
            20,
            'alat tiup putar, alat tiup sentrifugal, kipas putar, kipas sentrifugal masuk ke kelas ini
Begitu juga kipas angin'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.64',
            'Teknologi Pompa',
            NULL,
            '621.64 Teknologi Pompa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pompa tangan, pompa maju-mundur, pompa berputar, pompa sentrifugal, pompa pneumatik, pompa jet masuk ke kelas ini"},{"type":"note","text":"Teknik Mesin"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":20,"raw_title":"621.64 Teknologi Pompa"}]'::jsonb,
            20,
            'pompa tangan, pompa maju-mundur, pompa berputar, pompa sentrifugal, pompa pneumatik, pompa jet masuk ke kelas ini
Teknik Mesin'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.4001 - 621.4009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.4001 - 621.4009',
            'Subdivisi Standar dari Alat Penggerak Utama dan Teknik Panas ( Tabel 1 )',
            NULL,
            '621.4001 - 621.4009 Subdivisi Standar dari Alat Penggerak Utama dan Teknik Panas ( Tabel 1 )',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":17,"raw_title":"621.4001 - 621.4009 Subdivisi Standar dari Alat Penggerak Utama dan Teknik Panas ( Tabel 1 )"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.42',
            'Mesin Penggerak dan Motor Udara',
            NULL,
            '621.42 Mesin Penggerak dan Motor Udara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":18,"raw_title":"621.42 Mesin Penggerak dan Motor Udara"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.43',
            'Mesin Pembakaran Internal, Mesin Pembakaran Dalam',
            NULL,
            '621.43 Mesin Pembakaran Internal, Mesin Pembakaran Dalam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":18,"raw_title":"621.43 Mesin Pembakaran Internal, Mesin Pembakaran Dalam"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.44',
            'Teknik Geothermal',
            NULL,
            '621.44 Teknik Geothermal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Geothermal: energi panas bumi"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":19,"raw_title":"621.44 Teknik Geothermal"}]'::jsonb,
            19,
            'Geothermal: energi panas bumi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.45',
            'Mesin Bertenaga Angin',
            NULL,
            '621.45 Mesin Bertenaga Angin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":19,"raw_title":"621.45 Mesin Bertenaga Angin"},{"file":"Kelas 620-629.pdf","page":19,"raw_title":"621.45 Kincir Angin"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.46',
            'Motor Listrik',
            NULL,
            '621.46 Motor Listrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":19,"raw_title":"621.46 Motor Listrik"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.47',
            'Teknik Energi Matahari, Teknik Energi Surya',
            NULL,
            '621.47 Teknik Energi Matahari, Teknik Energi Surya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pengumpul tenaga matahari, mesin bertenaga matahari/mesin tenaga surya, tungku pembakar masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":19,"raw_title":"621.47 Teknik Energi Matahari, Teknik Energi Surya"}]'::jsonb,
            19,
            'pengumpul tenaga matahari, mesin bertenaga matahari/mesin tenaga surya, tungku pembakar masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.48',
            'Teknik Nuklir, Teknologi Nuklir',
            NULL,
            '621.48 Teknik Nuklir, Teknologi Nuklir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"fisi nuklir, fusi nuklir, tenaga nuklir masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":19,"raw_title":"621.48 Teknik Nuklir, Teknologi Nuklir"}]'::jsonb,
            19,
            'fisi nuklir, fusi nuklir, tenaga nuklir masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.81',
            'Topik Umum tentang Teknik Mesin',
            NULL,
            '621.81 Topik Umum tentang Teknik Mesin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"prinsip-prinsip fisik mesin, alat kontrol tenaga dan kecepatan, desain mesin, pemeliharaan mesin, perbaikan mesin masuk ke kelas ini"},{"type":"note","text":"Begitu juga machine balancing"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":21,"raw_title":"621.81 Topik Umum tentang Teknik Mesin"}]'::jsonb,
            21,
            'prinsip-prinsip fisik mesin, alat kontrol tenaga dan kecepatan, desain mesin, pemeliharaan mesin, perbaikan mesin masuk ke kelas ini
Begitu juga machine balancing'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.82',
            'Bagian-bagian Mesin, Suku Cadang Mesin',
            NULL,
            '621.82 Bagian-bagian Mesin, Suku Cadang Mesin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"sumbu, as roda, per/pegas, kopling, batang penghubung, bak mesin, tuas pembalik arah, shaft masuk ke kelas ini"},{"type":"note","text":"Begitu juga rotor, roller"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":21,"raw_title":"621.82 Bagian-bagian Mesin, Suku Cadang Mesin"}]'::jsonb,
            21,
            'sumbu, as roda, per/pegas, kopling, batang penghubung, bak mesin, tuas pembalik arah, shaft masuk ke kelas ini
Begitu juga rotor, roller'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.83',
            'Gir, Roda Gigi',
            NULL,
            '621.83 Gir, Roda Gigi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"roda bergerigi yang bergerak ke satu arah, kem masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":21,"raw_title":"621.83 Gir, Roda Gigi"}]'::jsonb,
            21,
            'roda bergerigi yang bergerak ke satu arah, kem masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.84',
            'Katup dan Seher',
            NULL,
            '621.84 Katup dan Seher',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"cocks, faucets, taps masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":21,"raw_title":"621.84 Katup dan Seher"}]'::jsonb,
            21,
            'cocks, faucets, taps masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.85',
            'Sistem Transmisi Tenaga',
            NULL,
            '621.85 Sistem Transmisi Tenaga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"transmisi dengan ban sabuk, transmisi dengan tali, transmisi dengan kawat, transmisi dengan rantai masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":21,"raw_title":"621.85 Sistem Transmisi Tenaga"}]'::jsonb,
            21,
            'transmisi dengan ban sabuk, transmisi dengan tali, transmisi dengan kawat, transmisi dengan rantai masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.86',
            'Perlengkapan untuk Menangani Material dan Bahan-bahan Teknik Mesin',
            NULL,
            '621.86 Perlengkapan untuk Menangani Material dan Bahan-bahan Teknik Mesin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":21,"raw_title":"621.86 Perlengkapan untuk Menangani Material dan Bahan-bahan Teknik Mesin"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.87',
            'Mesin Derek, Elevator, Lift',
            NULL,
            '621.87 Mesin Derek, Elevator, Lift',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"derek masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":22,"raw_title":"621.87 Mesin Derek, Elevator, Lift"}]'::jsonb,
            22,
            'derek masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.88',
            'Pengunci, Pengikat',
            NULL,
            '621.88 Pengunci, Pengikat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"baut, sekrup, pasak, paku, penarik/penyumbat, alat penyegel masuk ke kelas ini"},{"type":"note","text":"Begitu juga selot, mur, pin, jepit"},{"type":"exclusion_note","text":"Jangan digunakan untuk alat pengunci atau alat pengikat; kelaskan di nomor 621.97"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":22,"raw_title":"621.88 Pengunci, Pengikat"}]'::jsonb,
            22,
            'baut, sekrup, pasak, paku, penarik/penyumbat, alat penyegel masuk ke kelas ini
Begitu juga selot, mur, pin, jepit
Jangan digunakan untuk alat pengunci atau alat pengikat; kelaskan di nomor 621.97'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.89',
            'Lubrikasi, Pergeseran dan Penyisihan',
            NULL,
            '621.89 Lubrikasi, Pergeseran dan Penyisihan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pelumas, pelumasan, pelicin masuk ke kelas ini"},{"type":"note","text":"Begitu juga bantalan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":22,"raw_title":"621.89 Lubrikasi, Pergeseran dan Penyisihan"}]'::jsonb,
            22,
            'pelumas, pelumasan, pelicin masuk ke kelas ini
Begitu juga bantalan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.91',
            'Alat Pengetam dan Penggiling',
            NULL,
            '621.91 Alat Pengetam dan Penggiling',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"alat penghalus kayu, penyerut kayu, mesin pembuat selot masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":22,"raw_title":"621.91 Alat Pengetam dan Penggiling"}]'::jsonb,
            22,
            'alat penghalus kayu, penyerut kayu, mesin pembuat selot masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.92',
            'Alat Pengampelas dan Pengasah',
            NULL,
            '621.92 Alat Pengampelas dan Pengasah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"penghalus, alat pemoles/pengilap, batu asah/batu gosok, batu gerinda masuk ke kelas ini"},{"type":"note","text":"Begitu juga ampelas, alat gerinda"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":23,"raw_title":"621.92 Alat Pengampelas dan Pengasah"}]'::jsonb,
            23,
            'penghalus, alat pemoles/pengilap, batu asah/batu gosok, batu gerinda masuk ke kelas ini
Begitu juga ampelas, alat gerinda'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.93',
            'Alat Pemotong, Alat Pembongkar, Alat Penggergaji',
            NULL,
            '621.93 Alat Pemotong, Alat Pembongkar, Alat Penggergaji',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"kapak, linggis, gergaji, gunting besar, gunting, pengiris, pisau, trimmers masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":23,"raw_title":"621.93 Alat Pemotong, Alat Pembongkar, Alat Penggergaji"}]'::jsonb,
            23,
            'kapak, linggis, gergaji, gunting besar, gunting, pengiris, pisau, trimmers masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.94',
            'Alat Pemutar',
            NULL,
            '621.94 Alat Pemutar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"mesin bubut, pipa pemutar masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":23,"raw_title":"621.94 Alat Pemutar"}]'::jsonb,
            23,
            'mesin bubut, pipa pemutar masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.95',
            'Alat Pembuat Lubang dan Alat Penyadap',
            NULL,
            '621.95 Alat Pembuat Lubang dan Alat Penyadap',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"alat pembor, alat pelubang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":23,"raw_title":"621.95 Alat Pembuat Lubang dan Alat Penyadap"}]'::jsonb,
            23,
            'alat pembor, alat pelubang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.96',
            'Alat Pemukul',
            NULL,
            '621.96 Alat Pemukul',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":23,"raw_title":"621.96 Alat Pemukul"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.97',
            'Alat Pengunci dan Alat Pengikat',
            NULL,
            '621.97 Alat Pengunci dan Alat Pengikat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"alat pemutar sekrup/obeng, pemuntir, palu/martil/godam, solder/alat penyolder, las/alat pengelas, alat penancap paku masuk ke kelas"},{"type":"note","text":"ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":23,"raw_title":"621.97 Alat Pengunci dan Alat Pengikat"}]'::jsonb,
            23,
            'alat pemutar sekrup/obeng, pemuntir, palu/martil/godam, solder/alat penyolder, las/alat pengelas, alat penancap paku masuk ke kelas
ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.98',
            'Alat Pemeras dan Alat Pembentuk',
            NULL,
            '621.98 Alat Pemeras dan Alat Pembentuk',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"alat pembengkok, alat pelurus, alat penggembur, alat pembuat cap, mesin press masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":23,"raw_title":"621.98 Alat Pemeras dan Alat Pembentuk"}]'::jsonb,
            23,
            'alat pembengkok, alat pelurus, alat penggembur, alat pembuat cap, mesin press masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.99',
            'Perkakas lain dan Perlengkapan Lain',
            NULL,
            '621.99 Perkakas lain dan Perlengkapan Lain',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"alat pemandu, alat pengapit, perkakas keamanan masuk ke kelas ini"},{"type":"note","text":"Begitu juga alat pencengkeram, alat penjepit, alat penjaga, alat pencuci, perisai/tameng, alat pemegang"},{"type":"note","text":"Penambangan dan Teknik Pertambangan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":23,"raw_title":"621.99 Perkakas lain dan Perlengkapan Lain"}]'::jsonb,
            23,
            'alat pemandu, alat pengapit, perkakas keamanan masuk ke kelas ini
Begitu juga alat pencengkeram, alat penjepit, alat penjaga, alat pencuci, perisai/tameng, alat pemegang
Penambangan dan Teknik Pertambangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.402'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.402',
            'Teknik Panas, Tenaga Panas, Teknologi Thermal',
            NULL,
            '621.402 Teknik Panas, Tenaga Panas, Teknologi Thermal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":18,"raw_title":"621.402 Teknik Panas, Tenaga Panas, Teknologi Thermal"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.406'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.406',
            'Turbin, Mesin Turbo',
            NULL,
            '621.406 Turbin, Mesin Turbo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":18,"raw_title":"621.406 Turbin, Mesin Turbo"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.433',
            'Turbin Udara dan Mesin Tanpa Piston',
            NULL,
            '621.433 Turbin Udara dan Mesin Tanpa Piston',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":18,"raw_title":"621.433 Turbin Udara dan Mesin Tanpa Piston"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.434'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.434',
            'Mesin Pengapian Busi',
            NULL,
            '621.434 Mesin Pengapian Busi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"busi masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":18,"raw_title":"621.434 Mesin Pengapian Busi"}]'::jsonb,
            18,
            'busi masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.436'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.436',
            'Mesin Diesel dan Semidiesel',
            NULL,
            '621.436 Mesin Diesel dan Semidiesel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"mesin pengapian kompresi masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":18,"raw_title":"621.436 Mesin Diesel dan Semidiesel"}]'::jsonb,
            18,
            'mesin pengapian kompresi masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.437'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.437',
            'Bagian-bagian dari Mesin Pembakaran Internal',
            NULL,
            '621.437 Bagian-bagian dari Mesin Pembakaran Internal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karburator, tuas penggerak, silinder, piston, valve/katup masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":19,"raw_title":"621.437 Bagian-bagian dari Mesin Pembakaran Internal"}]'::jsonb,
            19,
            'karburator, tuas penggerak, silinder, piston, valve/katup masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.483'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.483',
            'Reaktor Nuklir',
            NULL,
            '621.483 Reaktor Nuklir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.48' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang reaktor fisi dan fusi masuk ke kelas ini"},{"type":"note","text":"Begitu juga teknologi radioaktif isotop, sampah nuklir, termonuklir, tokamaks"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":19,"raw_title":"621.483 Reaktor Nuklir"}]'::jsonb,
            19,
            'karya komprehensif tentang reaktor fisi dan fusi masuk ke kelas ini
Begitu juga teknologi radioaktif isotop, sampah nuklir, termonuklir, tokamaks'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.485'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.485',
            'Mesin Pendorong Bertenaga Nuklir',
            NULL,
            '621.485 Mesin Pendorong Bertenaga Nuklir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.48' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknologi Pneumatik, Teknologi Vakum, Teknologi Suhu Rendah"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":19,"raw_title":"621.485 Mesin Pendorong Bertenaga Nuklir"}]'::jsonb,
            19,
            'Teknologi Pneumatik, Teknologi Vakum, Teknologi Suhu Rendah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.862'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.862',
            'Peralatan Pengangkat',
            NULL,
            '621.862 Peralatan Pengangkat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"rantai pengangkat, fork lift, katrol, alat penggulung, mesin derek, mesin pengerek masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":21,"raw_title":"621.862 Peralatan Pengangkat"}]'::jsonb,
            21,
            'rantai pengangkat, fork lift, katrol, alat penggulung, mesin derek, mesin pengerek masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.865'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.865',
            'Mesin Penggali',
            NULL,
            '621.865 Mesin Penggali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"mesin penyekop, sekop masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":21,"raw_title":"621.865 Mesin Penggali"}]'::jsonb,
            21,
            'mesin penyekop, sekop masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.867'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.867',
            'Peralatan Pemindah',
            NULL,
            '621.867 Peralatan Pemindah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":21,"raw_title":"621.867 Peralatan Pemindah"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.868'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.868',
            'Mesin Pemindah Orang',
            NULL,
            '621.868 Mesin Pemindah Orang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"lift kursi, penarik ski masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":22,"raw_title":"621.868 Mesin Pemindah Orang"}]'::jsonb,
            22,
            'lift kursi, penarik ski masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.4021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.4021',
            'Teknik Termodinamik, Teknik Termodinamika',
            NULL,
            '621.4021 Teknik Termodinamik, Teknik Termodinamika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.402' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":18,"raw_title":"621.4021 Teknik Termodinamik, Teknik Termodinamika"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.4352'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.4352',
            'Mesin Jet',
            NULL,
            '621.4352 Mesin Jet',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"turbojet masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":18,"raw_title":"621.4352 Mesin Jet"}]'::jsonb,
            18,
            'turbojet masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.4356'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.4356',
            'Mesin Roket',
            NULL,
            '621.4356 Mesin Roket',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya interdisipliner tentang roket dan peroketan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":18,"raw_title":"621.4356 Mesin Roket"}]'::jsonb,
            18,
            'karya interdisipliner tentang roket dan peroketan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.8672'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.8672',
            'Teknik Perpipaan, Teknik Pipa',
            NULL,
            '621.8672 Teknik Perpipaan, Teknik Pipa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.867' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang perpipaan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":22,"raw_title":"621.8672 Teknik Perpipaan, Teknik Pipa"}]'::jsonb,
            22,
            'karya komprehensif tentang perpipaan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.8675'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.8675',
            'Ban Berjalan',
            NULL,
            '621.8675 Ban Berjalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.867' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":22,"raw_title":"621.8675 Ban Berjalan"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '621.8676'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '621.8676',
            'Tangga Berjalan',
            NULL,
            '621.8676 Tangga Berjalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '621.867' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":22,"raw_title":"621.8676 Tangga Berjalan"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 621.4–621.9 (Teknik Mesin, Termal, Pabrikasi & Perkakas) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
