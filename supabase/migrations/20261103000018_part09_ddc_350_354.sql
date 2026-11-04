-- ====================================================================
-- Maktabah Elektronik — DDC 350–354 (Administrasi Pemerintahan & Pelayanan Publik) (Bagian 09 dari 16)
-- Total Entri: 148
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '350'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '350',
            'Administrasi Negara dan Ilmu Kemiliteran',
            NULL,
            '350 Administrasi Negara dan Ilmu Kemiliteran',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Administrasi Negara, Administrasi Publik"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":1,"raw_title":"350 Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            1,
            'Administrasi Negara, Administrasi Publik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '351'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '351',
            'Administrasi Negara, Administrasi Publik',
            NULL,
            '351 Administrasi Negara, Administrasi Publik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '350' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Birokrasi, kearsipan negara, pemerintah pusat, pemerintahan pusat masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk Pemerintahan Pusat Republik Indonesia; kelaskan di 351.598."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":1,"raw_title":"351 Administrasi Negara, Administrasi Publik"}]'::jsonb,
            1,
            'Birokrasi, kearsipan negara, pemerintah pusat, pemerintahan pusat masuk ke kelas ini.
Jangan digunakan untuk Pemerintahan Pusat Republik Indonesia; kelaskan di 351.598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352',
            'Aspek Umum tentang Administrasi Negara',
            NULL,
            '352 Aspek Umum tentang Administrasi Negara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '350' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":3,"raw_title":"352 Aspek Umum tentang Administrasi Negara"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353',
            'Administrasi Negara yang Membawahi Bidang Khusus',
            NULL,
            '353 Administrasi Negara yang Membawahi Bidang Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '350' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian negara, departemen negara masuk ke kelas ini."},{"type":"note","text":"Begitu juga dinas dan kedinasan di bawah kementerian."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":10,"raw_title":"353 Administrasi Negara yang Membawahi Bidang Khusus"}]'::jsonb,
            10,
            'Kementerian negara, departemen negara masuk ke kelas ini.
Begitu juga dinas dan kedinasan di bawah kementerian.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354',
            'Administrasi Negara Bidang Ekonomi',
            NULL,
            '354 Administrasi Negara Bidang Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '350' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen perekonomian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":14,"raw_title":"354 Administrasi Negara Bidang Ekonomi"}]'::jsonb,
            14,
            'Departemen perekonomian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '351.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '351.01',
            'Filsafat dan Teori Administrasi Negara',
            NULL,
            '351.01 Filsafat dan Teori Administrasi Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '351' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":1,"raw_title":"351.01 Filsafat dan Teori Administrasi Negara"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '351.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '351.1',
            'Administrasi Negara di Wilayah Umum',
            NULL,
            '351.1 Administrasi Negara di Wilayah Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '351' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Administrasi negara di tidak dibatasi benua, negara dan lokasi tertentu."},{"type":"note","text":"Tambahkan pada nomor dasar 351.1 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 ."},{"type":"example","text":"Contoh: administrasi negara di negara-negara berkembang 351.1724 (bukan 351.11724)."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":2,"raw_title":"351.1 Administrasi Negara di Wilayah Umum"}]'::jsonb,
            2,
            'Administrasi negara di tidak dibatasi benua, negara dan lokasi tertentu.
Tambahkan pada nomor dasar 351.1 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 .
Contoh: administrasi negara di negara-negara berkembang 351.1724 (bukan 351.11724).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '351.01 - 351.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '351.01 - 351.09',
            'Subdivisi Standar dari Administrasi Negara',
            NULL,
            '351.01 - 351.09 Subdivisi Standar dari Administrasi Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '351' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":1,"raw_title":"351.01 - 351.09 Subdivisi Standar dari Administrasi Negara"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '351.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '351.03',
            'Kamus Administrasi Negara, Ensiklopedia Administrasi Negara, Konkordans Administrasi Negara',
            NULL,
            '351.03 Kamus Administrasi Negara, Ensiklopedia Administrasi Negara, Konkordans Administrasi Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '351' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":1,"raw_title":"351.03 Kamus Administrasi Negara, Ensiklopedia Administrasi Negara, Konkordans Administrasi Negara"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '351.3 - 351.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '351.3 - 351.9',
            'Administrasi Negara di Lokasi Tertentu',
            NULL,
            '351.3 - 351.9 Administrasi Negara di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '351' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Tambahkan nomor dasar 351 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: administrasi negara di Jerman/pemerintah Jerman 351.43, administrasi negara di Amerika Serikat/pemerintah Amerika Serikat"},{"type":"note","text":"351.73."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":2,"raw_title":"351.3 - 351.9 Administrasi Negara di Lokasi Tertentu"}]'::jsonb,
            2,
            'Tambahkan nomor dasar 351 notasi 3 - 9 dari Tabel 2 .
Contoh: administrasi negara di Jerman/pemerintah Jerman 351.43, administrasi negara di Amerika Serikat/pemerintah Amerika Serikat
351.73.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '351.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '351.05',
            'Terbitan Berseri Administrasi Negara, Terbitan Berkala Administrasi Negara',
            NULL,
            '351.05 Terbitan Berseri Administrasi Negara, Terbitan Berkala Administrasi Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '351' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Majalah administrasi negara, jurnal administrasi negara, buletin administrasi negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":1,"raw_title":"351.05 Terbitan Berseri Administrasi Negara, Terbitan Berkala Administrasi Negara"}]'::jsonb,
            1,
            'Majalah administrasi negara, jurnal administrasi negara, buletin administrasi negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '351.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '351.06',
            'Terbitan Berseri Organisasi Non Pemerintah',
            NULL,
            '351.06 Terbitan Berseri Organisasi Non Pemerintah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '351' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Terbitan berkala organisasi non pemerintah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":2,"raw_title":"351.06 Terbitan Berseri Organisasi Non Pemerintah"}]'::jsonb,
            2,
            'Terbitan berkala organisasi non pemerintah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '351.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '351.07',
            'Pendidikan Administrasi Negara',
            NULL,
            '351.07 Pendidikan Administrasi Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '351' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":2,"raw_title":"351.07 Pendidikan Administrasi Negara"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '351.021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '351.021',
            'Statistik Administrasi Negara',
            NULL,
            '351.021 Statistik Administrasi Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '351' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":1,"raw_title":"351.021 Statistik Administrasi Negara"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '351.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '351.025',
            'Direktori Administrasi Negara',
            NULL,
            '351.025 Direktori Administrasi Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '351' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":1,"raw_title":"351.025 Direktori Administrasi Negara"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '351.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '351.092',
            'Ahli Administrasi Negara',
            NULL,
            '351.092 Ahli Administrasi Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '351' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Nomor opsional: 923.5 biografi ahli administrasi negara."},{"type":"note","text":"Administrasi Negara di Wilayah Umum dan di Lokasi Tertentu"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":2,"raw_title":"351.092 Ahli Administrasi Negara"}]'::jsonb,
            2,
            'Nomor opsional: 923.5 biografi ahli administrasi negara.
Administrasi Negara di Wilayah Umum dan di Lokasi Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '351.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '351.598',
            'Administrasi Negara di Indonesia',
            NULL,
            '351.598 Administrasi Negara di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '351' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pemerintah Pusat Republik Indonesia, Pemerintah RI masuk ke kelas ini."},{"type":"note","text":"Topik Tertentu Tentang Administrasi Negara"},{"type":"note","text":"Aspek Umum tentang Administrasi Negara"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":2,"raw_title":"351.598 Administrasi Negara di Indonesia"}]'::jsonb,
            2,
            'Pemerintah Pusat Republik Indonesia, Pemerintah RI masuk ke kelas ini.
Topik Tertentu Tentang Administrasi Negara
Aspek Umum tentang Administrasi Negara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.1',
            'Tingkat Jurisdiksional Administrasi Negara',
            NULL,
            '352.1 Tingkat Jurisdiksional Administrasi Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Badan pemerintah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":3,"raw_title":"352.1 Tingkat Jurisdiksional Administrasi Negara"}]'::jsonb,
            3,
            'Badan pemerintah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.2',
            'Organisasi Administrasi',
            NULL,
            '352.2 Organisasi Administrasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":5,"raw_title":"352.2 Organisasi Administrasi"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.3',
            'Manajemen Eksekutif Administrasi Negara',
            NULL,
            '352.3 Manajemen Eksekutif Administrasi Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":7,"raw_title":"352.3 Manajemen Eksekutif Administrasi Negara"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.4',
            'Administrasi Keuangan Negara',
            NULL,
            '352.4 Administrasi Keuangan Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Manajemen keuangan negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":7,"raw_title":"352.4 Administrasi Keuangan Negara"}]'::jsonb,
            7,
            'Manajemen keuangan negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.5',
            'Administrasi Properti dan Topik yang Berkaitan',
            NULL,
            '352.5 Administrasi Properti dan Topik yang Berkaitan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":8,"raw_title":"352.5 Administrasi Properti dan Topik yang Berkaitan"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.6',
            'Personalia Administrasi Negara',
            NULL,
            '352.6 Personalia Administrasi Negara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Layanan lembaga pemerintahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":9,"raw_title":"352.6 Personalia Administrasi Negara"}]'::jsonb,
            9,
            'Layanan lembaga pemerintahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.7',
            'Administrasi Negara Bentuk Bantuan Umum',
            NULL,
            '352.7 Administrasi Negara Bentuk Bantuan Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Dukungan administrasi negara di bidang non ekonomi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":9,"raw_title":"352.7 Administrasi Negara Bentuk Bantuan Umum"}]'::jsonb,
            9,
            'Dukungan administrasi negara di bidang non ekonomi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.8',
            'Administrasi Negara Bentuk Pengawasan Umum',
            NULL,
            '352.8 Administrasi Negara Bentuk Pengawasan Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":10,"raw_title":"352.8 Administrasi Negara Bentuk Pengawasan Umum"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.114 - 352.119'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.114 - 352.119',
            'Administrasi Internasional di Benua Tertentu',
            NULL,
            '352.114 - 352.119 Administrasi Internasional di Benua Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Manajemen administrasi regional masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 352.11 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: administrasi negara-negara di Amerika Utara 352.117."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":3,"raw_title":"352.114 - 352.119 Administrasi Internasional di Benua Tertentu"}]'::jsonb,
            3,
            'Manajemen administrasi regional masuk ke kelas ini.
Tambahkan pada nomor dasar 352.11 notasi 4 - 9 dari Tabel 2 .
Contoh: administrasi negara-negara di Amerika Utara 352.117.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.1',
            'Administrasi Negara Bidang Dalam dan Luar Negeri',
            NULL,
            '353.1 Administrasi Negara Bidang Dalam dan Luar Negeri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen dalam negeri dan luar negeri atau departemen dalam negeri saja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":10,"raw_title":"353.1 Administrasi Negara Bidang Dalam dan Luar Negeri"}]'::jsonb,
            10,
            'Departemen dalam negeri dan luar negeri atau departemen dalam negeri saja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.2',
            'Administrasi Negara Bidang Pertahanan',
            NULL,
            '353.2 Administrasi Negara Bidang Pertahanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen pertahanan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":11,"raw_title":"353.2 Administrasi Negara Bidang Pertahanan"}]'::jsonb,
            11,
            'Departemen pertahanan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.3',
            'Administrasi Negara Urusan Tertentu',
            NULL,
            '353.3 Administrasi Negara Urusan Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen urusan tertentu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":11,"raw_title":"353.3 Administrasi Negara Urusan Tertentu"}]'::jsonb,
            11,
            'Departemen urusan tertentu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.4',
            'Administrasi Negara Bidang Hukum dan Keadilan',
            NULL,
            '353.4 Administrasi Negara Bidang Hukum dan Keadilan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen hukum dan kehakiman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":11,"raw_title":"353.4 Administrasi Negara Bidang Hukum dan Keadilan"}]'::jsonb,
            11,
            'Departemen hukum dan kehakiman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.5',
            'Administrasi Negara Bidang Sosial dan Kesejahteraan',
            NULL,
            '353.5 Administrasi Negara Bidang Sosial dan Kesejahteraan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen sosial masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":12,"raw_title":"353.5 Administrasi Negara Bidang Sosial dan Kesejahteraan"}]'::jsonb,
            12,
            'Departemen sosial masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.6',
            'Administrasi Negara Bidang Kesehatan',
            NULL,
            '353.6 Administrasi Negara Bidang Kesehatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen kesehatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":13,"raw_title":"353.6 Administrasi Negara Bidang Kesehatan"}]'::jsonb,
            13,
            'Departemen kesehatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.7',
            'Administrasi Negara Bidang Kebudayaan',
            NULL,
            '353.7 Administrasi Negara Bidang Kebudayaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen kebudayaan, pariwisata masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":13,"raw_title":"353.7 Administrasi Negara Bidang Kebudayaan"}]'::jsonb,
            13,
            'Departemen kebudayaan, pariwisata masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.8',
            'Administrasi Negara Bidang Pendidikan',
            NULL,
            '353.8 Administrasi Negara Bidang Pendidikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen pendidikan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":13,"raw_title":"353.8 Administrasi Negara Bidang Pendidikan"}]'::jsonb,
            13,
            'Departemen pendidikan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.9',
            'Administrasi Negara Bidang Keselamatan',
            NULL,
            '353.9 Administrasi Negara Bidang Keselamatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen yang menangani bidang keselamatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":14,"raw_title":"353.9 Administrasi Negara Bidang Keselamatan"}]'::jsonb,
            14,
            'Departemen yang menangani bidang keselamatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.3',
            'Administrasi Negara Bidang Lingkungan',
            NULL,
            '354.3 Administrasi Negara Bidang Lingkungan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen lingkungan hidup masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":14,"raw_title":"354.3 Administrasi Negara Bidang Lingkungan"}]'::jsonb,
            14,
            'Departemen lingkungan hidup masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.4',
            'Administrasi Negara Bidang Energi',
            NULL,
            '354.4 Administrasi Negara Bidang Energi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen pertambangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":15,"raw_title":"354.4 Administrasi Negara Bidang Energi"}]'::jsonb,
            15,
            'Departemen pertambangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.5',
            'Administrasi Negara Bidang Pertanian',
            NULL,
            '354.5 Administrasi Negara Bidang Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Administrasi negara di bidang kehutanan, perkebunan, kelautan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":16,"raw_title":"354.5 Administrasi Negara Bidang Pertanian"}]'::jsonb,
            16,
            'Administrasi negara di bidang kehutanan, perkebunan, kelautan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.8',
            'Administrasi Negara Bidang Keuangan',
            NULL,
            '354.8 Administrasi Negara Bidang Keuangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen keuangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":17,"raw_title":"354.8 Administrasi Negara Bidang Keuangan"}]'::jsonb,
            17,
            'Departemen keuangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.9',
            'Administrasi Negara Bidang Tenaga Kerja',
            NULL,
            '354.9 Administrasi Negara Bidang Tenaga Kerja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen ketenagakerjaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":17,"raw_title":"354.9 Administrasi Negara Bidang Tenaga Kerja"}]'::jsonb,
            17,
            'Departemen ketenagakerjaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.64',
            'Administrasi Negara Bidang Pembangunan',
            NULL,
            '354.64 Administrasi Negara Bidang Pembangunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen pembangunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":16,"raw_title":"354.64 Administrasi Negara Bidang Pembangunan"}]'::jsonb,
            16,
            'Departemen pembangunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.65',
            'Administrasi Negara Bidang Industri',
            NULL,
            '354.65 Administrasi Negara Bidang Industri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen perindustrian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":16,"raw_title":"354.65 Administrasi Negara Bidang Industri"}]'::jsonb,
            16,
            'Departemen perindustrian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.73',
            'Administrasi Negara Bidang Perdagangan',
            NULL,
            '354.73 Administrasi Negara Bidang Perdagangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen perdagangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":16,"raw_title":"354.73 Administrasi Negara Bidang Perdagangan"}]'::jsonb,
            16,
            'Departemen perdagangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.75',
            'Administrasi Negara Bidang Komunikasi',
            NULL,
            '354.75 Administrasi Negara Bidang Komunikasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen komunikasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":17,"raw_title":"354.75 Administrasi Negara Bidang Komunikasi"}]'::jsonb,
            17,
            'Departemen komunikasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.76',
            'Administrasi Negara Bidang Transportasi',
            NULL,
            '354.76 Administrasi Negara Bidang Transportasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen transportasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":17,"raw_title":"354.76 Administrasi Negara Bidang Transportasi"}]'::jsonb,
            17,
            'Departemen transportasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.09598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.09598',
            'Administrasi Negara Bidang Ekonomi di Indonesia',
            NULL,
            '354.09598 Administrasi Negara Bidang Ekonomi di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Koordinator Bidang Perekonomian, Kementerian Badan Usaha Milik Negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":14,"raw_title":"354.09598 Administrasi Negara Bidang Ekonomi di Indonesia"}]'::jsonb,
            14,
            'Kementerian Koordinator Bidang Perekonomian, Kementerian Badan Usaha Milik Negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '351.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '351.072',
            'Riset Penelitian Administrasi Negara',
            NULL,
            '351.072 Riset Penelitian Administrasi Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '351.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Eksperimen administrasi negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":2,"raw_title":"351.072 Riset Penelitian Administrasi Negara"}]'::jsonb,
            2,
            'Eksperimen administrasi negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.11',
            'Administrasi Internasional',
            NULL,
            '352.11 Administrasi Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Administrasi organisasi antarpemerintahanan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":3,"raw_title":"352.11 Administrasi Internasional"}]'::jsonb,
            3,
            'Administrasi organisasi antarpemerintahanan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.13',
            'Administrasi Negara Bagian',
            NULL,
            '352.13 Administrasi Negara Bagian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":4,"raw_title":"352.13 Administrasi Negara Bagian"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.14',
            'Administrasi Lokal, Administrasi Daerah Setingkat Provinsi',
            NULL,
            '352.14 Administrasi Lokal, Administrasi Daerah Setingkat Provinsi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Karya komprehensif tentang jurisdiksi subordinat administrasi masuk ke kelas ini."},{"type":"note","text":"Begitu juga pada administrasi yang terbatas pada aspek komprehensif dan komparatif."},{"type":"example","text":"Contoh: administrasi daerah di Jerman 352.140943."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":4,"raw_title":"352.14 Administrasi Lokal, Administrasi Daerah Setingkat Provinsi"}]'::jsonb,
            4,
            'Karya komprehensif tentang jurisdiksi subordinat administrasi masuk ke kelas ini.
Begitu juga pada administrasi yang terbatas pada aspek komprehensif dan komparatif.
Contoh: administrasi daerah di Jerman 352.140943.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.15',
            'Unit Menengah Administrasi Daerah',
            NULL,
            '352.15 Unit Menengah Administrasi Daerah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":4,"raw_title":"352.15 Unit Menengah Administrasi Daerah"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.16',
            'Administrasi Kota, Administrasi Perkotaan',
            NULL,
            '352.16 Administrasi Kota, Administrasi Perkotaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":4,"raw_title":"352.16 Administrasi Kota, Administrasi Perkotaan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.17',
            'Administrasi Desa, Administrasi Pedesaan',
            NULL,
            '352.17 Administrasi Desa, Administrasi Pedesaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":5,"raw_title":"352.17 Administrasi Desa, Administrasi Pedesaan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.23',
            'Kekuasaan Eksekutif',
            NULL,
            '352.23 Kekuasaan Eksekutif',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Karya komprehensif tentang kepala negara masuk ke kelas ini."},{"type":"note","text":"Begitu juga presiden, perdana menteri, raja, ratu, kaisar, sultan."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":5,"raw_title":"352.23 Kekuasaan Eksekutif"}]'::jsonb,
            5,
            'Karya komprehensif tentang kepala negara masuk ke kelas ini.
Begitu juga presiden, perdana menteri, raja, ratu, kaisar, sultan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.24',
            'Kabinet dalam Pemerintahan',
            NULL,
            '352.24 Kabinet dalam Pemerintahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Dewan menteri, dewan eksekutif masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk menteri kabinet; kelaskan di 352.293."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":6,"raw_title":"352.24 Kabinet dalam Pemerintahan"}]'::jsonb,
            6,
            'Dewan menteri, dewan eksekutif masuk ke kelas ini.
Jangan digunakan untuk menteri kabinet; kelaskan di 352.293.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.25',
            'Pemerintahan Gubernur',
            NULL,
            '352.25 Pemerintahan Gubernur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pemerintahan walikota dan bupati masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":6,"raw_title":"352.25 Pemerintahan Gubernur"}]'::jsonb,
            6,
            'Pemerintahan walikota dan bupati masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.29',
            'Organisasi Departemen dan Kementerian, Struktur Departemen dan Kementerian',
            NULL,
            '352.29 Organisasi Departemen dan Kementerian, Struktur Departemen dan Kementerian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"exclusion_note","text":"Jangan digunakan untuk kementerian tertentu; kelaskan di 353 dan 354."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":6,"raw_title":"352.29 Organisasi Departemen dan Kementerian, Struktur Departemen dan Kementerian"}]'::jsonb,
            6,
            'Jangan digunakan untuk kementerian tertentu; kelaskan di 353 dan 354.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.33',
            'Pengambilan Keputusan Administrasi Negara',
            NULL,
            '352.33 Pengambilan Keputusan Administrasi Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":7,"raw_title":"352.33 Pengambilan Keputusan Administrasi Negara"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.34',
            'Perencanaan dan Kebijakan Administrasi Negara',
            NULL,
            '352.34 Perencanaan dan Kebijakan Administrasi Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kebijakan pemerintah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":7,"raw_title":"352.34 Perencanaan dan Kebijakan Administrasi Negara"}]'::jsonb,
            7,
            'Kebijakan pemerintah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.35',
            'Pengawasan Inspeksi Administrasi Negara',
            NULL,
            '352.35 Pengawasan Inspeksi Administrasi Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":7,"raw_title":"352.35 Pengawasan Inspeksi Administrasi Negara"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.43',
            'Pengawasan Keuangan Administrasi Negara',
            NULL,
            '352.43 Pengawasan Keuangan Administrasi Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Audit lembaga negara, audit pemerintah, audit pejabat pemerintahan, audit anggota dewan, laporan kekayaan pejabat negara masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":8,"raw_title":"352.43 Pengawasan Keuangan Administrasi Negara"}]'::jsonb,
            8,
            'Audit lembaga negara, audit pemerintah, audit pejabat pemerintahan, audit anggota dewan, laporan kekayaan pejabat negara masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.48',
            'Anggaran Administrasi Negara',
            NULL,
            '352.48 Anggaran Administrasi Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Karya komprehensif tentang anggaran negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":8,"raw_title":"352.48 Anggaran Administrasi Negara"}]'::jsonb,
            8,
            'Karya komprehensif tentang anggaran negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.54',
            'Inventaris Administrasi Negara',
            NULL,
            '352.54 Inventaris Administrasi Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":8,"raw_title":"352.54 Inventaris Administrasi Negara"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.63',
            'Pegawai Pemerintah',
            NULL,
            '352.63 Pegawai Pemerintah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Karya interdisipliner tentang pegawai pemerintah, rekruitmen dan seleksi pegawai negeri, job deskrispsi administrasi negara masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":9,"raw_title":"352.63 Pegawai Pemerintah"}]'::jsonb,
            9,
            'Karya interdisipliner tentang pegawai pemerintah, rekruitmen dan seleksi pegawai negeri, job deskrispsi administrasi negara masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.73',
            'Bantuan Keuangan Administrasi Negara',
            NULL,
            '352.73 Bantuan Keuangan Administrasi Negara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Dana bantuan pemerintah, bantuan hibah pemerintah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":9,"raw_title":"352.73 Bantuan Keuangan Administrasi Negara"}]'::jsonb,
            9,
            'Dana bantuan pemerintah, bantuan hibah pemerintah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.75',
            'Biro Sensus, Lembaga Sensus',
            NULL,
            '352.75 Biro Sensus, Lembaga Sensus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Biro survei dan lembaga survei masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":9,"raw_title":"352.75 Biro Sensus, Lembaga Sensus"}]'::jsonb,
            9,
            'Biro survei dan lembaga survei masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.88',
            'Ombudsmen',
            NULL,
            '352.88 Ombudsmen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":10,"raw_title":"352.88 Ombudsmen"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.105'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.105',
            'Terbitan Berseri Tingkat Jurisdiksional Administrasi Negara, Terbitan Berkala Tingkat Jurisdiksional Administrasi',
            NULL,
            '352.105 Terbitan Berseri Tingkat Jurisdiksional Administrasi Negara, Terbitan Berkala Tingkat Jurisdiksional Administrasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Negara"},{"type":"note","text":"Laporan administrasi badan pemerintah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":3,"raw_title":"352.105 Terbitan Berseri Tingkat Jurisdiksional Administrasi Negara, Terbitan Berkala Tingkat Jurisdiksional Administrasi"}]'::jsonb,
            3,
            'Negara
Laporan administrasi badan pemerintah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.112',
            'Administrasi Liga Bangsa-Bangsa',
            NULL,
            '352.112 Administrasi Liga Bangsa-Bangsa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":3,"raw_title":"352.112 Administrasi Liga Bangsa-Bangsa"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.113',
            'Administrasi Perserikatan Bangsa-Bangsa, Administrasi PBB',
            NULL,
            '352.113 Administrasi Perserikatan Bangsa-Bangsa, Administrasi PBB',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Manajemen Perserikatan Bangsa-Bangsa masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk UNESCO; kelaskan di 001.0601."},{"type":"exclusion_note","text":"Jangan digunakan untuk UNICEF; kelaskan di 344.0327."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":3,"raw_title":"352.113 Administrasi Perserikatan Bangsa-Bangsa, Administrasi PBB"}]'::jsonb,
            3,
            'Manajemen Perserikatan Bangsa-Bangsa masuk ke kelas ini.
Jangan digunakan untuk UNESCO; kelaskan di 001.0601.
Jangan digunakan untuk UNICEF; kelaskan di 344.0327.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.243',
            'Sekretariat Kabinet',
            NULL,
            '352.243 Sekretariat Kabinet',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":6,"raw_title":"352.243 Sekretariat Kabinet"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.293'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.293',
            'Kepala Departemen, Kepala Kementerian',
            NULL,
            '352.293 Kepala Departemen, Kepala Kementerian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.29' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":7,"raw_title":"352.293 Kepala Departemen, Kepala Kementerian"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.743'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.743',
            'Badan Penasehat',
            NULL,
            '352.743 Badan Penasehat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":9,"raw_title":"352.743 Badan Penasehat"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.1142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.1142',
            'Administrasi Uni Eropa',
            NULL,
            '352.1142 Administrasi Uni Eropa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Manajemen Uni Eropa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":3,"raw_title":"352.1142 Administrasi Uni Eropa"}]'::jsonb,
            3,
            'Manajemen Uni Eropa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.1153'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.1153',
            'Administrasi Liga Arab',
            NULL,
            '352.1153 Administrasi Liga Arab',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Manajemen Liga Arab masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":4,"raw_title":"352.1153 Administrasi Liga Arab"}]'::jsonb,
            4,
            'Manajemen Liga Arab masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.1159'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.1159',
            'Administrasi ASEAN',
            NULL,
            '352.1159 Administrasi ASEAN',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.11' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Manajemen ASEAN masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":4,"raw_title":"352.1159 Administrasi ASEAN"}]'::jsonb,
            4,
            'Manajemen ASEAN masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.209598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.209598',
            'Organisasi Administrasi di Indonesia',
            NULL,
            '352.209598 Organisasi Administrasi di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Organisasi administrasi negara, struktur organisasi administrasi negara di Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga jenis-jenis lembaga, departemen, kementerian, komisi administratif, badan usaha milik negara/BUMN, badan usaha milik"},{"type":"note","text":"daerah/BUMD, kantor wilayah administrasi negara."},{"type":"note","text":"Tambahkan pada nomor dasar 352.209 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: BUMD di Kota Banyuwangi 352.2095982882."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":5,"raw_title":"352.209598 Organisasi Administrasi di Indonesia"}]'::jsonb,
            5,
            'Organisasi administrasi negara, struktur organisasi administrasi negara di Indonesia masuk ke kelas ini.
Begitu juga jenis-jenis lembaga, departemen, kementerian, komisi administratif, badan usaha milik negara/BUMN, badan usaha milik
daerah/BUMD, kantor wilayah administrasi negara.
Tambahkan pada nomor dasar 352.209 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: BUMD di Kota Banyuwangi 352.2095982882.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.309598',
            'Manajemen Eksekutif Administrasi Negara di Indonesia',
            NULL,
            '352.309598 Manajemen Eksekutif Administrasi Negara di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":7,"raw_title":"352.309598 Manajemen Eksekutif Administrasi Negara di Indonesia"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.409598',
            'Administrasi Keuangan Negara di Indonesia',
            NULL,
            '352.409598 Administrasi Keuangan Negara di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Manajemen keuangan negara di Indonesia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":8,"raw_title":"352.409598 Administrasi Keuangan Negara di Indonesia"}]'::jsonb,
            8,
            'Manajemen keuangan negara di Indonesia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.509598',
            'Administrasi Properti dan Topik yang Berkaitan di Indonesia',
            NULL,
            '352.509598 Administrasi Properti dan Topik yang Berkaitan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Lembaga layanan umum masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang kontrak publik."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":8,"raw_title":"352.509598 Administrasi Properti dan Topik yang Berkaitan di Indonesia"}]'::jsonb,
            8,
            'Lembaga layanan umum masuk ke kelas ini.
Begitu juga karya komprehensif tentang kontrak publik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.809598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.809598',
            'Administrasi Negara Bentuk Pengawasan Umum di Indonesia',
            NULL,
            '352.809598 Administrasi Negara Bentuk Pengawasan Umum di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Inspektorat masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya interdisipliner tentang badan lisensi, badan akreditasi, badan sertifikasi, badan registrasi, badan perizinan negara."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":10,"raw_title":"352.809598 Administrasi Negara Bentuk Pengawasan Umum di Indonesia"}]'::jsonb,
            10,
            'Inspektorat masuk ke kelas ini.
Begitu juga karya interdisipliner tentang badan lisensi, badan akreditasi, badan sertifikasi, badan registrasi, badan perizinan negara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.1409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.1409598',
            'Administrasi Daerah Setingkat Provinsi di Indonesia',
            NULL,
            '352.1409598 Administrasi Daerah Setingkat Provinsi di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.14' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pemerintah provinsi/pemprov masuk ke kelas ini."},{"type":"note","text":"Begitu juga otonomi daerah/otoda."},{"type":"note","text":"Tambahkan pada nomor dasar 352.1409 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Pemerintah Provinsi Papua 352.1409559881, otonomi daerah di Nanggroe Aceh Darussalam 352.140959811."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":4,"raw_title":"352.1409598 Administrasi Daerah Setingkat Provinsi di Indonesia"}]'::jsonb,
            4,
            'Pemerintah provinsi/pemprov masuk ke kelas ini.
Begitu juga otonomi daerah/otoda.
Tambahkan pada nomor dasar 352.1409 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Pemerintah Provinsi Papua 352.1409559881, otonomi daerah di Nanggroe Aceh Darussalam 352.140959811.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.1509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.1509598',
            'Unit Menengah Administrasi Daerah di Indonesia',
            NULL,
            '352.1509598 Unit Menengah Administrasi Daerah di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pemerintah daerah dan pemerintah kabupaten masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 352.1509 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Pemerintah Daerah Kabupaten Magetan 352.15095982835."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":4,"raw_title":"352.1509598 Unit Menengah Administrasi Daerah di Indonesia"}]'::jsonb,
            4,
            'Pemerintah daerah dan pemerintah kabupaten masuk ke kelas ini.
Tambahkan pada nomor dasar 352.1509 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Pemerintah Daerah Kabupaten Magetan 352.15095982835.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.1609598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.1609598',
            'Administrasi Kota di Indonesia, Administrasi Perkotaan di Indonesia',
            NULL,
            '352.1609598 Administrasi Kota di Indonesia, Administrasi Perkotaan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.16' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pemerintah kota masuk ke kelas ini."},{"type":"note","text":"Begitu juga kecamatan, kelurahan, kawedanan, nagari, rukun tetangga/RT, rukun warga/RW di kota-kota."},{"type":"note","text":"Tambahkan pada nomor dasar 352.1609 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Pemerintah Kota Surabaya 352.16095982861, Pemerintah Kota Jayapura 352.16095988173."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":5,"raw_title":"352.1609598 Administrasi Kota di Indonesia, Administrasi Perkotaan di Indonesia"}]'::jsonb,
            5,
            'Pemerintah kota masuk ke kelas ini.
Begitu juga kecamatan, kelurahan, kawedanan, nagari, rukun tetangga/RT, rukun warga/RW di kota-kota.
Tambahkan pada nomor dasar 352.1609 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Pemerintah Kota Surabaya 352.16095982861, Pemerintah Kota Jayapura 352.16095988173.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.1709598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.1709598',
            'Administrasi Desa, Administrasi Pedesaan di Indonesia',
            NULL,
            '352.1709598 Administrasi Desa, Administrasi Pedesaan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.17' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pemerintahan desa masuk ke kelas ini."},{"type":"note","text":"Begitu juga kecamatan, kelurahan, kawedanan, nagari, rukun tetangga/RT, rukun warga/RW di desa-desa."},{"type":"note","text":"Tambahkan pada nomor dasar 352.1709 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Kecamatan Kauman Ponorogo 352.17095982811."},{"type":"note","text":"Organisasi Administrasi"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":5,"raw_title":"352.1709598 Administrasi Desa, Administrasi Pedesaan di Indonesia"}]'::jsonb,
            5,
            'Pemerintahan desa masuk ke kelas ini.
Begitu juga kecamatan, kelurahan, kawedanan, nagari, rukun tetangga/RT, rukun warga/RW di desa-desa.
Tambahkan pada nomor dasar 352.1709 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Kecamatan Kauman Ponorogo 352.17095982811.
Organisasi Administrasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.2309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.2309598',
            'Kekuasaan Eksekutif di Indonesia',
            NULL,
            '352.2309598 Kekuasaan Eksekutif di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Karya komprehensif tentang Kepala Negara Republik Indonesia, karya komprehensif tentang Presiden Republik Indonesia masuk ke"},{"type":"note","text":"kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk biografi Presiden Republik Indonesia lainnya; kelaskan di 923.1598 atau nomor opsional 92 + nama Presiden."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":6,"raw_title":"352.2309598 Kekuasaan Eksekutif di Indonesia"}]'::jsonb,
            6,
            'Karya komprehensif tentang Kepala Negara Republik Indonesia, karya komprehensif tentang Presiden Republik Indonesia masuk ke
kelas ini.
Jangan digunakan untuk biografi Presiden Republik Indonesia lainnya; kelaskan di 923.1598 atau nomor opsional 92 + nama Presiden.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.2409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.2409598',
            'Kabinet di Indonesia',
            NULL,
            '352.2409598 Kabinet di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"exclusion_note","text":"Jangan digunakan untuk Menteri Kabinet Republik Indonesia; kelaskan di 352.29309598."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":6,"raw_title":"352.2409598 Kabinet di Indonesia"}]'::jsonb,
            6,
            'Jangan digunakan untuk Menteri Kabinet Republik Indonesia; kelaskan di 352.29309598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.2509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.2509598',
            'Pemerintahan Gubernur di Indonesia',
            NULL,
            '352.2509598 Pemerintahan Gubernur di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Pemerintahan walikota dan bupati di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 352.2509 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Gubernur Provinsi Papua 352.2509559881, Gubernur Provinsi Nanggroe Aceh Darussalam 352.250959811, Walikota Surabaya"},{"type":"note","text":"352.25095982861, Bupati Magetan 352.25095982835."},{"type":"exclusion_note","text":"Jangan digunakan untuk untuk biografi gubernur, bupati, walikota di Indonesia; kelaskan di 923.2598."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":6,"raw_title":"352.2509598 Pemerintahan Gubernur di Indonesia"}]'::jsonb,
            6,
            'Pemerintahan walikota dan bupati di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 352.2509 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Gubernur Provinsi Papua 352.2509559881, Gubernur Provinsi Nanggroe Aceh Darussalam 352.250959811, Walikota Surabaya
352.25095982861, Bupati Magetan 352.25095982835.
Jangan digunakan untuk untuk biografi gubernur, bupati, walikota di Indonesia; kelaskan di 923.2598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.2909598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.2909598',
            'Organisasi Departemen dan Kementerian di Indonesia, Struktur Departemen dan Kementerian di Indonesia',
            NULL,
            '352.2909598 Organisasi Departemen dan Kementerian di Indonesia, Struktur Departemen dan Kementerian di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.29' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":7,"raw_title":"352.2909598 Organisasi Departemen dan Kementerian di Indonesia, Struktur Departemen dan Kementerian di Indonesia"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.3309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.3309598',
            'Pengambilan Keputusan Administrasi Negara di Indonesia',
            NULL,
            '352.3309598 Pengambilan Keputusan Administrasi Negara di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.33' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":7,"raw_title":"352.3309598 Pengambilan Keputusan Administrasi Negara di Indonesia"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.3409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.3409598',
            'Perencanaan dan Kebijakan Administrasi Negara di Indonesia',
            NULL,
            '352.3409598 Perencanaan dan Kebijakan Administrasi Negara di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":7,"raw_title":"352.3409598 Perencanaan dan Kebijakan Administrasi Negara di Indonesia"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.3509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.3509598',
            'Pengawasan Inspeksi Administrasi Negara di Indonesia',
            NULL,
            '352.3509598 Pengawasan Inspeksi Administrasi Negara di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.35' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":7,"raw_title":"352.3509598 Pengawasan Inspeksi Administrasi Negara di Indonesia"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.4309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.4309598',
            'Pengawasan Keuangan Administrasi Negara di Indonesia',
            NULL,
            '352.4309598 Pengawasan Keuangan Administrasi Negara di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Audit lembaga negara, audit pemerintah, audit pejabat pemerintahan, audit anggota dewan, laporan kekayaan pejabat negara di"},{"type":"note","text":"Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga Badan Pengawas Keuangan/BPK."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":8,"raw_title":"352.4309598 Pengawasan Keuangan Administrasi Negara di Indonesia"}]'::jsonb,
            8,
            'Audit lembaga negara, audit pemerintah, audit pejabat pemerintahan, audit anggota dewan, laporan kekayaan pejabat negara di
Indonesia masuk ke kelas ini.
Begitu juga Badan Pengawas Keuangan/BPK.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.4809598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.4809598',
            'Anggaran Administrasi Negara di Indonesia',
            NULL,
            '352.4809598 Anggaran Administrasi Negara di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.48' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Anggaran pendapatan dan belanja negara/APBN, anggaran pendapatan dan belanja daerah/APBD, anggaran dewan perwakilan rakyat"},{"type":"note","text":"di Indonesia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":8,"raw_title":"352.4809598 Anggaran Administrasi Negara di Indonesia"}]'::jsonb,
            8,
            'Anggaran pendapatan dan belanja negara/APBN, anggaran pendapatan dan belanja daerah/APBD, anggaran dewan perwakilan rakyat
di Indonesia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.5409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.5409598',
            'Inventaris Administrasi Negara Indonesia',
            NULL,
            '352.5409598 Inventaris Administrasi Negara Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.54' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Barang milik negara masuk ke kelas ini."},{"type":"note","text":"Begitu juga gedung, bangunan, tanah milik negara."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":8,"raw_title":"352.5409598 Inventaris Administrasi Negara Indonesia"}]'::jsonb,
            8,
            'Barang milik negara masuk ke kelas ini.
Begitu juga gedung, bangunan, tanah milik negara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.6309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.6309598',
            'Pegawai Pemerintah Republik Indonesia',
            NULL,
            '352.6309598 Pegawai Pemerintah Republik Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.63' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Rekruitmen dan seleksi pegawai negeri, job deskrispsi pegawai negeri masuk ke kelas ini."},{"type":"note","text":"Begitu juga pegawai negeri sipil/PNS."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":9,"raw_title":"352.6309598 Pegawai Pemerintah Republik Indonesia"}]'::jsonb,
            9,
            'Rekruitmen dan seleksi pegawai negeri, job deskrispsi pegawai negeri masuk ke kelas ini.
Begitu juga pegawai negeri sipil/PNS.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.7509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.7509598',
            'Biro Sensus di Indonesia, Lembaga Sensus di Indonesia',
            NULL,
            '352.7509598 Biro Sensus di Indonesia, Lembaga Sensus di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Biro survei dan lembaga survei di Indonesia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":9,"raw_title":"352.7509598 Biro Sensus di Indonesia, Lembaga Sensus di Indonesia"}]'::jsonb,
            9,
            'Biro survei dan lembaga survei di Indonesia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.8809598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.8809598',
            'Ombudsmen di Indonesia',
            NULL,
            '352.8809598 Ombudsmen di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.88' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Administrasi Negara yang Membawahi Bidang Khusus"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":10,"raw_title":"352.8809598 Ombudsmen di Indonesia"}]'::jsonb,
            10,
            'Administrasi Negara yang Membawahi Bidang Khusus'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.24309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.24309598',
            'Sekretariat Kabinet di Indonesia',
            NULL,
            '352.24309598 Sekretariat Kabinet di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":6,"raw_title":"352.24309598 Sekretariat Kabinet di Indonesia"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '352.29309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '352.29309598',
            'Kepala Departemen di Indonesia, Kepala Kementerian di Indonesia',
            NULL,
            '352.29309598 Kepala Departemen di Indonesia, Kepala Kementerian di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '352.293' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Anggota kabinet, menteri negara, sekretaris negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":7,"raw_title":"352.29309598 Kepala Departemen di Indonesia, Kepala Kementerian di Indonesia"}]'::jsonb,
            7,
            'Anggota kabinet, menteri negara, sekretaris negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.13',
            'Administrasi Negara Bidang Luar Negeri',
            NULL,
            '353.13 Administrasi Negara Bidang Luar Negeri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen luar negeri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":10,"raw_title":"353.13 Administrasi Negara Bidang Luar Negeri"}]'::jsonb,
            10,
            'Departemen luar negeri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.17',
            'Administrasi Negara Bidang Intelejen dan Kontraintelejen',
            NULL,
            '353.17 Administrasi Negara Bidang Intelejen dan Kontraintelejen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Organisasi spionase, badan spionase negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":10,"raw_title":"353.17 Administrasi Negara Bidang Intelejen dan Kontraintelejen"}]'::jsonb,
            10,
            'Organisasi spionase, badan spionase negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.36',
            'Administrasi Negara Bidang Kepolisian',
            NULL,
            '353.36 Administrasi Negara Bidang Kepolisian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen kepolisian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":11,"raw_title":"353.36 Administrasi Negara Bidang Kepolisian"}]'::jsonb,
            11,
            'Departemen kepolisian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.46',
            'Administrasi Negara Bidang Hukum Lainnya',
            NULL,
            '353.46 Administrasi Negara Bidang Hukum Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen bidang hukum lainnya masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":12,"raw_title":"353.46 Administrasi Negara Bidang Hukum Lainnya"}]'::jsonb,
            12,
            'Departemen bidang hukum lainnya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.53',
            'Program untuk Kesejahteraan Rakyat',
            NULL,
            '353.53 Program untuk Kesejahteraan Rakyat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":12,"raw_title":"353.53 Program untuk Kesejahteraan Rakyat"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.88',
            'Administrasi Negara Bidang Pendidikan Tinggi',
            NULL,
            '353.88 Administrasi Negara Bidang Pendidikan Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen pendidikan tinggi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":13,"raw_title":"353.88 Administrasi Negara Bidang Pendidikan Tinggi"}]'::jsonb,
            13,
            'Departemen pendidikan tinggi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.535'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.535',
            'Administrasi Negara Bidang Kewanitaan',
            NULL,
            '353.535 Administrasi Negara Bidang Kewanitaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen yang menangani bidang wanita masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":12,"raw_title":"353.535 Administrasi Negara Bidang Kewanitaan"}]'::jsonb,
            12,
            'Departemen yang menangani bidang wanita masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.536'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.536',
            'Administrasi Negara Bidang Anak-anak',
            NULL,
            '353.536 Administrasi Negara Bidang Anak-anak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen yang menangani bidang anak-anak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":12,"raw_title":"353.536 Administrasi Negara Bidang Anak-anak"}]'::jsonb,
            12,
            'Departemen yang menangani bidang anak-anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.109598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.109598',
            'Administrasi Negara Bidang Dalam dan Luar Negeri di Indonesia',
            NULL,
            '353.109598 Administrasi Negara Bidang Dalam dan Luar Negeri di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Dalam Negeri/Kemendagri, Kementerian Sekretariat Negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":10,"raw_title":"353.109598 Administrasi Negara Bidang Dalam dan Luar Negeri di Indonesia"}]'::jsonb,
            10,
            'Kementerian Dalam Negeri/Kemendagri, Kementerian Sekretariat Negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.209598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.209598',
            'Administrasi Negara Bidang Pertahanan di Indonesia',
            NULL,
            '353.209598 Administrasi Negara Bidang Pertahanan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Koordinator Bidang Politik, Hukum, dan Keamanan masuk ke kelas ini."},{"type":"note","text":"Begitu juga Kementerian Pertahanan/Kemenhan, Lembaga Ketahanan Nasional/Lemhanas."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":11,"raw_title":"353.209598 Administrasi Negara Bidang Pertahanan di Indonesia"}]'::jsonb,
            11,
            'Kementerian Koordinator Bidang Politik, Hukum, dan Keamanan masuk ke kelas ini.
Begitu juga Kementerian Pertahanan/Kemenhan, Lembaga Ketahanan Nasional/Lemhanas.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.309598',
            'Administrasi Negara Urusan Tertentu di Indonesia',
            NULL,
            '353.309598 Administrasi Negara Urusan Tertentu di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Pendayagunaan Aparatur Negara dan Reformasi Birokrasi/Kemenpan RB masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":11,"raw_title":"353.309598 Administrasi Negara Urusan Tertentu di Indonesia"}]'::jsonb,
            11,
            'Kementerian Pendayagunaan Aparatur Negara dan Reformasi Birokrasi/Kemenpan RB masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.409598',
            'Administrasi Negara Bidang Hukum dan Keadilan di Indonesia',
            NULL,
            '353.409598 Administrasi Negara Bidang Hukum dan Keadilan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Hukum dan Hak Asasi Manusia/Kemenkumham, Mahkamah Konstitusi/MK, Mahkamah Agung/MA, Komisi Yudisial/KY,"},{"type":"note","text":"Dewan Pertimbangan Agung/DPA masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":11,"raw_title":"353.409598 Administrasi Negara Bidang Hukum dan Keadilan di Indonesia"}]'::jsonb,
            11,
            'Kementerian Hukum dan Hak Asasi Manusia/Kemenkumham, Mahkamah Konstitusi/MK, Mahkamah Agung/MA, Komisi Yudisial/KY,
Dewan Pertimbangan Agung/DPA masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.509598',
            'Administrasi Negara Bidang Sosial dan Kesejahteraan di Indonesia',
            NULL,
            '353.509598 Administrasi Negara Bidang Sosial dan Kesejahteraan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Sosial/Kemensos masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":12,"raw_title":"353.509598 Administrasi Negara Bidang Sosial dan Kesejahteraan di Indonesia"}]'::jsonb,
            12,
            'Kementerian Sosial/Kemensos masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.609598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.609598',
            'Administrasi Negara Bidang Kesehatan di Indonesia',
            NULL,
            '353.609598 Administrasi Negara Bidang Kesehatan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Kesehatan/Kemenkes masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":13,"raw_title":"353.609598 Administrasi Negara Bidang Kesehatan di Indonesia"}]'::jsonb,
            13,
            'Kementerian Kesehatan/Kemenkes masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.709598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.709598',
            'Administrasi Negara Bidang Kebudayaan di Indonesia',
            NULL,
            '353.709598 Administrasi Negara Bidang Kebudayaan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Pariwisata/Kemenpar, Kementerian Koordinator Bidang Pembangunan Manusia dan Kebudayaan/Kemenko PMK masuk"},{"type":"note","text":"ke kelas ini."},{"type":"note","text":"Begitu juga Kementerian Agama/Kemenag."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":13,"raw_title":"353.709598 Administrasi Negara Bidang Kebudayaan di Indonesia"}]'::jsonb,
            13,
            'Kementerian Pariwisata/Kemenpar, Kementerian Koordinator Bidang Pembangunan Manusia dan Kebudayaan/Kemenko PMK masuk
ke kelas ini.
Begitu juga Kementerian Agama/Kemenag.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.809598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.809598',
            'Administrasi Negara Bidang Pendidikan di Indonesia',
            NULL,
            '353.809598 Administrasi Negara Bidang Pendidikan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Pendidikan dan Kebudayaan/Kemendkbud masuk ke kelas ini."},{"type":"note","text":"Begitu juga Dirjen Pendidikan Dasar dan Menengah/Dirjen Dikdasmen."},{"type":"note","text":"Begitu juga Kementerian Pemuda dan Olahraga Republik Indonesia/Kemenpora."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":13,"raw_title":"353.809598 Administrasi Negara Bidang Pendidikan di Indonesia"}]'::jsonb,
            13,
            'Kementerian Pendidikan dan Kebudayaan/Kemendkbud masuk ke kelas ini.
Begitu juga Dirjen Pendidikan Dasar dan Menengah/Dirjen Dikdasmen.
Begitu juga Kementerian Pemuda dan Olahraga Republik Indonesia/Kemenpora.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.909598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.909598',
            'Administrasi Negara Bidang Keselamatan di Indonesia',
            NULL,
            '353.909598 Administrasi Negara Bidang Keselamatan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Komisi Nasional Keselamatan Transportasi/KNKT masuk ke kelas ini."},{"type":"note","text":"Begitu juga Badan SAR Nasional/Basarnas, Badan Nasional Penanggulangan Bencana/BNPB."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":14,"raw_title":"353.909598 Administrasi Negara Bidang Keselamatan di Indonesia"}]'::jsonb,
            14,
            'Komisi Nasional Keselamatan Transportasi/KNKT masuk ke kelas ini.
Begitu juga Badan SAR Nasional/Basarnas, Badan Nasional Penanggulangan Bencana/BNPB.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.1309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.1309598',
            'Administrasi Negara Bidang Luar Negeri di Indonesia',
            NULL,
            '353.1309598 Administrasi Negara Bidang Luar Negeri di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Luar Negeri/Kemenlu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":10,"raw_title":"353.1309598 Administrasi Negara Bidang Luar Negeri di Indonesia"}]'::jsonb,
            10,
            'Kementerian Luar Negeri/Kemenlu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.1709598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.1709598',
            'Administrasi Negara Bidang Intelejen dan Kontraintelejen di Indonesia',
            NULL,
            '353.1709598 Administrasi Negara Bidang Intelejen dan Kontraintelejen di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.17' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Badan Intelejen Negara/BIN masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":11,"raw_title":"353.1709598 Administrasi Negara Bidang Intelejen dan Kontraintelejen di Indonesia"}]'::jsonb,
            11,
            'Badan Intelejen Negara/BIN masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.3609598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.3609598',
            'Administrasi Negara Bidang Kepolisian di Indonesia',
            NULL,
            '353.3609598 Administrasi Negara Bidang Kepolisian di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kepolisian Negara/POLRI masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":11,"raw_title":"353.3609598 Administrasi Negara Bidang Kepolisian di Indonesia"}]'::jsonb,
            11,
            'Kepolisian Negara/POLRI masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.4609598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.4609598',
            'Administrasi Negara Bidang Hukum Lainnya di Indonesia',
            NULL,
            '353.4609598 Administrasi Negara Bidang Hukum Lainnya di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Komisi Nasional Hak Asasi Manusia/Komnas HAM, Komisi Pemberantasan Korupsi/KPK masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":12,"raw_title":"353.4609598 Administrasi Negara Bidang Hukum Lainnya di Indonesia"}]'::jsonb,
            12,
            'Komisi Nasional Hak Asasi Manusia/Komnas HAM, Komisi Pemberantasan Korupsi/KPK masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.5309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.5309598',
            'Program untuk Kesejahteraan Rakyat di Indonesia',
            NULL,
            '353.5309598 Program untuk Kesejahteraan Rakyat di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.53' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Karya komprehensif tentang program pemerintah untuk kesejahteraan rakyat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":12,"raw_title":"353.5309598 Program untuk Kesejahteraan Rakyat di Indonesia"}]'::jsonb,
            12,
            'Karya komprehensif tentang program pemerintah untuk kesejahteraan rakyat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.8809598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.8809598',
            'Administrasi Negara Bidang Pendidikan Tinggi di Indonesia',
            NULL,
            '353.8809598 Administrasi Negara Bidang Pendidikan Tinggi di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.88' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Dirjen Pendidikan Tinggi/Dirjen Dikti, Kementerian Riset, Teknologi, dan Pendidikan Tinggi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":14,"raw_title":"353.8809598 Administrasi Negara Bidang Pendidikan Tinggi di Indonesia"}]'::jsonb,
            14,
            'Dirjen Pendidikan Tinggi/Dirjen Dikti, Kementerian Riset, Teknologi, dan Pendidikan Tinggi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.53509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.53509598',
            'Administrasi Negara Bidang Kewanitaan di Indonesia',
            NULL,
            '353.53509598 Administrasi Negara Bidang Kewanitaan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.535' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Pemberdayaan Perempuan dan Perlindungan Anak, Komisi Nasional Anti Kekerasan terhadap Perempuan/Komnas"},{"type":"note","text":"Perempuan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":12,"raw_title":"353.53509598 Administrasi Negara Bidang Kewanitaan di Indonesia"}]'::jsonb,
            12,
            'Kementerian Pemberdayaan Perempuan dan Perlindungan Anak, Komisi Nasional Anti Kekerasan terhadap Perempuan/Komnas
Perempuan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '353.53609598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '353.53609598',
            'Administrasi Negara Bidang Anak-anak di Indonesia',
            NULL,
            '353.53609598 Administrasi Negara Bidang Anak-anak di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '353.536' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Komisi Nasional Perlindungan Anak Indonesia/KPAI masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":13,"raw_title":"353.53609598 Administrasi Negara Bidang Anak-anak di Indonesia"}]'::jsonb,
            13,
            'Komisi Nasional Perlindungan Anak Indonesia/KPAI masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.34',
            'Administrasi Negara Bidang Pertanahan dan Sumber Daya Alam',
            NULL,
            '354.34 Administrasi Negara Bidang Pertanahan dan Sumber Daya Alam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen pertanahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":14,"raw_title":"354.34 Administrasi Negara Bidang Pertanahan dan Sumber Daya Alam"}]'::jsonb,
            14,
            'Departemen pertanahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.36',
            'Administrasi Negara Bidang Perairan',
            NULL,
            '354.36 Administrasi Negara Bidang Perairan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Perusahaan air negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":15,"raw_title":"354.36 Administrasi Negara Bidang Perairan"}]'::jsonb,
            15,
            'Perusahaan air negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.39',
            'Administrasi Negara Bidang Pertambangan',
            NULL,
            '354.39 Administrasi Negara Bidang Pertambangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":15,"raw_title":"354.39 Administrasi Negara Bidang Pertambangan"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.45',
            'Administrasi Negara Bidang Perminyakan',
            NULL,
            '354.45 Administrasi Negara Bidang Perminyakan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Perminyakan negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":15,"raw_title":"354.45 Administrasi Negara Bidang Perminyakan"}]'::jsonb,
            15,
            'Perminyakan negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.47',
            'Administrasi Negara Bidang Tenaga Nuklir',
            NULL,
            '354.47 Administrasi Negara Bidang Tenaga Nuklir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Departemen di bidang teknologi nuklir masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":15,"raw_title":"354.47 Administrasi Negara Bidang Tenaga Nuklir"}]'::jsonb,
            15,
            'Departemen di bidang teknologi nuklir masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.49',
            'Administrasi Negara di Bidang Listrik, Administrasi Negara di Bidang Kelistrikan',
            NULL,
            '354.49 Administrasi Negara di Bidang Listrik, Administrasi Negara di Bidang Kelistrikan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Perusahaan listrik negara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":16,"raw_title":"354.49 Administrasi Negara di Bidang Listrik, Administrasi Negara di Bidang Kelistrikan"}]'::jsonb,
            16,
            'Perusahaan listrik negara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.9211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.9211',
            'Organisasi Buruh Internasional',
            NULL,
            '354.9211 Organisasi Buruh Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Ilmu Kemiliteran"}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":18,"raw_title":"354.9211 Organisasi Buruh Internasional"}]'::jsonb,
            18,
            'Ilmu Kemiliteran'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.309598',
            'Administrasi Negara Bidang Lingkungan di Indonesia',
            NULL,
            '354.309598 Administrasi Negara Bidang Lingkungan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Lingkungan Hidup dan Kehutanan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":14,"raw_title":"354.309598 Administrasi Negara Bidang Lingkungan di Indonesia"}]'::jsonb,
            14,
            'Kementerian Lingkungan Hidup dan Kehutanan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.409598',
            'Administrasi Negara Bidang Energi di Indonesia',
            NULL,
            '354.409598 Administrasi Negara Bidang Energi di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Energi dan Sumber Daya Mineral masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":15,"raw_title":"354.409598 Administrasi Negara Bidang Energi di Indonesia"}]'::jsonb,
            15,
            'Kementerian Energi dan Sumber Daya Mineral masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.509598',
            'Administrasi Negara Bidang Pertanian di Indonesia',
            NULL,
            '354.509598 Administrasi Negara Bidang Pertanian di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Pertanian, Kementerian Kelautan, dan Perikanan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":16,"raw_title":"354.509598 Administrasi Negara Bidang Pertanian di Indonesia"}]'::jsonb,
            16,
            'Kementerian Pertanian, Kementerian Kelautan, dan Perikanan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.809598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.809598',
            'Administrasi Negara Bidang Keuangan di Indonesia',
            NULL,
            '354.809598 Administrasi Negara Bidang Keuangan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Keuangan, Kementerian Koperasi, dan Usaha Kecil dan Menengah, Direktoral Jenderal Pajak, Direktoral Jenderal Bea"},{"type":"note","text":"Cukai masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":17,"raw_title":"354.809598 Administrasi Negara Bidang Keuangan di Indonesia"}]'::jsonb,
            17,
            'Kementerian Keuangan, Kementerian Koperasi, dan Usaha Kecil dan Menengah, Direktoral Jenderal Pajak, Direktoral Jenderal Bea
Cukai masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.909598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.909598',
            'Administrasi Negara Bidang Tenaga Kerja di Indonesia',
            NULL,
            '354.909598 Administrasi Negara Bidang Tenaga Kerja di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Ketenagakerjaan/Kemenaker masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":18,"raw_title":"354.909598 Administrasi Negara Bidang Tenaga Kerja di Indonesia"}]'::jsonb,
            18,
            'Kementerian Ketenagakerjaan/Kemenaker masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.3409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.3409598',
            'Administrasi Negara Bidang Pertanahan di Indonesia',
            NULL,
            '354.3409598 Administrasi Negara Bidang Pertanahan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Agraria dan Tata Ruang, Kementerian Desa, Pembangunan Daerah Tertinggal, dan Transmigrasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":14,"raw_title":"354.3409598 Administrasi Negara Bidang Pertanahan di Indonesia"}]'::jsonb,
            14,
            'Kementerian Agraria dan Tata Ruang, Kementerian Desa, Pembangunan Daerah Tertinggal, dan Transmigrasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.3609598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.3609598',
            'Administrasi Negara Bidang Perairan di Indonesia',
            NULL,
            '354.3609598 Administrasi Negara Bidang Perairan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Perusahaan Daerah Air Minum/PDAM masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":15,"raw_title":"354.3609598 Administrasi Negara Bidang Perairan di Indonesia"}]'::jsonb,
            15,
            'Perusahaan Daerah Air Minum/PDAM masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.3909598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.3909598',
            'Administrasi Negara Bidang Pertambangan di Indonesia',
            NULL,
            '354.3909598 Administrasi Negara Bidang Pertambangan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.39' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"PT Aneka Tambang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":15,"raw_title":"354.3909598 Administrasi Negara Bidang Pertambangan di Indonesia"}]'::jsonb,
            15,
            'PT Aneka Tambang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.4509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.4509598',
            'Administrasi Negara Bidang Perminyakan di Indonesia',
            NULL,
            '354.4509598 Administrasi Negara Bidang Perminyakan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.45' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Perusahaan Tambang Minyak Indonesia/Pertamina masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":15,"raw_title":"354.4509598 Administrasi Negara Bidang Perminyakan di Indonesia"}]'::jsonb,
            15,
            'Perusahaan Tambang Minyak Indonesia/Pertamina masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.4709598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.4709598',
            'Administrasi Negara Bidang Tenaga Nuklir di Indonesia',
            NULL,
            '354.4709598 Administrasi Negara Bidang Tenaga Nuklir di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.47' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Badan Tenaga Nuklir Nasional/BATAN masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":16,"raw_title":"354.4709598 Administrasi Negara Bidang Tenaga Nuklir di Indonesia"}]'::jsonb,
            16,
            'Badan Tenaga Nuklir Nasional/BATAN masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.4909598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.4909598',
            'Administrasi Negara di Bidang Listrik, Administrasi Negara di Bidang Kelistrikan di Indonesia',
            NULL,
            '354.4909598 Administrasi Negara di Bidang Listrik, Administrasi Negara di Bidang Kelistrikan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.49' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Perusahaan Listrik Negara/PLN masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":16,"raw_title":"354.4909598 Administrasi Negara di Bidang Listrik, Administrasi Negara di Bidang Kelistrikan di Indonesia"}]'::jsonb,
            16,
            'Perusahaan Listrik Negara/PLN masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.6409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.6409598',
            'Administrasi Negara Bidang Pembangunan di Indonesia',
            NULL,
            '354.6409598 Administrasi Negara Bidang Pembangunan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.64' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Perencanaan Pembangunan Nasional, Kementerian Pekerjaan Umum dan Perumahan Rakyat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":16,"raw_title":"354.6409598 Administrasi Negara Bidang Pembangunan di Indonesia"}]'::jsonb,
            16,
            'Kementerian Perencanaan Pembangunan Nasional, Kementerian Pekerjaan Umum dan Perumahan Rakyat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.6509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.6509598',
            'Administrasi Negara Bidang Industri di Indonesia',
            NULL,
            '354.6509598 Administrasi Negara Bidang Industri di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.65' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Perindustrian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":16,"raw_title":"354.6509598 Administrasi Negara Bidang Industri di Indonesia"}]'::jsonb,
            16,
            'Kementerian Perindustrian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.7309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.7309598',
            'Administrasi Negara Bidang Perdagangan di Indonesia',
            NULL,
            '354.7309598 Administrasi Negara Bidang Perdagangan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.73' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Perdagangan/Kemendag masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":17,"raw_title":"354.7309598 Administrasi Negara Bidang Perdagangan di Indonesia"}]'::jsonb,
            17,
            'Kementerian Perdagangan/Kemendag masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.7509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.7509598',
            'Administrasi Negara Bidang Komunikasi di Indonesia',
            NULL,
            '354.7509598 Administrasi Negara Bidang Komunikasi di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Komunikasi dan Informatika/Kemenkominfo masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":17,"raw_title":"354.7509598 Administrasi Negara Bidang Komunikasi di Indonesia"}]'::jsonb,
            17,
            'Kementerian Komunikasi dan Informatika/Kemenkominfo masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '354.7609598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '354.7609598',
            'Administrasi Negara Bidang Transportasi di Indonesia',
            NULL,
            '354.7609598 Administrasi Negara Bidang Transportasi di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '354.76' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Administrasi Negara dan Ilmu Kemiliteran"},{"type":"note","text":"Kementerian Perhubungan/Kemenhub masuk ke kelas ini."},{"type":"note","text":"Begitu juga Dinas Lalu Lintas dan Angkutan Jalan Raya/DLLAJR."}]'::jsonb,
            '[{"file":"Kelas 350-359.pdf","page":17,"raw_title":"354.7609598 Administrasi Negara Bidang Transportasi di Indonesia"}]'::jsonb,
            17,
            'Kementerian Perhubungan/Kemenhub masuk ke kelas ini.
Begitu juga Dinas Lalu Lintas dan Angkutan Jalan Raya/DLLAJR.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 350–354 (Administrasi Pemerintahan & Pelayanan Publik) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
