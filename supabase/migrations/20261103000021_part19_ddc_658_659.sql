-- ====================================================================
-- Maktabah Elektronik — DDC 658–659 (Manajemen Umum, Distribusi & Periklanan) (Bagian 19 dari 24)
-- Total Entri: 126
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658',
            'Manajemen Umum',
            NULL,
            '658 Manajemen Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen bisnis umum, manajemen industri umum masuk ke kelas ini."},{"type":"note","text":"Begitu juga dasar-dasar manajemen."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen keamanan bisnis; kelaskan di 658.47."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":10,"raw_title":"658 Manajemen Umum"}]'::jsonb,
            10,
            'Manajemen bisnis umum, manajemen industri umum masuk ke kelas ini.
Begitu juga dasar-dasar manajemen.
Jangan digunakan untuk manajemen keamanan bisnis; kelaskan di 658.47.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '659'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '659',
            'Periklanan dan Kehumasan',
            NULL,
            '659 Periklanan dan Kehumasan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '650' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Publisitas masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk periklanan saja; kelaskan di 659.1."},{"type":"exclusion_note","text":"Jangan digunakan untuk kemuhasan saja; kelaskan di 659.2."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":22,"raw_title":"659 Periklanan dan Kehumasan"}]'::jsonb,
            22,
            'Publisitas masuk ke kelas ini.
Jangan digunakan untuk periklanan saja; kelaskan di 659.1.
Jangan digunakan untuk kemuhasan saja; kelaskan di 659.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.001',
            'Filsafat dan Teori Manajemen',
            NULL,
            '658.001 Filsafat dan Teori Manajemen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":10,"raw_title":"658.001 Filsafat dan Teori Manajemen"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.1',
            'Manajemen Organisasi dan Manajemen Keuangan',
            NULL,
            '658.1 Manajemen Organisasi dan Manajemen Keuangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen organisasi dan manajemen keuangan atau manajemen organisasi saja masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen keuangan saja; kelaskan di 658.15."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen organisasi eksekutif; kelaskan di 658.402."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen organisasi produksi; kelaskan di 658.51."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":12,"raw_title":"658.1 Manajemen Organisasi dan Manajemen Keuangan"}]'::jsonb,
            12,
            'Manajemen organisasi dan manajemen keuangan atau manajemen organisasi saja masuk ke kelas ini.
Jangan digunakan untuk manajemen keuangan saja; kelaskan di 658.15.
Jangan digunakan untuk manajemen organisasi eksekutif; kelaskan di 658.402.
Jangan digunakan untuk manajemen organisasi produksi; kelaskan di 658.51.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.001 - 658.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.001 - 658.009',
            'Subdivisi Standar dari Manajemen',
            NULL,
            '658.001 - 658.009 Subdivisi Standar dari Manajemen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":10,"raw_title":"658.001 - 658.009 Subdivisi Standar dari Manajemen"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.02',
            'Manajemen Perusahaan dengan Ukuran Tertentu',
            NULL,
            '658.02 Manajemen Perusahaan dengan Ukuran Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Karya komprehensif tentang manajemen perusahaan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen keuangan perusahaan; kelaskan di 658.159."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":11,"raw_title":"658.02 Manajemen Perusahaan dengan Ukuran Tertentu"}]'::jsonb,
            11,
            'Karya komprehensif tentang manajemen perusahaan masuk ke kelas ini.
Jangan digunakan untuk manajemen keuangan perusahaan; kelaskan di 658.159.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.2',
            'Manajemen Pabrik, Manajemen Gedung-gedung, Manajemen Gedung dan Bangunan',
            NULL,
            '658.2 Manajemen Pabrik, Manajemen Gedung-gedung, Manajemen Gedung dan Bangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":13,"raw_title":"658.2 Manajemen Pabrik, Manajemen Gedung-gedung, Manajemen Gedung dan Bangunan"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.003',
            'Kamus Manajemen, Ensiklopedia Manajemen, Konkordans Manajemen',
            NULL,
            '658.003 Kamus Manajemen, Ensiklopedia Manajemen, Konkordans Manajemen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":10,"raw_title":"658.003 Kamus Manajemen, Ensiklopedia Manajemen, Konkordans Manajemen"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.3',
            'Manajemen Personalia, Manajemen Sumber Daya Manusia, Manajemen SDM',
            NULL,
            '658.3 Manajemen Personalia, Manajemen Sumber Daya Manusia, Manajemen SDM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Karya komprehensif tentang manajemen personalia dan manajemen sumber daya manusia masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen eksekutif sumber daya manusia; kelaskan di 658.407."},{"type":"note","text":"Begitu juga manajemen pegawai, manajemen kepegawaian, manajemen karyawan."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":13,"raw_title":"658.3 Manajemen Personalia, Manajemen Sumber Daya Manusia, Manajemen SDM"}]'::jsonb,
            13,
            'Karya komprehensif tentang manajemen personalia dan manajemen sumber daya manusia masuk ke kelas ini.
Jangan digunakan untuk manajemen eksekutif sumber daya manusia; kelaskan di 658.407.
Begitu juga manajemen pegawai, manajemen kepegawaian, manajemen karyawan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.04',
            'Manajemen Organisasi Tertentu',
            NULL,
            '658.04 Manajemen Organisasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang manajemen organisasi; kelaskan di 658.1."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":11,"raw_title":"658.04 Manajemen Organisasi Tertentu"}]'::jsonb,
            11,
            'Jangan digunakan untuk karya komprehensif tentang manajemen organisasi; kelaskan di 658.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.4',
            'Manajemen Eksekutif',
            NULL,
            '658.4 Manajemen Eksekutif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Fungsi dan kekuasaan manajemen eksekutif tingkat atas dan menengah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":15,"raw_title":"658.4 Manajemen Eksekutif"}]'::jsonb,
            15,
            'Fungsi dan kekuasaan manajemen eksekutif tingkat atas dan menengah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.005',
            'Terbitan Berseri Manajemen, Terbitan Berkala Manajemen',
            NULL,
            '658.005 Terbitan Berseri Manajemen, Terbitan Berkala Manajemen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Majalah manajemen, jurnal manajemen, buletin manajemen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":10,"raw_title":"658.005 Terbitan Berseri Manajemen, Terbitan Berkala Manajemen"}]'::jsonb,
            10,
            'Majalah manajemen, jurnal manajemen, buletin manajemen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.05',
            'Pengolahan dan Analisa Data Manajemen',
            NULL,
            '658.05 Pengolahan dan Analisa Data Manajemen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Proses komputerisasi manajemen masuk ke kelas ini."},{"type":"note","text":"Manajemen Organisasi dan Manajemen Keuangan"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":11,"raw_title":"658.05 Pengolahan dan Analisa Data Manajemen"}]'::jsonb,
            11,
            'Proses komputerisasi manajemen masuk ke kelas ini.
Manajemen Organisasi dan Manajemen Keuangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.5',
            'Manajemen Produksi',
            NULL,
            '658.5 Manajemen Produksi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen produk, manajemen operasi dan produksi, manajemen produksi dan operasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":18,"raw_title":"658.5 Manajemen Produksi"}]'::jsonb,
            18,
            'Manajemen produk, manajemen operasi dan produksi, manajemen produksi dan operasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.007',
            'Pendidikan Manajemen, Pelatihan Manajemen',
            NULL,
            '658.007 Pendidikan Manajemen, Pelatihan Manajemen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":10,"raw_title":"658.007 Pendidikan Manajemen, Pelatihan Manajemen"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.7',
            'Manajemen Persediaan',
            NULL,
            '658.7 Manajemen Persediaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen material, manajemen bahan-bahan, manajemen logistik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":18,"raw_title":"658.7 Manajemen Persediaan"}]'::jsonb,
            18,
            'Manajemen material, manajemen bahan-bahan, manajemen logistik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.8',
            'Manajemen Perdagangan, Manajemen Distribusi',
            NULL,
            '658.8 Manajemen Perdagangan, Manajemen Distribusi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen distribusi barang dan jasa, manajemen layanan pemasaran masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen pemasaran; kelaskan di 658.81."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":19,"raw_title":"658.8 Manajemen Perdagangan, Manajemen Distribusi"}]'::jsonb,
            19,
            'Manajemen distribusi barang dan jasa, manajemen layanan pemasaran masuk ke kelas ini.
Jangan digunakan untuk manajemen pemasaran; kelaskan di 658.81.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.009',
            'Sejarah Bisnis, Lokasi Geografis Tertentu Manajemen',
            NULL,
            '658.009 Sejarah Bisnis, Lokasi Geografis Tertentu Manajemen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: manajemen di Indonesia 658.009598, sejarah manajemen di Indonesia 658.009598."},{"type":"note","text":"Manajemen Perusahaan"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":10,"raw_title":"658.009 Sejarah Bisnis, Lokasi Geografis Tertentu Manajemen"}]'::jsonb,
            10,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: manajemen di Indonesia 658.009598, sejarah manajemen di Indonesia 658.009598.
Manajemen Perusahaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.0025',
            'Direktori Manajemen',
            NULL,
            '658.0025 Direktori Manajemen',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":10,"raw_title":"658.0025 Direktori Manajemen"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.3001 - 658.3009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.3001 - 658.3009',
            'Subdivisi Standar dari Manajemen Personalia',
            NULL,
            '658.3001 - 658.3009 Subdivisi Standar dari Manajemen Personalia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":14,"raw_title":"658.3001 - 658.3009 Subdivisi Standar dari Manajemen Personalia"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.8001 - 658.8009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.8001 - 658.8009',
            'Subdivisi Standar dari Manajemen Perdagangan',
            NULL,
            '658.8001 - 658.8009 Subdivisi Standar dari Manajemen Perdagangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":19,"raw_title":"658.8001 - 658.8009 Subdivisi Standar dari Manajemen Perdagangan"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '659.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '659.1',
            'Periklanan, Reklame, Pariwara, Iklan, Sponsor',
            NULL,
            '659.1 Periklanan, Reklame, Pariwara, Iklan, Sponsor',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '659' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":22,"raw_title":"659.1 Periklanan, Reklame, Pariwara, Iklan, Sponsor"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '659.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '659.2',
            'Kehumasan, Humas, Hubungan Masyarakat',
            NULL,
            '659.2 Kehumasan, Humas, Hubungan Masyarakat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '659' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen kehumasan, manajemen humas, manajemen hubungan masyakat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":23,"raw_title":"659.2 Kehumasan, Humas, Hubungan Masyarakat"}]'::jsonb,
            23,
            'Manajemen kehumasan, manajemen humas, manajemen hubungan masyakat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.11',
            'Permulaan Perusahaan Bisnis',
            NULL,
            '658.11 Permulaan Perusahaan Bisnis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen perusahaan baru masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":12,"raw_title":"658.11 Permulaan Perusahaan Bisnis"}]'::jsonb,
            12,
            'Manajemen perusahaan baru masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.15',
            'Manajemen Keuangan',
            NULL,
            '658.15 Manajemen Keuangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":12,"raw_title":"658.15 Manajemen Keuangan"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.16',
            'Reorganisasi Perusahaan',
            NULL,
            '658.16 Reorganisasi Perusahaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":13,"raw_title":"658.16 Reorganisasi Perusahaan"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.21',
            'Manajemen Lokasi Pabrik, Manajemen Lokasi Gedung',
            NULL,
            '658.21 Manajemen Lokasi Pabrik, Manajemen Lokasi Gedung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":13,"raw_title":"658.21 Manajemen Lokasi Pabrik, Manajemen Lokasi Gedung"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.022',
            'Manajemen Perusahaan Kecil',
            NULL,
            '658.022 Manajemen Perusahaan Kecil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":11,"raw_title":"658.022 Manajemen Perusahaan Kecil"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.023'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.023',
            'Manajemen Perusahaan Besar',
            NULL,
            '658.023 Manajemen Perusahaan Besar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":11,"raw_title":"658.023 Manajemen Perusahaan Besar"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.27',
            'Manajemen Perlengkapan, Manajemen Peralatan',
            NULL,
            '658.27 Manajemen Perlengkapan, Manajemen Peralatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen Personalia, Manajemen Sumber Daya Manusia"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":13,"raw_title":"658.27 Manajemen Perlengkapan, Manajemen Peralatan"}]'::jsonb,
            13,
            'Manajemen Personalia, Manajemen Sumber Daya Manusia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.31',
            'Bagian-bagian Manajemen Personalia',
            NULL,
            '658.31 Bagian-bagian Manajemen Personalia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":14,"raw_title":"658.31 Bagian-bagian Manajemen Personalia"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.32',
            'Manajemen Kompensasi, Administrasi Upah dan Gaji',
            NULL,
            '658.32 Manajemen Kompensasi, Administrasi Upah dan Gaji',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Bonus dan tunjangan masuk ke kelas ini."},{"type":"note","text":"Begitu juga tunjangan hari raya/THR, gaji ke-13."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":15,"raw_title":"658.32 Manajemen Kompensasi, Administrasi Upah dan Gaji"}]'::jsonb,
            15,
            'Bonus dan tunjangan masuk ke kelas ini.
Begitu juga tunjangan hari raya/THR, gaji ke-13.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.38',
            'Kesejahteraan Kepegawaian',
            NULL,
            '658.38 Kesejahteraan Kepegawaian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Kesejahteraan pegawai, kesejahteraan karyawan masuk ke kelas ini."},{"type":"note","text":"Manajemen Eksekutif"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":15,"raw_title":"658.38 Kesejahteraan Kepegawaian"}]'::jsonb,
            15,
            'Kesejahteraan pegawai, kesejahteraan karyawan masuk ke kelas ini.
Manajemen Eksekutif'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.041'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.041',
            'Manajemen Perusahaan Pribadi',
            NULL,
            '658.041 Manajemen Perusahaan Pribadi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":11,"raw_title":"658.041 Manajemen Perusahaan Pribadi"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.42',
            'Manajemen Tingkat Atas',
            NULL,
            '658.42 Manajemen Tingkat Atas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Direktur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":17,"raw_title":"658.42 Manajemen Tingkat Atas"}]'::jsonb,
            17,
            'Direktur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.43',
            'Manajemen Tingkat Pertengahan',
            NULL,
            '658.43 Manajemen Tingkat Pertengahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":17,"raw_title":"658.43 Manajemen Tingkat Pertengahan"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.045'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.045',
            'Manajemen Korporasi',
            NULL,
            '658.045 Manajemen Korporasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":11,"raw_title":"658.045 Manajemen Korporasi"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.45',
            'Manajemen Komunikasi',
            NULL,
            '658.45 Manajemen Komunikasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":17,"raw_title":"658.45 Manajemen Komunikasi"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.046'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.046',
            'Kombinasi Manajemen',
            NULL,
            '658.046 Kombinasi Manajemen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen holding company, konglomerasi/konglomerat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":11,"raw_title":"658.046 Kombinasi Manajemen"}]'::jsonb,
            11,
            'Manajemen holding company, konglomerasi/konglomerat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.46',
            'Manajemen Konsultan, Manajemen Konsultasi',
            NULL,
            '658.46 Manajemen Konsultan, Manajemen Konsultasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Nasihat manajemen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":17,"raw_title":"658.46 Manajemen Konsultan, Manajemen Konsultasi"}]'::jsonb,
            17,
            'Nasihat manajemen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.047'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.047',
            'Manajemen Koperasi',
            NULL,
            '658.047 Manajemen Koperasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":11,"raw_title":"658.047 Manajemen Koperasi"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.47',
            'Manajemen Keamanan Bisnis',
            NULL,
            '658.47 Manajemen Keamanan Bisnis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen Produksi"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":18,"raw_title":"658.47 Manajemen Keamanan Bisnis"}]'::jsonb,
            18,
            'Manajemen Produksi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.048'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.048',
            'Manajemen Organisasi Nirlaba',
            NULL,
            '658.048 Manajemen Organisasi Nirlaba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen keuangan organisasi nirlaba; kelaskan di 658.159."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":11,"raw_title":"658.048 Manajemen Organisasi Nirlaba"}]'::jsonb,
            11,
            'Jangan digunakan untuk manajemen keuangan organisasi nirlaba; kelaskan di 658.159.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.049'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.049',
            'Manajemen Perusahaan Internasional',
            NULL,
            '658.049 Manajemen Perusahaan Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":11,"raw_title":"658.049 Manajemen Perusahaan Internasional"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.51',
            'Manajemen Organisasi Produksi',
            NULL,
            '658.51 Manajemen Organisasi Produksi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":18,"raw_title":"658.51 Manajemen Organisasi Produksi"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.53',
            'Rangkaian Produksi',
            NULL,
            '658.53 Rangkaian Produksi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":18,"raw_title":"658.53 Rangkaian Produksi"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.56',
            'Manajemen Analisa Produk',
            NULL,
            '658.56 Manajemen Analisa Produk',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":18,"raw_title":"658.56 Manajemen Analisa Produk"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.57',
            'Manajemen Riset dan Pengembangan',
            NULL,
            '658.57 Manajemen Riset dan Pengembangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Desain produk, penelitian produk, pengembangan produk masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":18,"raw_title":"658.57 Manajemen Riset dan Pengembangan"}]'::jsonb,
            18,
            'Desain produk, penelitian produk, pengembangan produk masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.0072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.0072',
            'Riset Penelitian Manajemen',
            NULL,
            '658.0072 Riset Penelitian Manajemen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":10,"raw_title":"658.0072 Riset Penelitian Manajemen"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.72',
            'Prosuremen, Usaha Mendapatkan Persediaan',
            NULL,
            '658.72 Prosuremen, Usaha Mendapatkan Persediaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Karya komprehensif tentang prosuremen masuk ke kelas ini."},{"type":"note","text":"Begitu juga manajemen pengadaan barang, manajemen pembelian barang."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":18,"raw_title":"658.72 Prosuremen, Usaha Mendapatkan Persediaan"}]'::jsonb,
            18,
            'Karya komprehensif tentang prosuremen masuk ke kelas ini.
Begitu juga manajemen pengadaan barang, manajemen pembelian barang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.78',
            'Pengawasan Internal Logistik',
            NULL,
            '658.78 Pengawasan Internal Logistik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Penyimpanan logistik, inventarisasi logistik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":19,"raw_title":"658.78 Pengawasan Internal Logistik"}]'::jsonb,
            19,
            'Penyimpanan logistik, inventarisasi logistik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.81',
            'Manajemen Pemasaran',
            NULL,
            '658.81 Manajemen Pemasaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen penjualan, rencana pemasaran, perkiraan penjualan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":20,"raw_title":"658.81 Manajemen Pemasaran"}]'::jsonb,
            20,
            'Manajemen penjualan, rencana pemasaran, perkiraan penjualan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.82',
            'Promosi Pemasaran, Promosi Penjualan',
            NULL,
            '658.82 Promosi Pemasaran, Promosi Penjualan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Pemberian hadiah, diskon, kupon, dan contoh barang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":20,"raw_title":"658.82 Promosi Pemasaran, Promosi Penjualan"}]'::jsonb,
            20,
            'Pemberian hadiah, diskon, kupon, dan contoh barang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.83',
            'Riset Penelitian Pemasaran, Analisis Pemasaran',
            NULL,
            '658.83 Riset Penelitian Pemasaran, Analisis Pemasaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Riset penelitian penjualan, analisis penjualan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":20,"raw_title":"658.83 Riset Penelitian Pemasaran, Analisis Pemasaran"}]'::jsonb,
            20,
            'Riset penelitian penjualan, analisis penjualan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.84',
            'Pemasaran Ekspor',
            NULL,
            '658.84 Pemasaran Ekspor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":21,"raw_title":"658.84 Pemasaran Ekspor"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.85',
            'Keahlian Pemasaran',
            NULL,
            '658.85 Keahlian Pemasaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Teknik keahlian menjualan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":21,"raw_title":"658.85 Keahlian Pemasaran"}]'::jsonb,
            21,
            'Teknik keahlian menjualan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.86',
            'Manajemen Pemasaran Grosir',
            NULL,
            '658.86 Manajemen Pemasaran Grosir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":21,"raw_title":"658.86 Manajemen Pemasaran Grosir"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.87',
            'Manajemen Jalur Pemasaran',
            NULL,
            '658.87 Manajemen Jalur Pemasaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Karya komprehensif tentang manajemen jalur pemasaran masuk ke kelas ini."},{"type":"note","text":"Begitu juga manajemen perdagangan eceran, manajemen toko, manajemen pusat pertokoan dan mal, manajemen bisnis franchise,"},{"type":"note","text":"manajemen waralaba, manajemen department store, manajemen factory outlet."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":21,"raw_title":"658.87 Manajemen Jalur Pemasaran"}]'::jsonb,
            21,
            'Karya komprehensif tentang manajemen jalur pemasaran masuk ke kelas ini.
Begitu juga manajemen perdagangan eceran, manajemen toko, manajemen pusat pertokoan dan mal, manajemen bisnis franchise,
manajemen waralaba, manajemen department store, manajemen factory outlet.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.88',
            'Manajemen Perkreditan',
            NULL,
            '658.88 Manajemen Perkreditan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Periklanan dan Kehumasan"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":21,"raw_title":"658.88 Manajemen Perkreditan"}]'::jsonb,
            21,
            'Periklanan dan Kehumasan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.151',
            'Manajemen Pengawasan Keuangan',
            NULL,
            '658.151 Manajemen Pengawasan Keuangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":12,"raw_title":"658.151 Manajemen Pengawasan Keuangan"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.152',
            'Manajemen Investasi, Manajemen Kapitalisasi, Manajemen Permodalan',
            NULL,
            '658.152 Manajemen Investasi, Manajemen Kapitalisasi, Manajemen Permodalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":12,"raw_title":"658.152 Manajemen Investasi, Manajemen Kapitalisasi, Manajemen Permodalan"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.153'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.153',
            'Manajemen Perpajakan, Manajemen Asuransi, Manajemen Donasi',
            NULL,
            '658.153 Manajemen Perpajakan, Manajemen Asuransi, Manajemen Donasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen pajak, manajemen sumbangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":12,"raw_title":"658.153 Manajemen Perpajakan, Manajemen Asuransi, Manajemen Donasi"}]'::jsonb,
            12,
            'Manajemen pajak, manajemen sumbangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.154'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.154',
            'Budjet, Anggaran',
            NULL,
            '658.154 Budjet, Anggaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen anggaran, penyusunan anggaran, penganggaran, anggaran perusahaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":13,"raw_title":"658.154 Budjet, Anggaran"}]'::jsonb,
            13,
            'Manajemen anggaran, penyusunan anggaran, penganggaran, anggaran perusahaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.155'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.155',
            'Manajemen Pemasukan dan Pengeluaran',
            NULL,
            '658.155 Manajemen Pemasukan dan Pengeluaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Distribusi keuntungan, deviden, manajemen biaya masuk ke kelas ini."},{"type":"note","text":"Begitu juga manajemen risiko."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":13,"raw_title":"658.155 Manajemen Pemasukan dan Pengeluaran"}]'::jsonb,
            13,
            'Distribusi keuntungan, deviden, manajemen biaya masuk ke kelas ini.
Begitu juga manajemen risiko.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.159'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.159',
            'Manajemen Keuangan Perusahaan',
            NULL,
            '658.159 Manajemen Keuangan Perusahaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen keuangan organisasi nirlaba masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":13,"raw_title":"658.159 Manajemen Keuangan Perusahaan"}]'::jsonb,
            13,
            'Manajemen keuangan organisasi nirlaba masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.162',
            'Merger Perusahaan, Penggabungan Perusahaan',
            NULL,
            '658.162 Merger Perusahaan, Penggabungan Perusahaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.16' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Akuisisi perusahaan, konsolidasi perusahaan, take-over perusahaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":13,"raw_title":"658.162 Merger Perusahaan, Penggabungan Perusahaan"}]'::jsonb,
            13,
            'Akuisisi perusahaan, konsolidasi perusahaan, take-over perusahaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.301',
            'Kebijakan Manajemen Personalia',
            NULL,
            '658.301 Kebijakan Manajemen Personalia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Tata-tertib kepegawaian, tata-tertib pegawai, pengaturan pegawai, pengaturan karyawan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen pembuatan kebijakan dan perencanaan; kelaskan di 658.4012."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":14,"raw_title":"658.301 Kebijakan Manajemen Personalia"}]'::jsonb,
            14,
            'Tata-tertib kepegawaian, tata-tertib pegawai, pengaturan pegawai, pengaturan karyawan masuk ke kelas ini.
Jangan digunakan untuk manajemen pembuatan kebijakan dan perencanaan; kelaskan di 658.4012.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.302'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.302',
            'Pengawasan Manajemen Personalia',
            NULL,
            '658.302 Pengawasan Manajemen Personalia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Pengawasan kepegawaian, pengawasan pegawai, pengawasan karyawan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":14,"raw_title":"658.302 Pengawasan Manajemen Personalia"}]'::jsonb,
            14,
            'Pengawasan kepegawaian, pengawasan pegawai, pengawasan karyawan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.306'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.306',
            'Analisa Pekerjaan',
            NULL,
            '658.306 Analisa Pekerjaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Job deskripsi, evaluasi kerja, penilaian kerja, penilaian kinerja personalia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":14,"raw_title":"658.306 Analisa Pekerjaan"}]'::jsonb,
            14,
            'Job deskripsi, evaluasi kerja, penilaian kerja, penilaian kinerja personalia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.311',
            'Rekruitmen dan Seleksi Kepegawaian',
            NULL,
            '658.311 Rekruitmen dan Seleksi Kepegawaian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Rekruitmen pegawai, seleksi pegawai, rekruitmen karyawan, seleksi karyawan masuk ke kelas ini."},{"type":"note","text":"Begitu juga tes dan wawancara kepegawaian."},{"type":"note","text":"Begitu juga mutasi kepegawaian."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":14,"raw_title":"658.311 Rekruitmen dan Seleksi Kepegawaian"}]'::jsonb,
            14,
            'Rekruitmen pegawai, seleksi pegawai, rekruitmen karyawan, seleksi karyawan masuk ke kelas ini.
Begitu juga tes dan wawancara kepegawaian.
Begitu juga mutasi kepegawaian.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.314'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.314',
            'Produktivitas Kepegawaian',
            NULL,
            '658.314 Produktivitas Kepegawaian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Kepuasan kerja, promosi dan kenaikan jabatan, sanksi dan hukuman kepegawaian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":15,"raw_title":"658.314 Produktivitas Kepegawaian"}]'::jsonb,
            15,
            'Kepuasan kerja, promosi dan kenaikan jabatan, sanksi dan hukuman kepegawaian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.315'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.315',
            'Hubungan Kepegawaian',
            NULL,
            '658.315 Hubungan Kepegawaian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Hubungan antara atasan dan bawahan, hubungan antara bos dan karyawan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":15,"raw_title":"658.315 Hubungan Kepegawaian"}]'::jsonb,
            15,
            'Hubungan antara atasan dan bawahan, hubungan antara bos dan karyawan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.325'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.325',
            'Penghargaan Kepegawaian',
            NULL,
            '658.325 Penghargaan Kepegawaian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.32' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Penghargaan untuk pegawai, penghargaan untuk karyawan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":15,"raw_title":"658.325 Penghargaan Kepegawaian"}]'::jsonb,
            15,
            'Penghargaan untuk pegawai, penghargaan untuk karyawan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.402'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.402',
            'Manajemen Organisasi Internal, Manajemen Organisasi Eksekutif',
            NULL,
            '658.402 Manajemen Organisasi Internal, Manajemen Organisasi Eksekutif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Organisasi garis dan organisasi staf, organisasi fungsional, organisasi departemental, orgasnisasi desentralisasi, organisasi"},{"type":"note","text":"terdistribusi, organiasasi delegasi, internal reorganisasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":16,"raw_title":"658.402 Manajemen Organisasi Internal, Manajemen Organisasi Eksekutif"}]'::jsonb,
            16,
            'Organisasi garis dan organisasi staf, organisasi fungsional, organisasi departemental, orgasnisasi desentralisasi, organisasi
terdistribusi, organiasasi delegasi, internal reorganisasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.403'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.403',
            'Manajemen Pengambilan Keputusan',
            NULL,
            '658.403 Manajemen Pengambilan Keputusan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen penyelesaian masalah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":16,"raw_title":"658.403 Manajemen Pengambilan Keputusan"}]'::jsonb,
            16,
            'Manajemen penyelesaian masalah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.404',
            'Manajemen Proyek',
            NULL,
            '658.404 Manajemen Proyek',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen produksi; kelaskan di 658.5."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":16,"raw_title":"658.404 Manajemen Proyek"}]'::jsonb,
            16,
            'Jangan digunakan untuk manajemen produksi; kelaskan di 658.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.406'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.406',
            'Manajemen Perubahan',
            NULL,
            '658.406 Manajemen Perubahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":17,"raw_title":"658.406 Manajemen Perubahan"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.407'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.407',
            'Manajemen Eksekutif Sumber Daya Manusia',
            NULL,
            '658.407 Manajemen Eksekutif Sumber Daya Manusia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":17,"raw_title":"658.407 Manajemen Eksekutif Sumber Daya Manusia"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.408'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.408',
            'Manajemen Eksekutif Pertanggungjawaban Sosial, Manajemen Pertanggungjawaban Sosial',
            NULL,
            '658.408 Manajemen Eksekutif Pertanggungjawaban Sosial, Manajemen Pertanggungjawaban Sosial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen keamanan masuk ke kelas ini."},{"type":"note","text":"Begitu juga tanggung jawab sosial perusahaan/corporate social responsibility/CSR."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":17,"raw_title":"658.408 Manajemen Eksekutif Pertanggungjawaban Sosial, Manajemen Pertanggungjawaban Sosial"}]'::jsonb,
            17,
            'Manajemen keamanan masuk ke kelas ini.
Begitu juga tanggung jawab sosial perusahaan/corporate social responsibility/CSR.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.456'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.456',
            'Manajemen Pertemuan, Manajemen Rapat',
            NULL,
            '658.456 Manajemen Pertemuan, Manajemen Rapat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.45' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":17,"raw_title":"658.456 Manajemen Pertemuan, Manajemen Rapat"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.503'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.503',
            'Perencanaan Produksi Umum',
            NULL,
            '658.503 Perencanaan Produksi Umum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":18,"raw_title":"658.503 Perencanaan Produksi Umum"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.564'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.564',
            'Manajemen Pengepakan Produk',
            NULL,
            '658.564 Manajemen Pengepakan Produk',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.56' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Karya interdisipliner tentang pengepakan masuk ke kelas ini."},{"type":"note","text":"Begitu juga pelabelan produk, label produk."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":18,"raw_title":"658.564 Manajemen Pengepakan Produk"}]'::jsonb,
            18,
            'Karya interdisipliner tentang pengepakan masuk ke kelas ini.
Begitu juga pelabelan produk, label produk.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.568'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.568',
            'Inspeksi Produk',
            NULL,
            '658.568 Inspeksi Produk',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.56' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":18,"raw_title":"658.568 Inspeksi Produk"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.722'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.722',
            'Seleksi Penyedia Logistik',
            NULL,
            '658.722 Seleksi Penyedia Logistik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.72' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":19,"raw_title":"658.722 Seleksi Penyedia Logistik"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.788'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.788',
            'Pengapalan Logistik',
            NULL,
            '658.788 Pengapalan Logistik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.78' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Memuat dan membongkar logistik masuk ke kelas ini."},{"type":"note","text":"Manajemen Perdagangan, Manajemen Distribusi"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":19,"raw_title":"658.788 Pengapalan Logistik"}]'::jsonb,
            19,
            'Memuat dan membongkar logistik masuk ke kelas ini.
Manajemen Perdagangan, Manajemen Distribusi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.802'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.802',
            'Topik Umum tentang Manajemen Perdagangan',
            NULL,
            '658.802 Topik Umum tentang Manajemen Perdagangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Segmentasi pasar, pangsa pasar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":20,"raw_title":"658.802 Topik Umum tentang Manajemen Perdagangan"}]'::jsonb,
            20,
            'Segmentasi pasar, pangsa pasar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.804',
            'Pemasaran Industri',
            NULL,
            '658.804 Pemasaran Industri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Pemasaran hasil industri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":20,"raw_title":"658.804 Pemasaran Industri"}]'::jsonb,
            20,
            'Pemasaran hasil industri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.812',
            'Hubungan Pemasaran dengan Pelanggan, Layanan kepada Pelanggan',
            NULL,
            '658.812 Hubungan Pemasaran dengan Pelanggan, Layanan kepada Pelanggan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Klaim barang, komplain barang, pengembalian barang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":20,"raw_title":"658.812 Hubungan Pemasaran dengan Pelanggan, Layanan kepada Pelanggan"}]'::jsonb,
            20,
            'Klaim barang, komplain barang, pengembalian barang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.816'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.816',
            'Harga Barang',
            NULL,
            '658.816 Harga Barang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":20,"raw_title":"658.816 Harga Barang"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.818'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.818',
            'Ramalan Penjualan, Perkiraan Penjualan',
            NULL,
            '658.818 Ramalan Penjualan, Perkiraan Penjualan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":20,"raw_title":"658.818 Ramalan Penjualan, Perkiraan Penjualan"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.834',
            'Riset Penelitian Konsumen',
            NULL,
            '658.834 Riset Penelitian Konsumen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":20,"raw_title":"658.834 Riset Penelitian Konsumen"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.839'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.839',
            'Riset Penelitian Pemasaran di Lokasi Tertentu',
            NULL,
            '658.839 Riset Penelitian Pemasaran di Lokasi Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Riset manajemen pemasaran di lokasi tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 658.839 notasi 01 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: riset pemasaran di Jerman 658.83943."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":21,"raw_title":"658.839 Riset Penelitian Pemasaran di Lokasi Tertentu"}]'::jsonb,
            21,
            'Riset manajemen pemasaran di lokasi tertentu masuk ke kelas ini.
Tambahkan pada nomor dasar 658.839 notasi 01 - 9 dari Tabel 2 .
Contoh: riset pemasaran di Jerman 658.83943.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.872'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.872',
            'Manajemen Pemasaran Jarak Jauh dan Manajemen Pemasaran Langsung',
            NULL,
            '658.872 Manajemen Pemasaran Jarak Jauh dan Manajemen Pemasaran Langsung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen belanja jarak jauh, manajemen e-commerce/manajemen electronic commerce, manajemen bisnis online, manajemen toko"},{"type":"note","text":"online, manajemen bisnis digital, manajemen ekonomi digital masuk ke kelas ini."},{"type":"note","text":"Begitu juga multilevel marketing/MLM, pyramid marketing."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":21,"raw_title":"658.872 Manajemen Pemasaran Jarak Jauh dan Manajemen Pemasaran Langsung"}]'::jsonb,
            21,
            'Manajemen belanja jarak jauh, manajemen e-commerce/manajemen electronic commerce, manajemen bisnis online, manajemen toko
online, manajemen bisnis digital, manajemen ekonomi digital masuk ke kelas ini.
Begitu juga multilevel marketing/MLM, pyramid marketing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.1511'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.1511',
            'Akuntansi Manajerial, Akuntansi Manajemen',
            NULL,
            '658.1511 Akuntansi Manajerial, Akuntansi Manajemen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":12,"raw_title":"658.1511 Akuntansi Manajerial, Akuntansi Manajemen"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.1522'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.1522',
            'Manajemen Penerimaan Modal, Manajemen Pemasukan Modal',
            NULL,
            '658.1522 Manajemen Penerimaan Modal, Manajemen Pemasukan Modal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.152' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen pendapatan, manajemen penghasilan, manajemen tabungan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":12,"raw_title":"658.1522 Manajemen Penerimaan Modal, Manajemen Pemasukan Modal"}]'::jsonb,
            12,
            'Manajemen pendapatan, manajemen penghasilan, manajemen tabungan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.1526'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.1526',
            'Manajemen Debit Keuangan',
            NULL,
            '658.1526 Manajemen Debit Keuangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.152' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":12,"raw_title":"658.1526 Manajemen Debit Keuangan"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.3003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.3003',
            'Kamus Manajemen Personalia, Ensiklopedia Manajemen Personalia, Konkordans Manajemen Personalia',
            NULL,
            '658.3003 Kamus Manajemen Personalia, Ensiklopedia Manajemen Personalia, Konkordans Manajemen Personalia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":14,"raw_title":"658.3003 Kamus Manajemen Personalia, Ensiklopedia Manajemen Personalia, Konkordans Manajemen Personalia"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.3005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.3005',
            'Terbitan Berseri Manajemen Personalia, Terbitan Berkala Manajemen Personalia',
            NULL,
            '658.3005 Terbitan Berseri Manajemen Personalia, Terbitan Berkala Manajemen Personalia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Majalah manajemen personalia, jurnal manajemen personalia, buletin manajemen personalia masuk ke kelas ini."},{"type":"note","text":"Topik Umum tentang Manajemen Personalia"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":14,"raw_title":"658.3005 Terbitan Berseri Manajemen Personalia, Terbitan Berkala Manajemen Personalia"}]'::jsonb,
            14,
            'Majalah manajemen personalia, jurnal manajemen personalia, buletin manajemen personalia masuk ke kelas ini.
Topik Umum tentang Manajemen Personalia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.3124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.3124',
            'Pengembangan Kepegawaian, Pengembangan Sumber Daya Manusia, Pengembangan SDM',
            NULL,
            '658.3124 Pengembangan Kepegawaian, Pengembangan Sumber Daya Manusia, Pengembangan SDM',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.31' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Mentoring karyawan, pendidikan karyawan, training karyawan, pelatihan karyawan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":15,"raw_title":"658.3124 Pengembangan Kepegawaian, Pengembangan Sumber Daya Manusia, Pengembangan SDM"}]'::jsonb,
            15,
            'Mentoring karyawan, pendidikan karyawan, training karyawan, pelatihan karyawan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.4012'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.4012',
            'Manajemen Perencanaan dan Pembuatan Kebijakan, Manajemen Strategi',
            NULL,
            '658.4012 Manajemen Perencanaan dan Pembuatan Kebijakan, Manajemen Strategi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Strategi manajemen, manajemen strategik, manajemen stategis, manajemen operasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":15,"raw_title":"658.4012 Manajemen Perencanaan dan Pembuatan Kebijakan, Manajemen Strategi"}]'::jsonb,
            15,
            'Strategi manajemen, manajemen strategik, manajemen stategis, manajemen operasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.4013'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.4013',
            'Manajemen Kontrol dan Kualitas, Manajemen Kualitas',
            NULL,
            '658.4013 Manajemen Kontrol dan Kualitas, Manajemen Kualitas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen penilaian efektivitas, manajemen mutu total/TQM, manajemen pengawasan kualitas, manajemen mutu masuk ke kelas ini."},{"type":"note","text":"Begitu juga manajemen audit, manajemen auditing."},{"type":"note","text":"Begitu juga Organisasi Internasional untuk Standardisasi/ISO (ISO 9000, ISO 14000, ISO 26000, ISO 31000)."},{"type":"note","text":"Begitu juga Standar Nasional Indonesia/SNI."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":15,"raw_title":"658.4013 Manajemen Kontrol dan Kualitas, Manajemen Kualitas"}]'::jsonb,
            15,
            'Manajemen penilaian efektivitas, manajemen mutu total/TQM, manajemen pengawasan kualitas, manajemen mutu masuk ke kelas ini.
Begitu juga manajemen audit, manajemen auditing.
Begitu juga Organisasi Internasional untuk Standardisasi/ISO (ISO 9000, ISO 14000, ISO 26000, ISO 31000).
Begitu juga Standar Nasional Indonesia/SNI.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.4022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.4022',
            'Manajemen Kelompok Kerja',
            NULL,
            '658.4022 Manajemen Kelompok Kerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.402' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen tim kerja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":16,"raw_title":"658.4022 Manajemen Kelompok Kerja"}]'::jsonb,
            16,
            'Manajemen tim kerja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.4031'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.4031',
            'Filsafat dan Teori Manajemen Pengambilan Keputusan',
            NULL,
            '658.4031 Filsafat dan Teori Manajemen Pengambilan Keputusan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.403' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":16,"raw_title":"658.4031 Filsafat dan Teori Manajemen Pengambilan Keputusan"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.4032'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.4032',
            'Sistem Teori dan Analisis Manajemen Pengambilan Keputusan',
            NULL,
            '658.4032 Sistem Teori dan Analisis Manajemen Pengambilan Keputusan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.403' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Metode jalur kritis/CPM, teknik tinjauan evaluasi program/PERT masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":16,"raw_title":"658.4032 Sistem Teori dan Analisis Manajemen Pengambilan Keputusan"}]'::jsonb,
            16,
            'Metode jalur kritis/CPM, teknik tinjauan evaluasi program/PERT masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.4038'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.4038',
            'Manajemen Informasi',
            NULL,
            '658.4038 Manajemen Informasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.403' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":16,"raw_title":"658.4038 Manajemen Informasi"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.4052'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.4052',
            'Manajemen Negosiasi',
            NULL,
            '658.4052 Manajemen Negosiasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":17,"raw_title":"658.4052 Manajemen Negosiasi"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.4053'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.4053',
            'Manajemen Konflik',
            NULL,
            '658.4053 Manajemen Konflik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":17,"raw_title":"658.4053 Manajemen Konflik"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.4056'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.4056',
            'Manajemen Krisis',
            NULL,
            '658.4056 Manajemen Krisis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":17,"raw_title":"658.4056 Manajemen Krisis"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.4058'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.4058',
            'Manajemen Kontrak',
            NULL,
            '658.4058 Manajemen Kontrak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":17,"raw_title":"658.4058 Manajemen Kontrak"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.8003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.8003',
            'Kamus Manajemen Perdagangan, Ensiklopedia Manajemen Perdagangan, Konkordans Manajemen Perdagangan',
            NULL,
            '658.8003 Kamus Manajemen Perdagangan, Ensiklopedia Manajemen Perdagangan, Konkordans Manajemen Perdagangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":19,"raw_title":"658.8003 Kamus Manajemen Perdagangan, Ensiklopedia Manajemen Perdagangan, Konkordans Manajemen Perdagangan"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.8005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.8005',
            'Terbitan Berseri Manajemen Perdagangan, Terbitan Berkala Manajemen Perdagangan',
            NULL,
            '658.8005 Terbitan Berseri Manajemen Perdagangan, Terbitan Berkala Manajemen Perdagangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Majalah manajemen perdagangan, jurnal manajemen perdagangan, buletin manajemen perdagangan masuk ke kelas ini."},{"type":"note","text":"Topik Umum tentang Manajemen Perdagangan"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":19,"raw_title":"658.8005 Terbitan Berseri Manajemen Perdagangan, Terbitan Berkala Manajemen Perdagangan"}]'::jsonb,
            19,
            'Majalah manajemen perdagangan, jurnal manajemen perdagangan, buletin manajemen perdagangan masuk ke kelas ini.
Topik Umum tentang Manajemen Perdagangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.8342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.8342',
            'Perilaku Konsumen',
            NULL,
            '658.8342 Perilaku Konsumen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Psikologi konsumen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":20,"raw_title":"658.8342 Perilaku Konsumen"}]'::jsonb,
            20,
            'Psikologi konsumen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.30025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.30025',
            'Direktori Manajemen Personalia',
            NULL,
            '658.30025 Direktori Manajemen Personalia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":14,"raw_title":"658.30025 Direktori Manajemen Personalia"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.80025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.80025',
            'Direktori Manajemen Perdagangan',
            NULL,
            '658.80025 Direktori Manajemen Perdagangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":19,"raw_title":"658.80025 Direktori Manajemen Perdagangan"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.839598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.839598',
            'Riset Penelitian Pemasaran di Indonesia',
            NULL,
            '658.839598 Riset Penelitian Pemasaran di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Riset manajemen pemasaran di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 658.839 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: riset penelitian pemasaran di DKI Jakarta 658.83959822, riset manajemen pemasaran di kota Depok 658.8395982413."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":21,"raw_title":"658.839598 Riset Penelitian Pemasaran di Indonesia"}]'::jsonb,
            21,
            'Riset manajemen pemasaran di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 658.839 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: riset penelitian pemasaran di DKI Jakarta 658.83959822, riset manajemen pemasaran di kota Depok 658.8395982413.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '658.4038011'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '658.4038011',
            'Sistem Informasi Manajemen',
            NULL,
            '658.4038011 Sistem Informasi Manajemen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '658.4038' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Manajemen sistem informasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":16,"raw_title":"658.4038011 Sistem Informasi Manajemen"}]'::jsonb,
            16,
            'Manajemen sistem informasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '659.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '659.14',
            'Periklanan di Media Elektronik',
            NULL,
            '659.14 Periklanan di Media Elektronik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '659.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Iklan di radio, iklan di televisi, iklan di film masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":22,"raw_title":"659.14 Periklanan di Media Elektronik"}]'::jsonb,
            22,
            'Iklan di radio, iklan di televisi, iklan di film masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '659.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '659.15',
            'Display Periklanan',
            NULL,
            '659.15 Display Periklanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '659.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":23,"raw_title":"659.15 Display Periklanan"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '659.111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '659.111',
            'Perencanaan Periklanan, Pengawasan Periklanan',
            NULL,
            '659.111 Perencanaan Periklanan, Pengawasan Periklanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '659.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":22,"raw_title":"659.111 Perencanaan Periklanan, Pengawasan Periklanan"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '659.131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '659.131',
            'Jenis-jenis Periklanan',
            NULL,
            '659.131 Jenis-jenis Periklanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '659.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Iklan nasional, iklan industri, iklan barang, iklan bisnis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":22,"raw_title":"659.131 Jenis-jenis Periklanan"}]'::jsonb,
            22,
            'Iklan nasional, iklan industri, iklan barang, iklan bisnis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '659.132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '659.132',
            'Periklanan di Media Cetak',
            NULL,
            '659.132 Periklanan di Media Cetak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '659.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Iklan di koran dan surat kabar, iklan di majalah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":22,"raw_title":"659.132 Periklanan di Media Cetak"}]'::jsonb,
            22,
            'Iklan di koran dan surat kabar, iklan di majalah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '659.144'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '659.144',
            'Periklanan di Media Digital',
            NULL,
            '659.144 Periklanan di Media Digital',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '659.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Iklan online masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":23,"raw_title":"659.144 Periklanan di Media Digital"}]'::jsonb,
            23,
            'Iklan online masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '659.285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '659.285',
            'Humas Perusahaan',
            NULL,
            '659.285 Humas Perusahaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '659.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":23,"raw_title":"659.285 Humas Perusahaan"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '659.1092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '659.1092',
            'Pengiklan, Pemasang Iklan',
            NULL,
            '659.1092 Pengiklan, Pemasang Iklan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '659.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":22,"raw_title":"659.1092 Pengiklan, Pemasang Iklan"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '659.1125'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '659.1125',
            'Agen Periklanan, Agen Iklan',
            NULL,
            '659.1125 Agen Periklanan, Agen Iklan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '659.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":22,"raw_title":"659.1125 Agen Periklanan, Agen Iklan"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '659.13242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '659.13242',
            'Iklan di luar ruangan',
            NULL,
            '659.13242 Iklan di luar ruangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '659.132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen dan Ilmu yang Berkaitan, Bisnis"},{"type":"note","text":"Billboard, poster iklan, banner iklan, brosur iklan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 650-659.pdf","page":22,"raw_title":"659.13242 Iklan di luar ruangan"}]'::jsonb,
            22,
            'Billboard, poster iklan, banner iklan, brosur iklan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 658–659 (Manajemen Umum, Distribusi & Periklanan) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
