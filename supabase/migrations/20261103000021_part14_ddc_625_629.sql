-- ====================================================================
-- Maktabah Elektronik — DDC 625–629 (Jalan Raya, Sanitasi, Transportasi & Penerbangan) (Bagian 14 dari 24)
-- Total Entri: 120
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '625'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '625',
            'Teknik Jalan Kereta Api dan Teknik Jalan Raya',
            NULL,
            '625 Teknik Jalan Kereta Api dan Teknik Jalan Raya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik jalan kereta api saja; kelaskan di nomor 625.1"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik jalan raya saja; kelaskan di nomor 625.7"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":36,"raw_title":"625 Teknik Jalan Kereta Api dan Teknik Jalan Raya"}]'::jsonb,
            36,
            'Jangan digunakan untuk teknik jalan kereta api saja; kelaskan di nomor 625.1
Jangan digunakan untuk teknik jalan raya saja; kelaskan di nomor 625.7'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '626'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '626',
            'Tidak digunakan',
            NULL,
            '626 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknik Hidraulik"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":38,"raw_title":"626 Tidak digunakan"}]'::jsonb,
            38,
            'Teknik Hidraulik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627',
            'Teknik Hidraulik',
            NULL,
            '627 Teknik Hidraulik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Hidraulik: cabang ilmu teknik yang berhubungan dengan pemanfaatan dan pengawasan air alamiah struktur hidraulik, teknik sumber air"},{"type":"note","text":"masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":38,"raw_title":"627 Teknik Hidraulik"}]'::jsonb,
            38,
            'Hidraulik: cabang ilmu teknik yang berhubungan dengan pemanfaatan dan pengawasan air alamiah struktur hidraulik, teknik sumber air
masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '628'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '628',
            'Teknik Sanitari, Teknik Lingkungan',
            NULL,
            '628 Teknik Sanitari, Teknik Lingkungan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang teknik lingkungan masuk ke kelas ini"},{"type":"note","text":"Begitu juga teknik perlindungan lingkungan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":39,"raw_title":"628 Teknik Sanitari, Teknik Lingkungan"}]'::jsonb,
            39,
            'karya komprehensif tentang teknik lingkungan masuk ke kelas ini
Begitu juga teknik perlindungan lingkungan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629',
            'Cabang Teknik Lainnya',
            NULL,
            '629 Cabang Teknik Lainnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":41,"raw_title":"629 Cabang Teknik Lainnya"}]'::jsonb,
            41,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '625.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '625.1',
            'Teknik Jalan Kereta Api, Teknik Rel Kereta Api',
            NULL,
            '625.1 Teknik Jalan Kereta Api, Teknik Rel Kereta Api',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '625' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang rel kereta api masuk ke kelas ini analisa, perancangan, model, konstruksi, dan perawatan kereta api dan rel"},{"type":"note","text":"kereta api masuk ke kelas ini"},{"type":"note","text":"Begitu juga prototype kereta api, prototipe kereta api"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":36,"raw_title":"625.1 Teknik Jalan Kereta Api, Teknik Rel Kereta Api"}]'::jsonb,
            36,
            'karya komprehensif tentang rel kereta api masuk ke kelas ini analisa, perancangan, model, konstruksi, dan perawatan kereta api dan rel
kereta api masuk ke kelas ini
Begitu juga prototype kereta api, prototipe kereta api'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '625.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '625.2',
            'Perlengkapan Kereta Api',
            NULL,
            '625.2 Perlengkapan Kereta Api',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '625' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik kereta api masuk ke kelas ini"},{"type":"note","text":"Begitu juga lori, trem"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":37,"raw_title":"625.2 Perlengkapan Kereta Api"}]'::jsonb,
            37,
            'teknik kereta api masuk ke kelas ini
Begitu juga lori, trem'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '625.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '625.3',
            'Teknik Kereta Api Khusus',
            NULL,
            '625.3 Teknik Kereta Api Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '625' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":37,"raw_title":"625.3 Teknik Kereta Api Khusus"}]'::jsonb,
            37,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '625.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '625.4',
            'Teknik Sistem Kereta Lokal',
            NULL,
            '625.4 Teknik Sistem Kereta Lokal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '625' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":37,"raw_title":"625.4 Teknik Sistem Kereta Lokal"}]'::jsonb,
            37,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '625.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '625.5',
            'Teknik Kereta Gantung',
            NULL,
            '625.5 Teknik Kereta Gantung',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '625' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik kereta kabel masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":37,"raw_title":"625.5 Teknik Kereta Gantung"}]'::jsonb,
            37,
            'teknik kereta kabel masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '625.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '625.6',
            'Teknik Sistem Kereta Ringan',
            NULL,
            '625.6 Teknik Sistem Kereta Ringan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '625' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik troli masuk ke kelas ini"},{"type":"note","text":"Begitu juga teknik kereta kuda"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":37,"raw_title":"625.6 Teknik Sistem Kereta Ringan"}]'::jsonb,
            37,
            'teknik troli masuk ke kelas ini
Begitu juga teknik kereta kuda'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '625.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '625.7',
            'Teknik Jalan Raya',
            NULL,
            '625.7 Teknik Jalan Raya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '625' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"analisa, perancangan, model, konstruksi, dan perawatan jalan raya masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":37,"raw_title":"625.7 Teknik Jalan Raya"}]'::jsonb,
            37,
            'analisa, perancangan, model, konstruksi, dan perawatan jalan raya masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '625.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '625.8',
            'Teknik Permukaan Jalan Raya Buatan',
            NULL,
            '625.8 Teknik Permukaan Jalan Raya Buatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '625' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"paving, jalan makadam, jalan aspal, jalan beton masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":38,"raw_title":"625.8 Teknik Permukaan Jalan Raya Buatan"}]'::jsonb,
            38,
            'paving, jalan makadam, jalan aspal, jalan beton masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.1',
            'Teknik Jalan Air di Pedalaman dan Air di Bawah Tanah',
            NULL,
            '627.1 Teknik Jalan Air di Pedalaman dan Air di Bawah Tanah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":38,"raw_title":"627.1 Teknik Jalan Air di Pedalaman dan Air di Bawah Tanah"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.2',
            'Teknik Pelabuhan, Teknik Pangkalan Laut',
            NULL,
            '627.2 Teknik Pelabuhan, Teknik Pangkalan Laut',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":38,"raw_title":"627.2 Teknik Pelabuhan, Teknik Pangkalan Laut"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.3',
            'Fasilitas Pelabuhan',
            NULL,
            '627.3 Fasilitas Pelabuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"dok, dermaga, pembangunan pelabuhan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":38,"raw_title":"627.3 Fasilitas Pelabuhan"}]'::jsonb,
            38,
            'dok, dermaga, pembangunan pelabuhan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.4',
            'Pengawasan Banjir',
            NULL,
            '627.4 Pengawasan Banjir',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang teknik penanggulangan banjir masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":38,"raw_title":"627.4 Pengawasan Banjir"}]'::jsonb,
            38,
            'karya komprehensif tentang teknik penanggulangan banjir masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.5',
            'Teknik Reklamasi Tanah',
            NULL,
            '627.5 Teknik Reklamasi Tanah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang teknik pengendalian erosi masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":38,"raw_title":"627.5 Teknik Reklamasi Tanah"}]'::jsonb,
            38,
            'karya komprehensif tentang teknik pengendalian erosi masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.7',
            'Operasi Bawah Air',
            NULL,
            '627.7 Operasi Bawah Air',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pengerukan bawah air, penyelamatan bawah air, pengeboran bawah air masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":39,"raw_title":"627.7 Operasi Bawah Air"}]'::jsonb,
            39,
            'pengerukan bawah air, penyelamatan bawah air, pengeboran bawah air masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.8',
            'Dam, Bendungan, dan Waduk',
            NULL,
            '627.8 Dam, Bendungan, dan Waduk',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"konstruksi dam, bandungan, dan waduk untuk tujuan tertentu masuk ke kelas ini"},{"type":"note","text":"Begitu juga bendungan untuk pembangkit listrik tenaga air"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":39,"raw_title":"627.8 Dam, Bendungan, dan Waduk"}]'::jsonb,
            39,
            'konstruksi dam, bandungan, dan waduk untuk tujuan tertentu masuk ke kelas ini
Begitu juga bendungan untuk pembangkit listrik tenaga air'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.9',
            'Struktur Hidraulik Lainnya',
            NULL,
            '627.9 Struktur Hidraulik Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"struktur lepas pantai, pulau buatan masuk ke kelas ini"},{"type":"note","text":"Teknik Sanitari"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":39,"raw_title":"627.9 Struktur Hidraulik Lainnya"}]'::jsonb,
            39,
            'struktur lepas pantai, pulau buatan masuk ke kelas ini
Teknik Sanitari'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '628.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '628.1',
            'Teknik Persediaan Air',
            NULL,
            '628.1 Teknik Persediaan Air',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '628' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"perlindungan sumber air, perlindungan sungai dan danau, perlindungan air bawah tanah, perlindungan laut, konservasi persediaan air,"},{"type":"note","text":"penanganan polusi air, aerasi masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":40,"raw_title":"628.1 Teknik Persediaan Air"}]'::jsonb,
            40,
            'perlindungan sumber air, perlindungan sungai dan danau, perlindungan air bawah tanah, perlindungan laut, konservasi persediaan air,
penanganan polusi air, aerasi masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '628.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '628.2',
            'Saluran Pembuangan Kotoran',
            NULL,
            '628.2 Saluran Pembuangan Kotoran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '628' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":40,"raw_title":"628.2 Saluran Pembuangan Kotoran"}]'::jsonb,
            40,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '628.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '628.3',
            'Pengolahan dan Pengaturan Kotoran',
            NULL,
            '628.3 Pengolahan dan Pengaturan Kotoran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '628' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":40,"raw_title":"628.3 Pengolahan dan Pengaturan Kotoran"}]'::jsonb,
            40,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '628.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '628.4',
            'Teknik Sanitasi Umum',
            NULL,
            '628.4 Teknik Sanitasi Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '628' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknologi pengolahan sampah, teknologi pengolahan limbah, teknologi pengolahan bahan sisa, teknologi pengolahan sampah industri"},{"type":"note","text":"masuk ke kelas ini"},{"type":"note","text":"Begitu juga pembuatan toilet umum, pembersihan jalan"},{"type":"note","text":"Begitu juga teknologi daur ulang sampah"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":40,"raw_title":"628.4 Teknik Sanitasi Umum"}]'::jsonb,
            40,
            'teknologi pengolahan sampah, teknologi pengolahan limbah, teknologi pengolahan bahan sisa, teknologi pengolahan sampah industri
masuk ke kelas ini
Begitu juga pembuatan toilet umum, pembersihan jalan
Begitu juga teknologi daur ulang sampah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '628.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '628.5',
            'Teknik Pengawasan Polusi dan Teknik Sanitasi Industri',
            NULL,
            '628.5 Teknik Pengawasan Polusi dan Teknik Sanitasi Industri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '628' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik pengolahan dan pencegahan polusi lingkungan, teknik pengolahan polusi industri masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":40,"raw_title":"628.5 Teknik Pengawasan Polusi dan Teknik Sanitasi Industri"}]'::jsonb,
            40,
            'teknik pengolahan dan pencegahan polusi lingkungan, teknik pengolahan polusi industri masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '628.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '628.7',
            'Teknik Sanitasi untuk Desa dan Pedesaan',
            NULL,
            '628.7 Teknik Sanitasi untuk Desa dan Pedesaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '628' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":40,"raw_title":"628.7 Teknik Sanitasi untuk Desa dan Pedesaan"}]'::jsonb,
            40,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '628.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '628.9',
            'Lain-lain Cabang Teknik Sanitasi',
            NULL,
            '628.9 Lain-lain Cabang Teknik Sanitasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '628' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":40,"raw_title":"628.9 Lain-lain Cabang Teknik Sanitasi"}]'::jsonb,
            40,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.1',
            'Teknik Penerbangan',
            NULL,
            '629.1 Teknik Penerbangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik penerbangan luar angkasa; kelaskan di nomor 629.41"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":41,"raw_title":"629.1 Teknik Penerbangan"}]'::jsonb,
            41,
            'Jangan digunakan untuk teknik penerbangan luar angkasa; kelaskan di nomor 629.41'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.2',
            'Teknik Otomotif, Teknik Kendaraan Darat dan Teknik Sepeda',
            NULL,
            '629.2 Teknik Otomotif, Teknik Kendaraan Darat dan Teknik Sepeda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik kendaraan darat dan teknik sepeda, atau teknik kendaraan darat saja masuk ke kelas ini karya komprehensif tentang teknik"},{"type":"note","text":"otomotif masuk ke kelas ini"},{"type":"note","text":"Begitu juga karya komprehensif tentang teknologi otomotif, karya komprehensif tentang teknologi kendaraan bermotor"},{"type":"exclusion_note","text":"Jangan digunakan untuk mobil; kelaskan di nomor 629.222"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik sepeda saja; kelaskan di nomor 629.227"},{"type":"exclusion_note","text":"Jangan digunakan untuk sepeda motor; kelaskan di nomor 629.2275"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":43,"raw_title":"629.2 Teknik Otomotif, Teknik Kendaraan Darat dan Teknik Sepeda"}]'::jsonb,
            43,
            'teknik kendaraan darat dan teknik sepeda, atau teknik kendaraan darat saja masuk ke kelas ini karya komprehensif tentang teknik
otomotif masuk ke kelas ini
Begitu juga karya komprehensif tentang teknologi otomotif, karya komprehensif tentang teknologi kendaraan bermotor
Jangan digunakan untuk mobil; kelaskan di nomor 629.222
Jangan digunakan untuk teknik sepeda saja; kelaskan di nomor 629.227
Jangan digunakan untuk sepeda motor; kelaskan di nomor 629.2275'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.3',
            'Hovercraft',
            NULL,
            '629.3 Hovercraft',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Astronautika"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":47,"raw_title":"629.3 Hovercraft"}]'::jsonb,
            47,
            'Astronautika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.04',
            'Teknik Transportasi',
            NULL,
            '629.04 Teknik Transportasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik transportasi air, teknik transportasi darat masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":41,"raw_title":"629.04 Teknik Transportasi"}]'::jsonb,
            41,
            'teknik transportasi air, teknik transportasi darat masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.4',
            'Astronautika',
            NULL,
            '629.4 Astronautika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":48,"raw_title":"629.4 Astronautika"}]'::jsonb,
            48,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.8',
            'Teknik Kontrol Otomatis, Teknik Pengendali Otomatis',
            NULL,
            '629.8 Teknik Kontrol Otomatis, Teknik Pengendali Otomatis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik otomatisasi yang tidak dikontrol oleh komputer masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":49,"raw_title":"629.8 Teknik Kontrol Otomatis, Teknik Pengendali Otomatis"}]'::jsonb,
            49,
            'teknik otomatisasi yang tidak dikontrol oleh komputer masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.201 - 629.209'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.201 - 629.209',
            'Subdivisi Standar dari Teknik Otomotif ( Tabel 1 )',
            NULL,
            '629.201 - 629.209 Subdivisi Standar dari Teknik Otomotif ( Tabel 1 )',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":44,"raw_title":"629.201 - 629.209 Subdivisi Standar dari Teknik Otomotif ( Tabel 1 )"}]'::jsonb,
            44,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '625.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '625.26',
            'Teknik Lokomotif',
            NULL,
            '625.26 Teknik Lokomotif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '625.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"lokomotif uap, lokomotif turbin, lokomotif diesel, lokomotif listrik, lokomotif hidraulik masuk ke kelas ini"},{"type":"note","text":"Begitu juga gerbong, aksesoris kereta api, kereta rel listrik/KRL"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":37,"raw_title":"625.26 Teknik Lokomotif"}]'::jsonb,
            37,
            'lokomotif uap, lokomotif turbin, lokomotif diesel, lokomotif listrik, lokomotif hidraulik masuk ke kelas ini
Begitu juga gerbong, aksesoris kereta api, kereta rel listrik/KRL'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '625.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '625.42',
            'Teknik Kereta Api Bawah Tanah',
            NULL,
            '625.42 Teknik Kereta Api Bawah Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '625.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":37,"raw_title":"625.42 Teknik Kereta Api Bawah Tanah"}]'::jsonb,
            37,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '625.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '625.44',
            'Teknik Monorel',
            NULL,
            '625.44 Teknik Monorel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '625.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":37,"raw_title":"625.44 Teknik Monorel"}]'::jsonb,
            37,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.13',
            'Teknik Kanal',
            NULL,
            '627.13 Teknik Kanal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"gorong-gorong masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":38,"raw_title":"627.13 Teknik Kanal"}]'::jsonb,
            38,
            'gorong-gorong masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.38',
            'Pangkalan Perahu',
            NULL,
            '627.38 Pangkalan Perahu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":38,"raw_title":"627.38 Pangkalan Perahu"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.52',
            'Teknik Irigasi',
            NULL,
            '627.52 Teknik Irigasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang konstruksi irigasi masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":39,"raw_title":"627.52 Teknik Irigasi"}]'::jsonb,
            39,
            'karya komprehensif tentang konstruksi irigasi masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.54',
            'Teknik Drainase',
            NULL,
            '627.54 Teknik Drainase',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik mengalihkan, menguras, atau membuang air masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":39,"raw_title":"627.54 Teknik Drainase"}]'::jsonb,
            39,
            'teknik mengalihkan, menguras, atau membuang air masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.58',
            'Teknik Perlindungan Pantai',
            NULL,
            '627.58 Teknik Perlindungan Pantai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":39,"raw_title":"627.58 Teknik Perlindungan Pantai"}]'::jsonb,
            39,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.72',
            'Teknik Diving',
            NULL,
            '627.72 Teknik Diving',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya interdisipliner tentang diving, teknik menyelam masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":39,"raw_title":"627.72 Teknik Diving"}]'::jsonb,
            39,
            'karya interdisipliner tentang diving, teknik menyelam masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.125'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.125',
            'Teknik Hidrodinamik',
            NULL,
            '627.125 Teknik Hidrodinamik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":38,"raw_title":"627.125 Teknik Hidrodinamik"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '627.702'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '627.702',
            'Teknik Konstruksi Bawah Air',
            NULL,
            '627.702 Teknik Konstruksi Bawah Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '627.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":39,"raw_title":"627.702 Teknik Konstruksi Bawah Air"}]'::jsonb,
            39,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '628.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '628.92',
            'Teknik Pemadaman Kebakaran, Teknologi Penanggulangan Kebakaran',
            NULL,
            '628.92 Teknik Pemadaman Kebakaran, Teknologi Penanggulangan Kebakaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '628.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik pemadaman api masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk mobil pemadam kebakaran; kelaskan di nomor 629.225"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":41,"raw_title":"628.92 Teknik Pemadaman Kebakaran, Teknologi Penanggulangan Kebakaran"}]'::jsonb,
            41,
            'teknik pemadaman api masuk ke kelas ini
Jangan digunakan untuk mobil pemadam kebakaran; kelaskan di nomor 629.225'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '628.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '628.96',
            'Teknik Pengendalian Hama',
            NULL,
            '628.96 Teknik Pengendalian Hama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '628.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang pengendalian hama masuk ke kelas ini"},{"type":"note","text":"Cabang Teknik Lainnya"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":41,"raw_title":"628.96 Teknik Pengendalian Hama"}]'::jsonb,
            41,
            'karya komprehensif tentang pengendalian hama masuk ke kelas ini
Cabang Teknik Lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '628.164'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '628.164',
            'Teknik Penjernihan Air',
            NULL,
            '628.164 Teknik Penjernihan Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '628.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"penyaringan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":40,"raw_title":"628.164 Teknik Penjernihan Air"}]'::jsonb,
            40,
            'penyaringan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '628.742'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '628.742',
            'Septictank, Sapiteng',
            NULL,
            '628.742 Septictank, Sapiteng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '628.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":40,"raw_title":"628.742 Septictank, Sapiteng"}]'::jsonb,
            40,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.13',
            'Aeronatik, Aeronautika',
            NULL,
            '629.13 Aeronatik, Aeronautika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Aeronautika: ilmu yang mempelajari analisa, perancangan, model, konstruksi, dan perawatan pesawat terbang"},{"type":"exclusion_note","text":"Jangan digunakan untuk perancangan, perakitan, konstruksi, dan perawatan pesawat; kelaskan di nomor 629.1341"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":41,"raw_title":"629.13 Aeronatik, Aeronautika"}]'::jsonb,
            41,
            'Aeronautika: ilmu yang mempelajari analisa, perancangan, model, konstruksi, dan perawatan pesawat terbang
Jangan digunakan untuk perancangan, perakitan, konstruksi, dan perawatan pesawat; kelaskan di nomor 629.1341'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.22',
            'Tipe-tipe Kendaraan',
            NULL,
            '629.22 Tipe-tipe Kendaraan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":44,"raw_title":"629.22 Tipe-tipe Kendaraan"}]'::jsonb,
            44,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.23',
            'Analisis Kendaraan Bermotor dan Desain Kendaraan Bermotor',
            NULL,
            '629.23 Analisis Kendaraan Bermotor dan Desain Kendaraan Bermotor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"perancangan, perakitan, dan konstruksi kendaraan bermotor masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":46,"raw_title":"629.23 Analisis Kendaraan Bermotor dan Desain Kendaraan Bermotor"}]'::jsonb,
            46,
            'perancangan, perakitan, dan konstruksi kendaraan bermotor masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.24',
            'Bagian-bagian Kendaraan Bermotor',
            NULL,
            '629.24 Bagian-bagian Kendaraan Bermotor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"sassis, rangka, suspensi, peredam kejut, transmisi persneling, shaft, rem, gir, sproket, ban masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":46,"raw_title":"629.24 Bagian-bagian Kendaraan Bermotor"}]'::jsonb,
            46,
            'sassis, rangka, suspensi, peredam kejut, transmisi persneling, shaft, rem, gir, sproket, ban masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.25',
            'Mesin Kendaraan Bermotor',
            NULL,
            '629.25 Mesin Kendaraan Bermotor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang bagian-bagian mesin kendaraan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":46,"raw_title":"629.25 Mesin Kendaraan Bermotor"}]'::jsonb,
            46,
            'karya komprehensif tentang bagian-bagian mesin kendaraan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.26',
            'Bodi Kendaraan, Badan Kendaraan Bermotor',
            NULL,
            '629.26 Bodi Kendaraan, Badan Kendaraan Bermotor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"atap, pintu, jendela, kursi kendaraan masuk ke kelas ini"},{"type":"note","text":"Begitu juga perawatan bodi kendaraan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":47,"raw_title":"629.26 Bodi Kendaraan, Badan Kendaraan Bermotor"}]'::jsonb,
            47,
            'atap, pintu, jendela, kursi kendaraan masuk ke kelas ini
Begitu juga perawatan bodi kendaraan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.27',
            'Perlengkapan Lain Kendaraan Bermotor',
            NULL,
            '629.27 Perlengkapan Lain Kendaraan Bermotor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"alarm kendaraan, kantung udara, kaca spion, lampu sein, kunci kontak kendaraan, audio kendaraan, sabuk pengaman masuk ke kelas"},{"type":"note","text":"ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":47,"raw_title":"629.27 Perlengkapan Lain Kendaraan Bermotor"}]'::jsonb,
            47,
            'alarm kendaraan, kantung udara, kaca spion, lampu sein, kunci kontak kendaraan, audio kendaraan, sabuk pengaman masuk ke kelas
ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.28',
            'Pengetesan Kendaraan Bermotor',
            NULL,
            '629.28 Pengetesan Kendaraan Bermotor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":47,"raw_title":"629.28 Pengetesan Kendaraan Bermotor"}]'::jsonb,
            47,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.29',
            'Kendaraan Darat Khusus',
            NULL,
            '629.29 Kendaraan Darat Khusus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"moon cars masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":47,"raw_title":"629.29 Kendaraan Darat Khusus"}]'::jsonb,
            47,
            'moon cars masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.41',
            'Teknik Penerbangan Luar Angkasa',
            NULL,
            '629.41 Teknik Penerbangan Luar Angkasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"penerbangan ke luar angkasa, penerbangan ke bulan, penerbangan ke planet masuk ke kelas ini"},{"type":"note","text":"Begitu juga keadaan tanpa bobot"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":48,"raw_title":"629.41 Teknik Penerbangan Luar Angkasa"}]'::jsonb,
            48,
            'penerbangan ke luar angkasa, penerbangan ke bulan, penerbangan ke planet masuk ke kelas ini
Begitu juga keadaan tanpa bobot'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.43',
            'Penerbangan Tanpa Awak',
            NULL,
            '629.43 Penerbangan Tanpa Awak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":48,"raw_title":"629.43 Penerbangan Tanpa Awak"}]'::jsonb,
            48,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.44',
            'Jenis-jenis Kendaraan Luar Angkasa',
            NULL,
            '629.44 Jenis-jenis Kendaraan Luar Angkasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pesawat luar angkasa, pesawat ulang alik, stasiun luar angkasa, laboratorium luar angkasa masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":48,"raw_title":"629.44 Jenis-jenis Kendaraan Luar Angkasa"}]'::jsonb,
            48,
            'pesawat luar angkasa, pesawat ulang alik, stasiun luar angkasa, laboratorium luar angkasa masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.045'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.045',
            'Teknik Navigasi Transportasi',
            NULL,
            '629.045 Teknik Navigasi Transportasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"navigasi darat, karya komprehensif tentang teknik navigasi masuk ke kelas ini"},{"type":"note","text":"Teknik Penerbangan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":41,"raw_title":"629.045 Teknik Navigasi Transportasi"}]'::jsonb,
            41,
            'navigasi darat, karya komprehensif tentang teknik navigasi masuk ke kelas ini
Teknik Penerbangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.45',
            'Penerbangan Berawak',
            NULL,
            '629.45 Penerbangan Berawak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":48,"raw_title":"629.45 Penerbangan Berawak"}]'::jsonb,
            48,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.46',
            'Teknik Pembuatan Pesawat Tanpa Awak',
            NULL,
            '629.46 Teknik Pembuatan Pesawat Tanpa Awak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik pembuatan satelit buatan masuk ke kelas ini"},{"type":"example","text":"Contoh: satelit Palapa"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":48,"raw_title":"629.46 Teknik Pembuatan Pesawat Tanpa Awak"}]'::jsonb,
            48,
            'teknik pembuatan satelit buatan masuk ke kelas ini
Contoh: satelit Palapa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.47',
            'Teknik Astronautika',
            NULL,
            '629.47 Teknik Astronautika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang kendaraan luar angkasa masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":48,"raw_title":"629.47 Teknik Astronautika"}]'::jsonb,
            48,
            'karya komprehensif tentang kendaraan luar angkasa masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.89',
            'Teknik Kontrol Komputer Otomatis',
            NULL,
            '629.89 Teknik Kontrol Komputer Otomatis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik otomatisasi yang dikontrol komputer masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":49,"raw_title":"629.89 Teknik Kontrol Komputer Otomatis"}]'::jsonb,
            49,
            'teknik otomatisasi yang dikontrol komputer masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.132',
            'Mekanika Penerbangan',
            NULL,
            '629.132 Mekanika Penerbangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":41,"raw_title":"629.132 Mekanika Penerbangan"}]'::jsonb,
            41,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.135'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.135',
            'Instrumen Pesawat',
            NULL,
            '629.135 Instrumen Pesawat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"instrumen penerbangan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":43,"raw_title":"629.135 Instrumen Pesawat"}]'::jsonb,
            43,
            'instrumen penerbangan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.136'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.136',
            'Teknik Bandar Udara, Teknik Bandara',
            NULL,
            '629.136 Teknik Bandar Udara, Teknik Bandara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Teknik Kendaraan Darat dan Teknik Sepeda"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":43,"raw_title":"629.136 Teknik Bandar Udara, Teknik Bandara"}]'::jsonb,
            43,
            'Teknik Kendaraan Darat dan Teknik Sepeda'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.203',
            'Kamus Teknik Otomotif, Ensiklopedia Teknik Otomotif, Konkordans Teknik Otomotif',
            NULL,
            '629.203 Kamus Teknik Otomotif, Ensiklopedia Teknik Otomotif, Konkordans Teknik Otomotif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":44,"raw_title":"629.203 Kamus Teknik Otomotif, Ensiklopedia Teknik Otomotif, Konkordans Teknik Otomotif"}]'::jsonb,
            44,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.205'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.205',
            'Terbitan Berseri Teknik Otomotif, Terbitan Berkala Teknik Otomotif',
            NULL,
            '629.205 Terbitan Berseri Teknik Otomotif, Terbitan Berkala Teknik Otomotif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"majalah teknik otomotif, jurnal teknik otomotif, buletin teknik otomotif masuk ke kelas ini"},{"type":"note","text":"Tipe-tipe Kendaraan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":44,"raw_title":"629.205 Terbitan Berseri Teknik Otomotif, Terbitan Berkala Teknik Otomotif"}]'::jsonb,
            44,
            'majalah teknik otomotif, jurnal teknik otomotif, buletin teknik otomotif masuk ke kelas ini
Tipe-tipe Kendaraan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.221',
            'Model Mobil, Miniatur Mobil',
            NULL,
            '629.221 Model Mobil, Miniatur Mobil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"prototype mobil, prototipe mobil masuk ke kelas ini"},{"type":"note","text":"Begitu juga prototype kendaraan darat lainnya"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":44,"raw_title":"629.221 Model Mobil, Miniatur Mobil"}]'::jsonb,
            44,
            'prototype mobil, prototipe mobil masuk ke kelas ini
Begitu juga prototype kendaraan darat lainnya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.222',
            'Mobil, Kendaraan Berpenumpang',
            NULL,
            '629.222 Mobil, Kendaraan Berpenumpang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"minivans, station wagons masuk ke kelas ini"},{"type":"note","text":"Begitu juga taksi, limousin, MPV"},{"type":"exclusion_note","text":"Jangan digunakan untuk mobil balap; kelaskan di nomor 629.228"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":44,"raw_title":"629.222 Mobil, Kendaraan Berpenumpang"}]'::jsonb,
            44,
            'minivans, station wagons masuk ke kelas ini
Begitu juga taksi, limousin, MPV
Jangan digunakan untuk mobil balap; kelaskan di nomor 629.228'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.223'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.223',
            'Truk Kecil',
            NULL,
            '629.223 Truk Kecil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pickup, van masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":45,"raw_title":"629.223 Truk Kecil"}]'::jsonb,
            45,
            'pickup, van masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.224',
            'Truk',
            NULL,
            '629.224 Truk',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":45,"raw_title":"629.224 Truk"}]'::jsonb,
            45,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.225'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.225',
            'Buldozer',
            NULL,
            '629.225 Buldozer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"traktor masuk ke kelas ini"},{"type":"note","text":"Begitu juga mobil pemadam kebakaran"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":45,"raw_title":"629.225 Buldozer"}]'::jsonb,
            45,
            'traktor masuk ke kelas ini
Begitu juga mobil pemadam kebakaran'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.226'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.226',
            'Trailer, Karavan',
            NULL,
            '629.226 Trailer, Karavan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang RVS masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":45,"raw_title":"629.226 Trailer, Karavan"}]'::jsonb,
            45,
            'karya komprehensif tentang RVS masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.228'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.228',
            'Mobil Balap',
            NULL,
            '629.228 Mobil Balap',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"supercar masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":46,"raw_title":"629.228 Mobil Balap"}]'::jsonb,
            46,
            'supercar masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.229'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.229',
            'Jenis Kendaraan Lainnya',
            NULL,
            '629.229 Jenis Kendaraan Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"kendaraan bertenaga listrik, kendaraan bertenaga batterai, kendaraan bertenaga matahari masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":46,"raw_title":"629.229 Jenis Kendaraan Lainnya"}]'::jsonb,
            46,
            'kendaraan bertenaga listrik, kendaraan bertenaga batterai, kendaraan bertenaga matahari masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.252',
            'Bagian-bagian Mesin Kendaraan Pembakaran Dalam',
            NULL,
            '629.252 Bagian-bagian Mesin Kendaraan Pembakaran Dalam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"knalpot masuk ke kelas ini"},{"type":"note","text":"Begitu juga kontrol emisi gas buang kendaraan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":46,"raw_title":"629.252 Bagian-bagian Mesin Kendaraan Pembakaran Dalam"}]'::jsonb,
            46,
            'knalpot masuk ke kelas ini
Begitu juga kontrol emisi gas buang kendaraan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.253'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.253',
            'Sistem Bahan Bakar Kendaraan Bermotor',
            NULL,
            '629.253 Sistem Bahan Bakar Kendaraan Bermotor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karburator masuk ke kelas ini"},{"type":"note","text":"Begitu juga injeksi bahan bakar"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":46,"raw_title":"629.253 Sistem Bahan Bakar Kendaraan Bermotor"}]'::jsonb,
            46,
            'karburator masuk ke kelas ini
Begitu juga injeksi bahan bakar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.254'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.254',
            'Sistem Kelistrikan Kendaraan Bermotor',
            NULL,
            '629.254 Sistem Kelistrikan Kendaraan Bermotor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"aki masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":46,"raw_title":"629.254 Sistem Kelistrikan Kendaraan Bermotor"}]'::jsonb,
            46,
            'aki masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.255'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.255',
            'Sistem Pelumasan Kendaraan Bermotor',
            NULL,
            '629.255 Sistem Pelumasan Kendaraan Bermotor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pelumas masuk ke kelas ini"},{"type":"note","text":"Begitu juga oli pelumas"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":46,"raw_title":"629.255 Sistem Pelumasan Kendaraan Bermotor"}]'::jsonb,
            46,
            'pelumas masuk ke kelas ini
Begitu juga oli pelumas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.256'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.256',
            'Sistem Pendingin Kendaraan Bermotor',
            NULL,
            '629.256 Sistem Pendingin Kendaraan Bermotor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"radiator, oil cooler masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":47,"raw_title":"629.256 Sistem Pendingin Kendaraan Bermotor"}]'::jsonb,
            47,
            'radiator, oil cooler masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.283'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.283',
            'Mengendarai Kendaraan Bermotor',
            NULL,
            '629.283 Mengendarai Kendaraan Bermotor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.28' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"berkendara masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":47,"raw_title":"629.283 Mengendarai Kendaraan Bermotor"}]'::jsonb,
            47,
            'berkendara masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.287'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.287',
            'Perawatan dan Perbaikan Kendaraan Bermotor',
            NULL,
            '629.287 Perawatan dan Perbaikan Kendaraan Bermotor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.28' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"modifikasi kendaraan bermotor masuk ke kelas ini"},{"type":"note","text":"Begitu juga reparasi mobil, reparasi motor, modifikasi mobil, modifikasi motor"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":47,"raw_title":"629.287 Perawatan dan Perbaikan Kendaraan Bermotor"}]'::jsonb,
            47,
            'modifikasi kendaraan bermotor masuk ke kelas ini
Begitu juga reparasi mobil, reparasi motor, modifikasi mobil, modifikasi motor'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.411',
            'Astromekanik',
            NULL,
            '629.411 Astromekanik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.41' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":48,"raw_title":"629.411 Astromekanik"}]'::jsonb,
            48,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.434'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.434',
            'Penerbangan Satelit Buatan',
            NULL,
            '629.434 Penerbangan Satelit Buatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik pembuatan satelit buatan; kelaskan di nomor 629.46"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":48,"raw_title":"629.434 Penerbangan Satelit Buatan"}]'::jsonb,
            48,
            'Jangan digunakan untuk teknik pembuatan satelit buatan; kelaskan di nomor 629.46'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.471'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.471',
            'Analisis Kendaraan Luar Angkasa dan Desain Kendaraan Luar Angkasa',
            NULL,
            '629.471 Analisis Kendaraan Luar Angkasa dan Desain Kendaraan Luar Angkasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.47' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"perancangan, perakitan, dan konstruksi kendaraan luar angkasa masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":49,"raw_title":"629.471 Analisis Kendaraan Luar Angkasa dan Desain Kendaraan Luar Angkasa"}]'::jsonb,
            49,
            'perancangan, perakitan, dan konstruksi kendaraan luar angkasa masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.474'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.474',
            'Sistem Teknologi Luar Angkasa',
            NULL,
            '629.474 Sistem Teknologi Luar Angkasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.47' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":49,"raw_title":"629.474 Sistem Teknologi Luar Angkasa"}]'::jsonb,
            49,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.478'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.478',
            'Fasilitas Luar Angkasa',
            NULL,
            '629.478 Fasilitas Luar Angkasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.47' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"fasilitas kompleks peluncuran, pangkalan luar angkasa, perawatan pesawat luar angkasa masuk ke kelas ini"},{"type":"note","text":"Teknik Kontrol Otomatis"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":49,"raw_title":"629.478 Fasilitas Luar Angkasa"}]'::jsonb,
            49,
            'fasilitas kompleks peluncuran, pangkalan luar angkasa, perawatan pesawat luar angkasa masuk ke kelas ini
Teknik Kontrol Otomatis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.892'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.892',
            'Robot, Robotik, Robotika',
            NULL,
            '629.892 Robot, Robotik, Robotika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.89' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":49,"raw_title":"629.892 Robot, Robotik, Robotika"}]'::jsonb,
            49,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.895'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.895',
            'Kontrol Proses Komputerisasi, Teknologi Kontrol Komputerisasi',
            NULL,
            '629.895 Kontrol Proses Komputerisasi, Teknologi Kontrol Komputerisasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.89' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"mikrokontroler, Programmable Logic Controller/PLC masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":49,"raw_title":"629.895 Kontrol Proses Komputerisasi, Teknologi Kontrol Komputerisasi"}]'::jsonb,
            49,
            'mikrokontroler, Programmable Logic Controller/PLC masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.1322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.1322',
            'Aerostatik dalam Teknik Aeronautika',
            NULL,
            '629.1322 Aerostatik dalam Teknik Aeronautika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":42,"raw_title":"629.1322 Aerostatik dalam Teknik Aeronautika"}]'::jsonb,
            42,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.1323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.1323',
            'Aerodinamik dalam Teknik Aeronautika',
            NULL,
            '629.1323 Aerodinamik dalam Teknik Aeronautika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang aeromekanik masuk ke kelas ini"},{"type":"note","text":"Begitu juga kecepatan subsonic, transonic, supersonic, hypersonic"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":42,"raw_title":"629.1323 Aerodinamik dalam Teknik Aeronautika"}]'::jsonb,
            42,
            'karya komprehensif tentang aeromekanik masuk ke kelas ini
Begitu juga kecepatan subsonic, transonic, supersonic, hypersonic'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.1331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.1331',
            'Model Pesawat Terbang, Miniatur Pesawat Terbang',
            NULL,
            '629.1331 Model Pesawat Terbang, Miniatur Pesawat Terbang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"prototype pesawat terbang, prototipe pesawat terbang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":42,"raw_title":"629.1331 Model Pesawat Terbang, Miniatur Pesawat Terbang"}]'::jsonb,
            42,
            'prototype pesawat terbang, prototipe pesawat terbang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.1341'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.1341',
            'Analisis Pesawat Terbang dan Desain Pesawat Terbang',
            NULL,
            '629.1341 Analisis Pesawat Terbang dan Desain Pesawat Terbang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"perancangan, perakitan, konstruksi, dan perawatan pesawat masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":43,"raw_title":"629.1341 Analisis Pesawat Terbang dan Desain Pesawat Terbang"}]'::jsonb,
            43,
            'perancangan, perakitan, konstruksi, dan perawatan pesawat masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.2204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.2204',
            'Tipe Kendaraan Khusus',
            NULL,
            '629.2204 Tipe Kendaraan Khusus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"kendaraan roda tiga, kendaraan off-road, kendaraan segala medan, kendaraan salju masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":44,"raw_title":"629.2204 Tipe Kendaraan Khusus"}]'::jsonb,
            44,
            'kendaraan roda tiga, kendaraan off-road, kendaraan segala medan, kendaraan salju masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.2272'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.2272',
            'Sepeda',
            NULL,
            '629.2272 Sepeda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"sepeda kayuh, sepeda roda satu, sepeda roda tiga masuk ke kelas ini"},{"type":"note","text":"Begitu juga segway"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":45,"raw_title":"629.2272 Sepeda"}]'::jsonb,
            45,
            'sepeda kayuh, sepeda roda satu, sepeda roda tiga masuk ke kelas ini
Begitu juga segway'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.2273'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.2273',
            'Becak',
            NULL,
            '629.2273 Becak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"bajaj, helicak, becak motor/bentor masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":45,"raw_title":"629.2273 Becak"}]'::jsonb,
            45,
            'bajaj, helicak, becak motor/bentor masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.2275'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.2275',
            'Sepeda Motor',
            NULL,
            '629.2275 Sepeda Motor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"moped, skuter, superbike masuk ke kelas ini"},{"type":"note","text":"Begitu juga motor matic"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":45,"raw_title":"629.2275 Sepeda Motor"}]'::jsonb,
            45,
            'moped, skuter, superbike masuk ke kelas ini
Begitu juga motor matic'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.4772'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.4772',
            'Pakaian Luar Angkasa',
            NULL,
            '629.4772 Pakaian Luar Angkasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.47' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":49,"raw_title":"629.4772 Pakaian Luar Angkasa"}]'::jsonb,
            49,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.13092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.13092',
            'Penerbang, Pilot',
            NULL,
            '629.13092 Penerbang, Pilot',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":41,"raw_title":"629.13092 Penerbang, Pilot"}]'::jsonb,
            41,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.13251'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.13251',
            'Navigasi Penerbangan, Navigasi Udara',
            NULL,
            '629.13251 Navigasi Penerbangan, Navigasi Udara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"navigasi pesawat, penentuan arah pesawat masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":42,"raw_title":"629.13251 Navigasi Penerbangan, Navigasi Udara"}]'::jsonb,
            42,
            'navigasi pesawat, penentuan arah pesawat masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.13252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.13252',
            'Mengendarai Pesawat',
            NULL,
            '629.13252 Mengendarai Pesawat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"tinggal landas, mendarat masuk ke kelas ini"},{"type":"note","text":"Begitu juga pendaratan darurat"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":42,"raw_title":"629.13252 Mengendarai Pesawat"}]'::jsonb,
            42,
            'tinggal landas, mendarat masuk ke kelas ini
Begitu juga pendaratan darurat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.13324'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.13324',
            'Teknik Balon Udara Berkemudi Non Militer',
            NULL,
            '629.13324 Teknik Balon Udara Berkemudi Non Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":42,"raw_title":"629.13324 Teknik Balon Udara Berkemudi Non Militer"}]'::jsonb,
            42,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.13332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.13332',
            'Teknik Layang-layang, Teknik Layangan',
            NULL,
            '629.13332 Teknik Layang-layang, Teknik Layangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":42,"raw_title":"629.13332 Teknik Layang-layang, Teknik Layangan"}]'::jsonb,
            42,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.13333'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.13333',
            'Teknik Glider, Teknik Gantole',
            NULL,
            '629.13333 Teknik Glider, Teknik Gantole',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"terbang layang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":42,"raw_title":"629.13333 Teknik Glider, Teknik Gantole"}]'::jsonb,
            42,
            'terbang layang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.13334'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.13334',
            'Pesawat Terbang',
            NULL,
            '629.13334 Pesawat Terbang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang pesawat terbang non militer masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":42,"raw_title":"629.13334 Pesawat Terbang"}]'::jsonb,
            42,
            'karya komprehensif tentang pesawat terbang non militer masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.13335'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.13335',
            'Pesawat Terbang Vertikal',
            NULL,
            '629.13335 Pesawat Terbang Vertikal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":43,"raw_title":"629.13335 Pesawat Terbang Vertikal"}]'::jsonb,
            43,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.13338'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.13338',
            'Pesawat Bermesin Roket',
            NULL,
            '629.13338 Pesawat Bermesin Roket',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pesawat roket masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":43,"raw_title":"629.13338 Pesawat Bermesin Roket"}]'::jsonb,
            43,
            'pesawat roket masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.22233'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.22233',
            'Bus',
            NULL,
            '629.22233 Bus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":45,"raw_title":"629.22233 Bus"}]'::jsonb,
            45,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.22234'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.22234',
            'Ambulans',
            NULL,
            '629.22234 Ambulans',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":45,"raw_title":"629.22234 Ambulans"}]'::jsonb,
            45,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.133343'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.133343',
            'Pesawat Terbang Propller',
            NULL,
            '629.133343 Pesawat Terbang Propller',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pesawat berbaling-baling masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":43,"raw_title":"629.133343 Pesawat Terbang Propller"}]'::jsonb,
            43,
            'pesawat berbaling-baling masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.133348'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.133348',
            'Pesawat Amfibi',
            NULL,
            '629.133348 Pesawat Amfibi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":43,"raw_title":"629.133348 Pesawat Amfibi"}]'::jsonb,
            43,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.133349'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.133349',
            'Pesawat Terbang Bermesin Jet',
            NULL,
            '629.133349 Pesawat Terbang Bermesin Jet',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pesawat jet masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":43,"raw_title":"629.133349 Pesawat Terbang Bermesin Jet"}]'::jsonb,
            43,
            'pesawat jet masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.133352'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.133352',
            'Helikopter',
            NULL,
            '629.133352 Helikopter',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13335' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":43,"raw_title":"629.133352 Helikopter"}]'::jsonb,
            43,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.450092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.450092',
            'Astronaut',
            NULL,
            '629.450092 Astronaut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.45' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"kosmonot masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":48,"raw_title":"629.450092 Astronaut"}]'::jsonb,
            48,
            'kosmonot masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '629.1333404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '629.1333404',
            'Jenis-jenis Pesawat Terbang',
            NULL,
            '629.1333404 Jenis-jenis Pesawat Terbang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '629.13334' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pesawat pribadi, pesawat komersial masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":42,"raw_title":"629.1333404 Jenis-jenis Pesawat Terbang"}]'::jsonb,
            42,
            'pesawat pribadi, pesawat komersial masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 625–629 (Jalan Raya, Sanitasi, Transportasi & Penerbangan) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
