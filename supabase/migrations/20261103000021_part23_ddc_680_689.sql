-- ====================================================================
-- Maktabah Elektronik — DDC 680–689 (Manufaktur untuk Keperluan Khusus & Kerajinan) (Bagian 23 dari 24)
-- Total Entri: 104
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '680'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '680',
            'Produksi untuk Keperluan Khusus',
            NULL,
            '680 Produksi untuk Keperluan Khusus',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":1,"raw_title":"680 Produksi untuk Keperluan Khusus"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '680.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '680.01',
            'Filsafat dan Teori Produksi untuk Keperluan Khusus',
            NULL,
            '680.01 Filsafat dan Teori Produksi untuk Keperluan Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":1,"raw_title":"680.01 Filsafat dan Teori Produksi untuk Keperluan Khusus"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '680.1 - 680.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '680.1 - 680.9',
            'Subdivisi Standar dari Produksi untuk Keperluan Khusus',
            NULL,
            '680.1 - 680.9 Subdivisi Standar dari Produksi untuk Keperluan Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":1,"raw_title":"680.1 - 680.9 Subdivisi Standar dari Produksi untuk Keperluan Khusus"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '680.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '680.03',
            'Kamus Produksi untuk Keperluan Khusus, Ensiklopedia Produksi untuk Keperluan Khusus, Konkordans Produksi',
            NULL,
            '680.03 Kamus Produksi untuk Keperluan Khusus, Ensiklopedia Produksi untuk Keperluan Khusus, Konkordans Produksi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":1,"raw_title":"680.03 Kamus Produksi untuk Keperluan Khusus, Ensiklopedia Produksi untuk Keperluan Khusus, Konkordans Produksi"}]'::jsonb,
            1,
            'untuk Keperluan Khusus'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '680.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '680.05',
            'Terbitan Berseri Produksi untuk Keperluan Khusus, Terbitan Berkala Produksi untuk Keperluan Khusus',
            NULL,
            '680.05 Terbitan Berseri Produksi untuk Keperluan Khusus, Terbitan Berkala Produksi untuk Keperluan Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":1,"raw_title":"680.05 Terbitan Berseri Produksi untuk Keperluan Khusus, Terbitan Berkala Produksi untuk Keperluan Khusus"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '680.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '680.06',
            'Organisasi dan Manajemen Produksi untuk Keperluan Khusus',
            NULL,
            '680.06 Organisasi dan Manajemen Produksi untuk Keperluan Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":1,"raw_title":"680.06 Organisasi dan Manajemen Produksi untuk Keperluan Khusus"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '680.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '680.07',
            'Pendidikan Produksi untuk Keperluan Khusus, Pelatihan Produksi untuk Keperluan Khusus',
            NULL,
            '680.07 Pendidikan Produksi untuk Keperluan Khusus, Pelatihan Produksi untuk Keperluan Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":1,"raw_title":"680.07 Pendidikan Produksi untuk Keperluan Khusus, Pelatihan Produksi untuk Keperluan Khusus"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '680.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '680.09',
            'Sejarah Produksi untuk Keperluan Khusus, Lokasi Geografis Tertentu Produksi untuk Keperluan Khusus',
            NULL,
            '680.09 Sejarah Produksi untuk Keperluan Khusus, Lokasi Geografis Tertentu Produksi untuk Keperluan Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":2,"raw_title":"680.09 Sejarah Produksi untuk Keperluan Khusus, Lokasi Geografis Tertentu Produksi untuk Keperluan Khusus"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '680.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '680.025',
            'Direktori Produksi untuk Keperluan Khusus',
            NULL,
            '680.025 Direktori Produksi untuk Keperluan Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":1,"raw_title":"680.025 Direktori Produksi untuk Keperluan Khusus"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '680.0285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '680.0285',
            'Pengolahan dan Analisa Data Produksi untuk Keperluan Khusus',
            NULL,
            '680.0285 Pengolahan dan Analisa Data Produksi untuk Keperluan Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":1,"raw_title":"680.0285 Pengolahan dan Analisa Data Produksi untuk Keperluan Khusus"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681',
            'Produksi Instrumen Presisi',
            NULL,
            '681 Produksi Instrumen Presisi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":2,"raw_title":"681 Produksi Instrumen Presisi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '682'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '682',
            'Produksi Penempaan Besi',
            NULL,
            '682 Produksi Penempaan Besi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"exclusion_note","text":"Jangan digunakan untuk pandai besi saja; kelaskan di 682.4."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":4,"raw_title":"682 Produksi Penempaan Besi"}]'::jsonb,
            4,
            'Jangan digunakan untuk pandai besi saja; kelaskan di 682.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '683'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '683',
            'Produksi Barang dari Logam dan Perlengkapan Rumah Tangga',
            NULL,
            '683 Produksi Barang dari Logam dan Perlengkapan Rumah Tangga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"exclusion_note","text":"Jangan digunakan untuk produksi produksi perlengkapan rumah tangga saja; kelaskan di 683.8."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":5,"raw_title":"683 Produksi Barang dari Logam dan Perlengkapan Rumah Tangga"}]'::jsonb,
            5,
            'Jangan digunakan untuk produksi produksi perlengkapan rumah tangga saja; kelaskan di 683.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '684'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '684',
            'Produk Furnitur dan Produk Perabot Rumah',
            NULL,
            '684 Produk Furnitur dan Produk Perabot Rumah',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Pembuatan furnitur dari kayu, pembuatan furnitur dari logam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":6,"raw_title":"684 Produk Furnitur dan Produk Perabot Rumah"}]'::jsonb,
            6,
            'Pembuatan furnitur dari kayu, pembuatan furnitur dari logam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '685'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '685',
            'Produk Barang-barang dari Kulit dan Bulu, dan Produk yang Berkaitan',
            NULL,
            '685 Produk Barang-barang dari Kulit dan Bulu, dan Produk yang Berkaitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produk barang-barang kulit dan bulu atau produk barang-barang dari kulit saja masuk ke kelas ini."},{"type":"note","text":"Begitu juga pembuatan perkamen."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":7,"raw_title":"685 Produk Barang-barang dari Kulit dan Bulu, dan Produk yang Berkaitan"}]'::jsonb,
            7,
            'Produk barang-barang kulit dan bulu atau produk barang-barang dari kulit saja masuk ke kelas ini.
Begitu juga pembuatan perkamen.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '686'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '686',
            'Produksi Percetakan dan Aktivitas yang Berkaitan',
            NULL,
            '686 Produksi Percetakan dan Aktivitas yang Berkaitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Seni perbukuan, industri buku dan perbukuan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk percetakan saja; kelaskan di 686.2."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":8,"raw_title":"686 Produksi Percetakan dan Aktivitas yang Berkaitan"}]'::jsonb,
            8,
            'Seni perbukuan, industri buku dan perbukuan masuk ke kelas ini.
Jangan digunakan untuk percetakan saja; kelaskan di 686.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '687'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '687',
            'Produksi Pakaian dan Produksi Aksesoris Pakaian',
            NULL,
            '687 Produksi Pakaian dan Produksi Aksesoris Pakaian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produksi pakaian dan produksi aksesoris pakaian atau produksi pakaian saja masuk ke kelas ini."},{"type":"note","text":"Begitu juga industri konveksi."},{"type":"exclusion_note","text":"Jangan digunakan untuk produksi aksesoris pakaian saja; kelaskan di 687.19."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":9,"raw_title":"687 Produksi Pakaian dan Produksi Aksesoris Pakaian"}]'::jsonb,
            9,
            'Produksi pakaian dan produksi aksesoris pakaian atau produksi pakaian saja masuk ke kelas ini.
Begitu juga industri konveksi.
Jangan digunakan untuk produksi aksesoris pakaian saja; kelaskan di 687.19.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '688'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '688',
            'Produk Lainnya dan Teknologi Pengepakan',
            NULL,
            '688 Produk Lainnya dan Teknologi Pengepakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":10,"raw_title":"688 Produk Lainnya dan Teknologi Pengepakan"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '689'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '689',
            'Tidak digunakan',
            NULL,
            '689 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":11,"raw_title":"689 Tidak digunakan"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '680.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '680.072',
            'Riset Penelitian Produksi untuk Keperluan Khusus',
            NULL,
            '680.072 Riset Penelitian Produksi untuk Keperluan Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":1,"raw_title":"680.072 Riset Penelitian Produksi untuk Keperluan Khusus"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '680.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '680.092',
            'Ahli Produksi untuk Keperluan Khusus',
            NULL,
            '680.092 Ahli Produksi untuk Keperluan Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '680.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":2,"raw_title":"680.092 Ahli Produksi untuk Keperluan Khusus"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.1',
            'Alat-alat Pengukur Waktu dan Mesin Hitung',
            NULL,
            '681.1 Alat-alat Pengukur Waktu dan Mesin Hitung',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"exclusion_note","text":"Jangan digunakan untuk pengukur waktu saja; kelaskan di 681.11."},{"type":"exclusion_note","text":"Jangan digunakan untuk mesin hitung saja; kelaskan di 681.14."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":2,"raw_title":"681.1 Alat-alat Pengukur Waktu dan Mesin Hitung"}]'::jsonb,
            2,
            'Jangan digunakan untuk pengukur waktu saja; kelaskan di 681.11.
Jangan digunakan untuk mesin hitung saja; kelaskan di 681.14.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.2',
            'Produksi Alat-alat untuk Tes, Pengujian dan Sensor',
            NULL,
            '681.2 Produksi Alat-alat untuk Tes, Pengujian dan Sensor',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Kalorimeter, polarimeter, sensor serat optik, flowmeter masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":3,"raw_title":"681.2 Produksi Alat-alat untuk Tes, Pengujian dan Sensor"}]'::jsonb,
            3,
            'Kalorimeter, polarimeter, sensor serat optik, flowmeter masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.4',
            'Produksi Alat-alat Optik',
            NULL,
            '681.4 Produksi Alat-alat Optik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produksi lensa kontak, lensa lunak, kaca mata, teleskop, teropong binokular, mikroskop, bingkai, kaleidoskop, spektroskop, fotometer,"},{"type":"note","text":"kamera, proyektor, OHP, proyektor LCD, lensa, prisma, cermin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":3,"raw_title":"681.4 Produksi Alat-alat Optik"}]'::jsonb,
            3,
            'Produksi lensa kontak, lensa lunak, kaca mata, teleskop, teropong binokular, mikroskop, bingkai, kaleidoskop, spektroskop, fotometer,
kamera, proyektor, OHP, proyektor LCD, lensa, prisma, cermin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.6',
            'Produksi Mesin Cetak, Mesin Tulis, Mesin Pengganda',
            NULL,
            '681.6 Produksi Mesin Cetak, Mesin Tulis, Mesin Pengganda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Karya komprehensif tentang produksi alat tulis kantor/ATK masuk ke kelas ini."},{"type":"note","text":"Begitu juga produksi stempel, pena, mesin ketik, printer, mesin fotokopi, mesin scanner."},{"type":"exclusion_note","text":"Jangan digunakan untuk penemuan mesin cetak; kelaskan di 686.1."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":3,"raw_title":"681.6 Produksi Mesin Cetak, Mesin Tulis, Mesin Pengganda"}]'::jsonb,
            3,
            'Karya komprehensif tentang produksi alat tulis kantor/ATK masuk ke kelas ini.
Begitu juga produksi stempel, pena, mesin ketik, printer, mesin fotokopi, mesin scanner.
Jangan digunakan untuk penemuan mesin cetak; kelaskan di 686.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.8',
            'Produksi Alat Musik',
            NULL,
            '681.8 Produksi Alat Musik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produksi piano, organ, keyboard, drum, biola, cello, gitar, harpa, flute, klarinet, saxophone, terompet, trombon, dan lain-lain masuk ke"},{"type":"note","text":"kelas ini."},{"type":"note","text":"Produksi Penempaan Besi"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":4,"raw_title":"681.8 Produksi Alat Musik"}]'::jsonb,
            4,
            'Produksi piano, organ, keyboard, drum, biola, cello, gitar, harpa, flute, klarinet, saxophone, terompet, trombon, dan lain-lain masuk ke
kelas ini.
Produksi Penempaan Besi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.75',
            'Produksi Instrumen Sains, Produksi Peralatan Sains',
            NULL,
            '681.75 Produksi Instrumen Sains, Produksi Peralatan Sains',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":3,"raw_title":"681.75 Produksi Instrumen Sains, Produksi Peralatan Sains"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.76',
            'Produksi Instrumen Teknologi, Produksi Peralatan Teknologi',
            NULL,
            '681.76 Produksi Instrumen Teknologi, Produksi Peralatan Teknologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Giroskop, bejana tekan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":4,"raw_title":"681.76 Produksi Instrumen Teknologi, Produksi Peralatan Teknologi"}]'::jsonb,
            4,
            'Giroskop, bejana tekan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '682.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '682.1',
            'Pembuatan Ladam',
            NULL,
            '682.1 Pembuatan Ladam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '682' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Karya komprehensif tentang pembuatan ladam kuda, tapal kuda, sepatu kuda masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":4,"raw_title":"682.1 Pembuatan Ladam"}]'::jsonb,
            4,
            'Karya komprehensif tentang pembuatan ladam kuda, tapal kuda, sepatu kuda masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '682.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '682.4',
            'Pandai Besi dan Peralatan Pandai Besi',
            NULL,
            '682.4 Pandai Besi dan Peralatan Pandai Besi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '682' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produksi Barang dari Logam dan Perlengkapan Rumah Tangga"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":5,"raw_title":"682.4 Pandai Besi dan Peralatan Pandai Besi"}]'::jsonb,
            5,
            'Produksi Barang dari Logam dan Perlengkapan Rumah Tangga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '683.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '683.3',
            'Produksi Peralatan Kunci dan Perkuncian',
            NULL,
            '683.3 Produksi Peralatan Kunci dan Perkuncian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '683' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Gembok, gerendel, tempat penyimpanan masuk ke kelas ini."},{"type":"note","text":"Begitu juga tukang kunci."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":5,"raw_title":"683.3 Produksi Peralatan Kunci dan Perkuncian"}]'::jsonb,
            5,
            'Gembok, gerendel, tempat penyimpanan masuk ke kelas ini.
Begitu juga tukang kunci.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '683.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '683.4',
            'Produksi Senjata Api Ringan',
            NULL,
            '683.4 Produksi Senjata Api Ringan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '683' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Karya interdisipliner tentang senjata api ringan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":5,"raw_title":"683.4 Produksi Senjata Api Ringan"}]'::jsonb,
            5,
            'Karya interdisipliner tentang senjata api ringan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '683.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '683.8',
            'Produksi Perkakas dan Perlengkapan Rumah Tangga',
            NULL,
            '683.8 Produksi Perkakas dan Perlengkapan Rumah Tangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '683' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":6,"raw_title":"683.8 Produksi Perkakas dan Perlengkapan Rumah Tangga"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '684.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '684.1',
            'Konstruksi Furnitur untuk Rumah',
            NULL,
            '684.1 Konstruksi Furnitur untuk Rumah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '684' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":7,"raw_title":"684.1 Konstruksi Furnitur untuk Rumah"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '684.001 - 684.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '684.001 - 684.009',
            'Subdivisi Standar dari Produk Furnitur dan Produk Perabot Rumah',
            NULL,
            '684.001 - 684.009 Subdivisi Standar dari Produk Furnitur dan Produk Perabot Rumah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '684' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":6,"raw_title":"684.001 - 684.009 Subdivisi Standar dari Produk Furnitur dan Produk Perabot Rumah"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '684.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '684.003',
            'Kamus Produk Furnitur dan Produk Perabot Rumah, Ensiklopedia Produk Furnitur dan Produk Perabot Rumah,',
            NULL,
            '684.003 Kamus Produk Furnitur dan Produk Perabot Rumah, Ensiklopedia Produk Furnitur dan Produk Perabot Rumah,',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '684' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Konkordans Produk Furnitur dan Produk Perabot Rumah"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":6,"raw_title":"684.003 Kamus Produk Furnitur dan Produk Perabot Rumah, Ensiklopedia Produk Furnitur dan Produk Perabot Rumah,"}]'::jsonb,
            6,
            'Konkordans Produk Furnitur dan Produk Perabot Rumah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '684.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '684.3',
            'Konstruksi Furnitur Buatan Pabrik',
            NULL,
            '684.3 Konstruksi Furnitur Buatan Pabrik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '684' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produk Barang-barang dari Kulit dan Bulu, dan Produk yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":7,"raw_title":"684.3 Konstruksi Furnitur Buatan Pabrik"}]'::jsonb,
            7,
            'Produk Barang-barang dari Kulit dan Bulu, dan Produk yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '684.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '684.005',
            'Terbitan Berseri Produk Furnitur dan Produk Perabot Rumah, Terbitan Berkala Produk Furnitur dan Produk Perabot',
            NULL,
            '684.005 Terbitan Berseri Produk Furnitur dan Produk Perabot Rumah, Terbitan Berkala Produk Furnitur dan Produk Perabot',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '684' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Rumah"},{"type":"note","text":"Majalah produk furnitur dan produk perabot rumah, jurnal produk furnitur dan produk perabot rumah, buletin produk furnitur dan produk"},{"type":"note","text":"perabot rumah masuk ke kelas ini."},{"type":"note","text":"Konstruksi Furnitur"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":6,"raw_title":"684.005 Terbitan Berseri Produk Furnitur dan Produk Perabot Rumah, Terbitan Berkala Produk Furnitur dan Produk Perabot"}]'::jsonb,
            6,
            'Rumah
Majalah produk furnitur dan produk perabot rumah, jurnal produk furnitur dan produk perabot rumah, buletin produk furnitur dan produk
perabot rumah masuk ke kelas ini.
Konstruksi Furnitur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '685.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '685.1',
            'Pembuatan Pelana dan Pakaian Kuda',
            NULL,
            '685.1 Pembuatan Pelana dan Pakaian Kuda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '685' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":7,"raw_title":"685.1 Pembuatan Pelana dan Pakaian Kuda"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '685.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '685.2',
            'Produk Pakaian dan Aksesoris dari Kulit dan Bulu',
            NULL,
            '685.2 Produk Pakaian dan Aksesoris dari Kulit dan Bulu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '685' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"exclusion_note","text":"Jangan digunakan untuk produksi pakaian dan produksi aksesoris bukan dari kulit; kelaskan di 687."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":7,"raw_title":"685.2 Produk Pakaian dan Aksesoris dari Kulit dan Bulu"}]'::jsonb,
            7,
            'Jangan digunakan untuk produksi pakaian dan produksi aksesoris bukan dari kulit; kelaskan di 687.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '685.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '685.3',
            'Produk Alas Kaki dari Kulit dan Bulu',
            NULL,
            '685.3 Produk Alas Kaki dari Kulit dan Bulu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '685' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Sepatu kulit, sandal kulit, boot kulit, dan lain-lain masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":7,"raw_title":"685.3 Produk Alas Kaki dari Kulit dan Bulu"}]'::jsonb,
            7,
            'Sepatu kulit, sandal kulit, boot kulit, dan lain-lain masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '685.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '685.4',
            'Produk Sarung Tangan dari Kulit dan Bulu',
            NULL,
            '685.4 Produk Sarung Tangan dari Kulit dan Bulu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '685' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":7,"raw_title":"685.4 Produk Sarung Tangan dari Kulit dan Bulu"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '685.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '685.51',
            'Produk Kopor dan Tas Tangan',
            NULL,
            '685.51 Produk Kopor dan Tas Tangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '685' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Pembuatan tas dari kulit dan bulu masuk ke kelas ini."},{"type":"note","text":"Begitu juga dompet kulit."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":7,"raw_title":"685.51 Produk Kopor dan Tas Tangan"}]'::jsonb,
            7,
            'Pembuatan tas dari kulit dan bulu masuk ke kelas ini.
Begitu juga dompet kulit.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '685.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '685.53',
            'Produk Peralatan Kemping, Produk Peralatan Berkemah',
            NULL,
            '685.53 Produk Peralatan Kemping, Produk Peralatan Berkemah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '685' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produksi Percetakan dan Aktivitas yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":8,"raw_title":"685.53 Produk Peralatan Kemping, Produk Peralatan Berkemah"}]'::jsonb,
            8,
            'Produksi Percetakan dan Aktivitas yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '686.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '686.1',
            'Penemuan Percetakan',
            NULL,
            '686.1 Penemuan Percetakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Penemuan mesin cetak masuk ke kelas ini."},{"type":"note","text":"Mesin cetak Guttenberg masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":8,"raw_title":"686.1 Penemuan Percetakan"}]'::jsonb,
            8,
            'Penemuan mesin cetak masuk ke kelas ini.
Mesin cetak Guttenberg masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '686.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '686.2',
            'Percetakan',
            NULL,
            '686.2 Percetakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Percetakan dengan huruf Latin, percetakan dengan huruf non-Latin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":8,"raw_title":"686.2 Percetakan"}]'::jsonb,
            8,
            'Percetakan dengan huruf Latin, percetakan dengan huruf non-Latin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '686.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '686.3',
            'Penjilidan Buku',
            NULL,
            '686.3 Penjilidan Buku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":9,"raw_title":"686.3 Penjilidan Buku"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '686.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '686.4',
            'Produksi Fotokopi',
            NULL,
            '686.4 Produksi Fotokopi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Karya interdisipliner tentang fotokopi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":9,"raw_title":"686.4 Produksi Fotokopi"}]'::jsonb,
            9,
            'Karya interdisipliner tentang fotokopi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '687.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '687.1',
            'Produksi Garmen Tertentu',
            NULL,
            '687.1 Produksi Garmen Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":9,"raw_title":"687.1 Produksi Garmen Tertentu"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '687.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '687.2',
            'Produksi Pakaian Dalam',
            NULL,
            '687.2 Produksi Pakaian Dalam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":10,"raw_title":"687.2 Produksi Pakaian Dalam"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '687.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '687.3',
            'Produksi Kaus Kaki',
            NULL,
            '687.3 Produksi Kaus Kaki',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produksi stocking masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":10,"raw_title":"687.3 Produksi Kaus Kaki"}]'::jsonb,
            10,
            'Produksi stocking masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '687.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '687.4',
            'Produksi Penutup Kepala',
            NULL,
            '687.4 Produksi Penutup Kepala',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":10,"raw_title":"687.4 Produksi Penutup Kepala"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '687.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '687.8',
            'Produksi Perlengkapan dan Bahan-bahan Menjahit',
            NULL,
            '687.8 Produksi Perlengkapan dan Bahan-bahan Menjahit',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":10,"raw_title":"687.8 Produksi Perlengkapan dan Bahan-bahan Menjahit"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '688.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '688.1',
            'Produksi Model dan Miniatur',
            NULL,
            '688.1 Produksi Model dan Miniatur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '688' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Karya interdisipliner tentang model dan miniatur masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya interdisipliner tentang prototipe."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":10,"raw_title":"688.1 Produksi Model dan Miniatur"}]'::jsonb,
            10,
            'Karya interdisipliner tentang model dan miniatur masuk ke kelas ini.
Begitu juga karya interdisipliner tentang prototipe.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '688.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '688.2',
            'Produksi Perhiasan untuk Pakaian',
            NULL,
            '688.2 Produksi Perhiasan untuk Pakaian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '688' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Karya interdisipliner tentang pembuatan perhiasan untuk pakaian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":10,"raw_title":"688.2 Produksi Perhiasan untuk Pakaian"}]'::jsonb,
            10,
            'Karya interdisipliner tentang pembuatan perhiasan untuk pakaian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '688.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '688.4',
            'Produksi Alat-alat untuk Perokok',
            NULL,
            '688.4 Produksi Alat-alat untuk Perokok',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '688' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produksi asbak, pipa rokok, kotak rokok, shisha/rokok Arab masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":10,"raw_title":"688.4 Produksi Alat-alat untuk Perokok"}]'::jsonb,
            10,
            'Produksi asbak, pipa rokok, kotak rokok, shisha/rokok Arab masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '688.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '688.5',
            'Produksi Alat-alat Tata Rias, Produksi Alat-alat Kerapian',
            NULL,
            '688.5 Produksi Alat-alat Tata Rias, Produksi Alat-alat Kerapian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '688' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produksi sisir, pencukur, pisau cukur, silet cukur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":10,"raw_title":"688.5 Produksi Alat-alat Tata Rias, Produksi Alat-alat Kerapian"}]'::jsonb,
            10,
            'Produksi sisir, pencukur, pisau cukur, silet cukur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '688.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '688.6',
            'Produksi Kereta Dorong',
            NULL,
            '688.6 Produksi Kereta Dorong',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '688' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":10,"raw_title":"688.6 Produksi Kereta Dorong"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '688.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '688.7',
            'Produksi Perlengkapan Rekreatif',
            NULL,
            '688.7 Produksi Perlengkapan Rekreatif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '688' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":11,"raw_title":"688.7 Produksi Perlengkapan Rekreatif"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '688.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '688.8',
            'Teknologi Pengepakan, Teknik Pengepakan, Tas',
            NULL,
            '688.8 Teknologi Pengepakan, Teknik Pengepakan, Tas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '688' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Teknik mengepak, teknik membungkus masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":11,"raw_title":"688.8 Teknologi Pengepakan, Teknik Pengepakan, Tas"}]'::jsonb,
            11,
            'Teknik mengepak, teknik membungkus masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.11',
            'Alat-alat Pengukur Waktu',
            NULL,
            '681.11 Alat-alat Pengukur Waktu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Jam pasir, jam matahari masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":2,"raw_title":"681.11 Alat-alat Pengukur Waktu"}]'::jsonb,
            2,
            'Jam pasir, jam matahari masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.14',
            'Mesin Hitung, Mesin Penjumlah',
            NULL,
            '681.14 Mesin Hitung, Mesin Penjumlah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Mesin kasir, mesin voting, mesin sortir masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":3,"raw_title":"681.14 Mesin Hitung, Mesin Penjumlah"}]'::jsonb,
            3,
            'Mesin kasir, mesin voting, mesin sortir masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.112',
            'Bagian-bagian dari Jam',
            NULL,
            '681.112 Bagian-bagian dari Jam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":2,"raw_title":"681.112 Bagian-bagian dari Jam"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.113',
            'Jam',
            NULL,
            '681.113 Jam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Karya interdisipliner tentang jam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":2,"raw_title":"681.113 Jam"}]'::jsonb,
            2,
            'Karya interdisipliner tentang jam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.114'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.114',
            'Arloji, Jam Tangan',
            NULL,
            '681.114 Arloji, Jam Tangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Karya interdisipliner tentang arloji dan jam tangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":2,"raw_title":"681.114 Arloji, Jam Tangan"}]'::jsonb,
            2,
            'Karya interdisipliner tentang arloji dan jam tangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.115',
            'Jam Pneumatik',
            NULL,
            '681.115 Jam Pneumatik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":2,"raw_title":"681.115 Jam Pneumatik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.116'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.116',
            'Jam Listrik',
            NULL,
            '681.116 Jam Listrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":2,"raw_title":"681.116 Jam Listrik"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.118'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.118',
            'Kronograf, Kronometer, Kronoskop',
            NULL,
            '681.118 Kronograf, Kronometer, Kronoskop',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Metronom, stopwatch, takometer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":2,"raw_title":"681.118 Kronograf, Kronometer, Kronoskop"}]'::jsonb,
            2,
            'Metronom, stopwatch, takometer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.145'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.145',
            'Kalkulator',
            NULL,
            '681.145 Kalkulator',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":3,"raw_title":"681.145 Kalkulator"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.753'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.753',
            'Produksi Instrumen Fisika, Produksi Peralatan Fisika',
            NULL,
            '681.753 Produksi Instrumen Fisika, Produksi Peralatan Fisika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":3,"raw_title":"681.753 Produksi Instrumen Fisika, Produksi Peralatan Fisika"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.754'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.754',
            'Produksi Instrumen Kimia, Produksi Peralatan Kimia',
            NULL,
            '681.754 Produksi Instrumen Kimia, Produksi Peralatan Kimia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":3,"raw_title":"681.754 Produksi Instrumen Kimia, Produksi Peralatan Kimia"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.755'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.755',
            'Produksi Instrumen Geologi, Produksi Peralatan Geologi',
            NULL,
            '681.755 Produksi Instrumen Geologi, Produksi Peralatan Geologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":3,"raw_title":"681.755 Produksi Instrumen Geologi, Produksi Peralatan Geologi"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.757'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.757',
            'Produksi Instrumen Biologi, Produksi Peralatan Biologi',
            NULL,
            '681.757 Produksi Instrumen Biologi, Produksi Peralatan Biologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":3,"raw_title":"681.757 Produksi Instrumen Biologi, Produksi Peralatan Biologi"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.761'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.761',
            'Produksi Peralatan Kedokteran dan Kesehatan',
            NULL,
            '681.761 Produksi Peralatan Kedokteran dan Kesehatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.76' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":4,"raw_title":"681.761 Produksi Peralatan Kedokteran dan Kesehatan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.763'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.763',
            'Produksi Peralatan Pertanian',
            NULL,
            '681.763 Produksi Peralatan Pertanian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.76' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produksi peralatan perkebunan, produksi peralatan peternakan, produksi peralatan perikanan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":4,"raw_title":"681.763 Produksi Peralatan Pertanian"}]'::jsonb,
            4,
            'Produksi peralatan perkebunan, produksi peralatan peternakan, produksi peralatan perikanan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.766'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.766',
            'Produksi Peralatan Teknologi Kimia',
            NULL,
            '681.766 Produksi Peralatan Teknologi Kimia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.76' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produksi peralatan teknologi makanan dan minuman, produksi peralatan teknologi petroleum dan industri gas, produksi peralatan"},{"type":"note","text":"teknologi keramik, produksi peralatan teknologi plastik, produksi peralatan teknologi metalurgi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":4,"raw_title":"681.766 Produksi Peralatan Teknologi Kimia"}]'::jsonb,
            4,
            'Produksi peralatan teknologi makanan dan minuman, produksi peralatan teknologi petroleum dan industri gas, produksi peralatan
teknologi keramik, produksi peralatan teknologi plastik, produksi peralatan teknologi metalurgi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '681.767'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '681.767',
            'Produksi Peralatan Teknologi Non Kimia',
            NULL,
            '681.767 Produksi Peralatan Teknologi Non Kimia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '681.76' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produksi peralatan teknologi logam, produksi peralatan teknologi kayu dan kertas, produksi peralatan teknologi tekstil dan pakaian"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":4,"raw_title":"681.767 Produksi Peralatan Teknologi Non Kimia"}]'::jsonb,
            4,
            'Produksi peralatan teknologi logam, produksi peralatan teknologi kayu dan kertas, produksi peralatan teknologi tekstil dan pakaian
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '683.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '683.82',
            'Produksi Peralatan Dapur, Produksi Perkakas Dapur',
            NULL,
            '683.82 Produksi Peralatan Dapur, Produksi Perkakas Dapur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '683.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":6,"raw_title":"683.82 Produksi Peralatan Dapur, Produksi Perkakas Dapur"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '683.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '683.83',
            'Perlengkapan Listrik Rumah Tangga, Produksi Perlengkapan Listrik Rumah Tangga',
            NULL,
            '683.83 Perlengkapan Listrik Rumah Tangga, Produksi Perlengkapan Listrik Rumah Tangga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '683.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":6,"raw_title":"683.83 Perlengkapan Listrik Rumah Tangga, Produksi Perlengkapan Listrik Rumah Tangga"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '683.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '683.88',
            'Produksi Perlengkapan Berat Rumah Tangga',
            NULL,
            '683.88 Produksi Perlengkapan Berat Rumah Tangga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '683.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produksi pengelola sampah, mesin cuci, pemanas rumah tangga masuk ke kelas ini."},{"type":"note","text":"Begitu juga produksi alat-alat elektronik rumah tangga."},{"type":"note","text":"Produk Furnitur dan Produk Perabot Rumah"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":6,"raw_title":"683.88 Produksi Perlengkapan Berat Rumah Tangga"}]'::jsonb,
            6,
            'Produksi pengelola sampah, mesin cuci, pemanas rumah tangga masuk ke kelas ini.
Begitu juga produksi alat-alat elektronik rumah tangga.
Produk Furnitur dan Produk Perabot Rumah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '683.401'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '683.401',
            'Desain Senjata Api Ringan',
            NULL,
            '683.401 Desain Senjata Api Ringan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '683.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":5,"raw_title":"683.401 Desain Senjata Api Ringan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '683.403'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '683.403',
            'Perawatan dan Perbaikan Senjata Api Ringan',
            NULL,
            '683.403 Perawatan dan Perbaikan Senjata Api Ringan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '683.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":5,"raw_title":"683.403 Perawatan dan Perbaikan Senjata Api Ringan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '683.422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '683.422',
            'Senapan',
            NULL,
            '683.422 Senapan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '683.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Karya interdisipliner tentang senapan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":5,"raw_title":"683.422 Senapan"}]'::jsonb,
            5,
            'Karya interdisipliner tentang senapan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '683.426'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '683.426',
            'Shotgun',
            NULL,
            '683.426 Shotgun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '683.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Karya interdisipliner tentang shotgun masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":5,"raw_title":"683.426 Shotgun"}]'::jsonb,
            5,
            'Karya interdisipliner tentang shotgun masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '683.432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '683.432',
            'Pistol',
            NULL,
            '683.432 Pistol',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '683.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Karya interdisipliner tentang pistol masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":5,"raw_title":"683.432 Pistol"}]'::jsonb,
            5,
            'Karya interdisipliner tentang pistol masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '683.436'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '683.436',
            'Revolver',
            NULL,
            '683.436 Revolver',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '683.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Karya interdisipliner tentang revolver masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":5,"raw_title":"683.436 Revolver"}]'::jsonb,
            5,
            'Karya interdisipliner tentang revolver masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '683.80288'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '683.80288',
            'Perawatan dan Perbaikan Perkakas dan Perlengkapan Rumah Tangga',
            NULL,
            '683.80288 Perawatan dan Perbaikan Perkakas dan Perlengkapan Rumah Tangga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '683.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":6,"raw_title":"683.80288 Perawatan dan Perbaikan Perkakas dan Perlengkapan Rumah Tangga"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '685.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '685.32',
            'Produk Alas Kaki dari Kayu',
            NULL,
            '685.32 Produk Alas Kaki dari Kayu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '685.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Klompen, bakiak, selop masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":7,"raw_title":"685.32 Produk Alas Kaki dari Kayu"}]'::jsonb,
            7,
            'Klompen, bakiak, selop masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '686.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '686.22',
            'Tipografi',
            NULL,
            '686.22 Tipografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '686.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Typographic: seni cetak dan tata huruf."},{"type":"note","text":"Layout buku, desain halaman buku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":8,"raw_title":"686.22 Tipografi"}]'::jsonb,
            8,
            'Typographic: seni cetak dan tata huruf.
Layout buku, desain halaman buku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '686.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '686.23',
            'Teknik Mencetak dengan Mesin Press',
            NULL,
            '686.23 Teknik Mencetak dengan Mesin Press',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '686.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Oplah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":8,"raw_title":"686.23 Teknik Mencetak dengan Mesin Press"}]'::jsonb,
            8,
            'Oplah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '686.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '686.28',
            'Percetakan Bahan Khusus',
            NULL,
            '686.28 Percetakan Bahan Khusus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '686.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Percetakan huruf Braille, percetakan lainnya masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":9,"raw_title":"686.28 Percetakan Bahan Khusus"}]'::jsonb,
            9,
            'Percetakan huruf Braille, percetakan lainnya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '686.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '686.42',
            'Cetak Biru',
            NULL,
            '686.42 Cetak Biru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '686.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":9,"raw_title":"686.42 Cetak Biru"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '686.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '686.43',
            'Produksi Mikroform',
            NULL,
            '686.43 Produksi Mikroform',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '686.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produksi bahan cetak bentuk mikro masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":9,"raw_title":"686.43 Produksi Mikroform"}]'::jsonb,
            9,
            'Produksi bahan cetak bentuk mikro masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '686.442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '686.442',
            'Produksi Zerografi',
            NULL,
            '686.442 Produksi Zerografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '686.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Karya interdisipliner tentang zerografi masuk ke kelas ini."},{"type":"note","text":"Produksi Pakaian dan Produksi Aksesoris Pakaian"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":9,"raw_title":"686.442 Produksi Zerografi"}]'::jsonb,
            9,
            'Karya interdisipliner tentang zerografi masuk ke kelas ini.
Produksi Pakaian dan Produksi Aksesoris Pakaian'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '686.2314'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '686.2314',
            'Teknik Mencetak dengan Pelat',
            NULL,
            '686.2314 Teknik Mencetak dengan Pelat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '686.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":8,"raw_title":"686.2314 Teknik Mencetak dengan Pelat"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '686.2315'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '686.2315',
            'Teknik Litografi',
            NULL,
            '686.2315 Teknik Litografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '686.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Litografi: cetakan dari batu atau logam yang ditulisi atau digambari."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":8,"raw_title":"686.2315 Teknik Litografi"}]'::jsonb,
            8,
            'Litografi: cetakan dari batu atau logam yang ditulisi atau digambari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '686.2316'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '686.2316',
            'Teknik Stensil, Sablon',
            NULL,
            '686.2316 Teknik Stensil, Sablon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '686.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":9,"raw_title":"686.2316 Teknik Stensil, Sablon"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '687.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '687.19',
            'Produksi Aksesoris Pakaian',
            NULL,
            '687.19 Produksi Aksesoris Pakaian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '687.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":10,"raw_title":"687.19 Produksi Aksesoris Pakaian"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '688.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '688.72',
            'Produksi Mainan',
            NULL,
            '688.72 Produksi Mainan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '688.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Produksi boneka masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":11,"raw_title":"688.72 Produksi Mainan"}]'::jsonb,
            11,
            'Produksi boneka masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '688.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '688.74',
            'Produksi Perlengkapan untuk Olahraga Dalam Ruangan',
            NULL,
            '688.74 Produksi Perlengkapan untuk Olahraga Dalam Ruangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '688.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":11,"raw_title":"688.74 Produksi Perlengkapan untuk Olahraga Dalam Ruangan"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '688.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '688.75',
            'Produksi Perlengkapan untuk Permainan Untung-untungan',
            NULL,
            '688.75 Produksi Perlengkapan untuk Permainan Untung-untungan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '688.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":11,"raw_title":"688.75 Produksi Perlengkapan untuk Permainan Untung-untungan"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '688.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '688.76',
            'Produksi Perlengkapan untuk Olahraga Luar Ruangan',
            NULL,
            '688.76 Produksi Perlengkapan untuk Olahraga Luar Ruangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '688.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":11,"raw_title":"688.76 Produksi Perlengkapan untuk Olahraga Luar Ruangan"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '688.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '688.78',
            'Produksi Perlengkapan untuk Olahraga Balap Hewan',
            NULL,
            '688.78 Produksi Perlengkapan untuk Olahraga Balap Hewan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '688.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":11,"raw_title":"688.78 Produksi Perlengkapan untuk Olahraga Balap Hewan"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '688.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '688.79',
            'Produksi Perlengkapan untuk Memancing, Berburu, Menembak',
            NULL,
            '688.79 Produksi Perlengkapan untuk Memancing, Berburu, Menembak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '688.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Produksi untuk Keperluan Khusus"},{"type":"note","text":"Alat pancing masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 680-689.pdf","page":11,"raw_title":"688.79 Produksi Perlengkapan untuk Memancing, Berburu, Menembak"}]'::jsonb,
            11,
            'Alat pancing masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 680–689 (Manufaktur untuk Keperluan Khusus & Kerajinan) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
