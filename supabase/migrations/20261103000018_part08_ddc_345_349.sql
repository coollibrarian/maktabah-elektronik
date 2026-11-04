-- ====================================================================
-- Maktabah Elektronik — DDC 345–349 (Hukum Pidana, Acara & Hukum Wilayah Tertentu) (Bagian 08 dari 16)
-- Total Entri: 96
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '348.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '348.001',
            'Filsafat dan Teori Perundang-undangan, Regulasi, Perkara',
            NULL,
            '348.001 Filsafat dan Teori Perundang-undangan, Regulasi, Perkara',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":49,"raw_title":"348.001 Filsafat dan Teori Perundang-undangan, Regulasi, Perkara"}]'::jsonb,
            49,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '348.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '348.01',
            'Rencana Undang-Undang, Rancangan Undang-Undang',
            NULL,
            '348.01 Rencana Undang-Undang, Rancangan Undang-Undang',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 348.59801 untuk rancangan undang-undang di"},{"type":"note","text":"indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":50,"raw_title":"348.01 Rencana Undang-Undang, Rancangan Undang-Undang"}]'::jsonb,
            50,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 348.59801 untuk rancangan undang-undang di
indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '348.001 - 348.008'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '348.001 - 348.008',
            'Subdivisi Standar dari Perundang-undangan, Regulasi, Perkara',
            NULL,
            '348.001 - 348.008 Subdivisi Standar dari Perundang-undangan, Regulasi, Perkara',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":49,"raw_title":"348.001 - 348.008 Subdivisi Standar dari Perundang-undangan, Regulasi, Perkara"}]'::jsonb,
            49,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '348.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '348.02',
            'Perundang-Undangan, Undang-Undang, Peraturan-Peraturan, Regulasi',
            NULL,
            '348.02 Perundang-Undangan, Undang-Undang, Peraturan-Peraturan, Regulasi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Statuta masuk ke kelas ini."},{"type":"note","text":"Perkara"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":50,"raw_title":"348.02 Perundang-Undangan, Undang-Undang, Peraturan-Peraturan, Regulasi"}]'::jsonb,
            50,
            'Statuta masuk ke kelas ini.
Perkara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '348.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '348.003',
            'Kamus Perundang-undangan, Regulasi, Perkara; Ensiklopedia Perundang-Undangan, Regulasi, Perkara; Konkordans',
            NULL,
            '348.003 Kamus Perundang-undangan, Regulasi, Perkara; Ensiklopedia Perundang-Undangan, Regulasi, Perkara; Konkordans',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Perundang-Undangan, Regulasi, Perkara"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":50,"raw_title":"348.003 Kamus Perundang-undangan, Regulasi, Perkara; Ensiklopedia Perundang-Undangan, Regulasi, Perkara; Konkordans"}]'::jsonb,
            50,
            'Perundang-Undangan, Regulasi, Perkara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '348.3 - 348.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '348.3 - 348.9',
            'Jurisdiksi dan Wilayah Tertentu Undang-Undang dan Peraturan',
            NULL,
            '348.3 - 348.9 Jurisdiksi dan Wilayah Tertentu Undang-Undang dan Peraturan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan pada nomor dasar 348 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: undang-undang dan peraturan di Australia 348.94, undang-undang dan peraturan di Inggris 348.42."},{"type":"note","text":"Tambahkan pada nomor dasar 348 mengikuti 348.01 - 348.05."},{"type":"example","text":"Contoh: rancangan undang-undang di Indonesia 348.59801, kasus hukum di Indonesia 348.59804."},{"type":"note","text":"Perundang-undangan dari Jurisdiksi Wilayah Tertentu, Organisasi Regional Antara Pemerintahan"},{"type":"note","text":"Tertentu"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":51,"raw_title":"348.3 - 348.9 Jurisdiksi dan Wilayah Tertentu Undang-Undang dan Peraturan"}]'::jsonb,
            51,
            'Tambahkan pada nomor dasar 348 notasi 3 - 9 dari Tabel 2 .
Contoh: undang-undang dan peraturan di Australia 348.94, undang-undang dan peraturan di Inggris 348.42.
Tambahkan pada nomor dasar 348 mengikuti 348.01 - 348.05.
Contoh: rancangan undang-undang di Indonesia 348.59801, kasus hukum di Indonesia 348.59804.
Perundang-undangan dari Jurisdiksi Wilayah Tertentu, Organisasi Regional Antara Pemerintahan
Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '348.004'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '348.004',
            'Kodifikasi Hukum',
            NULL,
            '348.004 Kodifikasi Hukum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":50,"raw_title":"348.004 Kodifikasi Hukum"}]'::jsonb,
            50,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '348.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '348.04',
            'Kasus Pengadilan, Perkara Pengadilan',
            NULL,
            '348.04 Kasus Pengadilan, Perkara Pengadilan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 348.59804 untuk kasus hukum di indonesia."},{"type":"note","text":"Karya komprehensif tentang kasus dan perkara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":51,"raw_title":"348.04 Kasus Pengadilan, Perkara Pengadilan"}]'::jsonb,
            51,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 348.59804 untuk kasus hukum di indonesia.
Karya komprehensif tentang kasus dan perkara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '348.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '348.005',
            'Terbitan Berseri Perundang-undangan, Regulasi, Perkara; Terbitan Berkala Perundang-Undangan, Regulasi, Perkara',
            NULL,
            '348.005 Terbitan Berseri Perundang-undangan, Regulasi, Perkara; Terbitan Berkala Perundang-Undangan, Regulasi, Perkara',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Majalah perundang-undangan, regulasi, perkara; jurnal perundang-undangan, regulasi, perkara; buletin perundang-undangan, regulasi,"},{"type":"note","text":"perkara masuk ke kelas ini."},{"type":"note","text":"Perundang-undangan, Regulasi"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":50,"raw_title":"348.005 Terbitan Berseri Perundang-undangan, Regulasi, Perkara; Terbitan Berkala Perundang-Undangan, Regulasi, Perkara"}]'::jsonb,
            50,
            'Majalah perundang-undangan, regulasi, perkara; jurnal perundang-undangan, regulasi, perkara; buletin perundang-undangan, regulasi,
perkara masuk ke kelas ini.
Perundang-undangan, Regulasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '348.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '348.05',
            'Menteri Kehakiman',
            NULL,
            '348.05 Menteri Kehakiman',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":51,"raw_title":"348.05 Menteri Kehakiman"}]'::jsonb,
            51,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '348.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '348.0025',
            'Direktori Perundang-Undangan, Regulasi, Perkara',
            NULL,
            '348.0025 Direktori Perundang-Undangan, Regulasi, Perkara',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":49,"raw_title":"348.0025 Direktori Perundang-Undangan, Regulasi, Perkara"}]'::jsonb,
            49,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345',
            'Hukum Pidana',
            NULL,
            '345 Hukum Pidana',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum pidana internasional masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk hukum pidana di Indonesia; kelaskan di 345.598."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":33,"raw_title":"345 Hukum Pidana"}]'::jsonb,
            33,
            'Hukum pidana internasional masuk ke kelas ini.
Jangan digunakan untuk hukum pidana di Indonesia; kelaskan di 345.598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346',
            'Hukum Privat, Hukum Perdata',
            NULL,
            '346 Hukum Privat, Hukum Perdata',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"exclusion_note","text":"Jangan digunakan untuk hukum perdata di Indonesia; kelaskan di 346.598."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":38,"raw_title":"346 Hukum Privat, Hukum Perdata"}]'::jsonb,
            38,
            'Jangan digunakan untuk hukum perdata di Indonesia; kelaskan di 346.598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347',
            'Hukum Acara Perdata dan Pengadilan',
            NULL,
            '347 Hukum Acara Perdata dan Pengadilan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Karya komprehensif tentang hukum acara pidana dan perdata, administrasi pengadilan, kerjasama yudisial, judicial review masuk ke"},{"type":"note","text":"kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk hukum perdata saja; kelaskan di 346."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang pengadilan; kelaskan di 347.01."},{"type":"exclusion_note","text":"Jangan digunakan untuk Kitab Undang-Undang Hukum Perdata di Indonesia; kelaskan di 347.598."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":44,"raw_title":"347 Hukum Acara Perdata dan Pengadilan"}]'::jsonb,
            44,
            'Karya komprehensif tentang hukum acara pidana dan perdata, administrasi pengadilan, kerjasama yudisial, judicial review masuk ke
kelas ini.
Jangan digunakan untuk hukum perdata saja; kelaskan di 346.
Jangan digunakan untuk karya komprehensif tentang pengadilan; kelaskan di 347.01.
Jangan digunakan untuk Kitab Undang-Undang Hukum Perdata di Indonesia; kelaskan di 347.598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '348.046'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '348.046',
            'Pendalaman Kasus',
            NULL,
            '348.046 Pendalaman Kasus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '348.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":51,"raw_title":"348.046 Pendalaman Kasus"}]'::jsonb,
            51,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '349'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '349',
            'Perundang-undangan dari Jurisdiksi Wilayah Tertentu',
            NULL,
            '349 Perundang-undangan dari Jurisdiksi Wilayah Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '340' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Peraturan pemerintah di negara tertentu masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk peraturan pemerintah di Indonesia; kelaskan di 349.598."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":51,"raw_title":"349 Perundang-undangan dari Jurisdiksi Wilayah Tertentu"}]'::jsonb,
            51,
            'Peraturan pemerintah di negara tertentu masuk ke kelas ini.
Jangan digunakan untuk peraturan pemerintah di Indonesia; kelaskan di 349.598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.001',
            'Filsafat dan Teori Hukum Pidana',
            NULL,
            '345.001 Filsafat dan Teori Hukum Pidana',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":33,"raw_title":"345.001 Filsafat dan Teori Hukum Pidana"}]'::jsonb,
            33,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.01',
            'Pengadilan Pidana, Pengadilan Kriminal',
            NULL,
            '345.01 Pengadilan Pidana, Pengadilan Kriminal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59801 untuk pengadilan pidana di Indonesia,"},{"type":"note","text":"pengadilan kriminal di Indonesia."},{"type":"note","text":"Pengadilan tindak pidana korupsi/pengadilan tipikor masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang pengadilan; kelaskan di 347.01."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":34,"raw_title":"345.01 Pengadilan Pidana, Pengadilan Kriminal"}]'::jsonb,
            34,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59801 untuk pengadilan pidana di Indonesia,
pengadilan kriminal di Indonesia.
Pengadilan tindak pidana korupsi/pengadilan tipikor masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang pengadilan; kelaskan di 347.01.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.001 - 345.008'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.001 - 345.008',
            'Subdivisi Standar dari Hukum Pidana',
            NULL,
            '345.001 - 345.008 Subdivisi Standar dari Hukum Pidana',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":33,"raw_title":"345.001 - 345.008 Subdivisi Standar dari Hukum Pidana"}]'::jsonb,
            33,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.02',
            'Kejahatan, Hukum Kejahatan, Hukum Tindak Pidana',
            NULL,
            '345.02 Kejahatan, Hukum Kejahatan, Hukum Tindak Pidana',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59802 untuk hukum kejahatan di Indonesia,"},{"type":"note","text":"hukum tindak pidana di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":34,"raw_title":"345.02 Kejahatan, Hukum Kejahatan, Hukum Tindak Pidana"}]'::jsonb,
            34,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59802 untuk hukum kejahatan di Indonesia,
hukum tindak pidana di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.003',
            'Kamus Hukum Pidana, Ensiklopedia Hukum Pidana, Konkordans Hukum Pidana',
            NULL,
            '345.003 Kamus Hukum Pidana, Ensiklopedia Hukum Pidana, Konkordans Hukum Pidana',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":33,"raw_title":"345.003 Kamus Hukum Pidana, Ensiklopedia Hukum Pidana, Konkordans Hukum Pidana"}]'::jsonb,
            33,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.03',
            'Pelaku Kejahatan, Penjahat',
            NULL,
            '345.03 Pelaku Kejahatan, Penjahat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59803 untuk pelaku kejahatan di Indonesia."},{"type":"note","text":"Terpidana, terdakwa, terhukum, narapidana masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":34,"raw_title":"345.03 Pelaku Kejahatan, Penjahat"}]'::jsonb,
            34,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59803 untuk pelaku kejahatan di Indonesia.
Terpidana, terdakwa, terhukum, narapidana masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.3 - 345.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.3 - 345.9',
            'Jurisdiksi dan Wilayah Tertentu Hukum Pidana',
            NULL,
            '345.3 - 345.9 Jurisdiksi dan Wilayah Tertentu Hukum Pidana',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan pada nomor dasar 345 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: hukum pidana Australia 345.94, hukum pidana Inggris 345.42."},{"type":"note","text":"Tambahkan pada nomor dasar 345 mengikuti 345.01 - 345.08."},{"type":"example","text":"Contoh: pengadilan kriminal di Indonesia 345.59801, hak-hak tersangka di Indonesia 345.598056."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":37,"raw_title":"345.3 - 345.9 Jurisdiksi dan Wilayah Tertentu Hukum Pidana"}]'::jsonb,
            37,
            'Tambahkan pada nomor dasar 345 notasi 3 - 9 dari Tabel 2 .
Contoh: hukum pidana Australia 345.94, hukum pidana Inggris 345.42.
Tambahkan pada nomor dasar 345 mengikuti 345.01 - 345.08.
Contoh: pengadilan kriminal di Indonesia 345.59801, hak-hak tersangka di Indonesia 345.598056.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.04',
            'Pertanggungjawaban Hukum, Putusan Bersalah',
            NULL,
            '345.04 Pertanggungjawaban Hukum, Putusan Bersalah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59804 untuk pertanggungjawaban hukum di"},{"type":"note","text":"Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":35,"raw_title":"345.04 Pertanggungjawaban Hukum, Putusan Bersalah"}]'::jsonb,
            35,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59804 untuk pertanggungjawaban hukum di
Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.005',
            'Terbitan Berseri Hukum Pidana, Terbitan Berkala Hukum Pidana',
            NULL,
            '345.005 Terbitan Berseri Hukum Pidana, Terbitan Berkala Hukum Pidana',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Majalah hukum pidana, jurnal hukum pidana, buletin hukum pidana masuk ke kelas ini."},{"type":"note","text":"Pengadilan Pidana, Pengadilan Kriminal"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":33,"raw_title":"345.005 Terbitan Berseri Hukum Pidana, Terbitan Berkala Hukum Pidana"}]'::jsonb,
            33,
            'Majalah hukum pidana, jurnal hukum pidana, buletin hukum pidana masuk ke kelas ini.
Pengadilan Pidana, Pengadilan Kriminal'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.05',
            'Prosedur Pidana',
            NULL,
            '345.05 Prosedur Pidana',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59805 untuk prosedur pidana di Indonesia."},{"type":"note","text":"Penuntutan pidana, pembelaan pidana masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":35,"raw_title":"345.05 Prosedur Pidana"}]'::jsonb,
            35,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59805 untuk prosedur pidana di Indonesia.
Penuntutan pidana, pembelaan pidana masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.06',
            'Barang Bukti Kriminal',
            NULL,
            '345.06 Barang Bukti Kriminal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59806 untuk barang bukti kriminal, saksi dalam"},{"type":"note","text":"kasus pidana, hak perlindungan saksi dalam kasus pidana di Indonesia."},{"type":"note","text":"Saksi dalam kasus pidana masuk ke kelas ini."},{"type":"note","text":"Begitu juga hak perlindungan saksi."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":36,"raw_title":"345.06 Barang Bukti Kriminal"}]'::jsonb,
            36,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59806 untuk barang bukti kriminal, saksi dalam
kasus pidana, hak perlindungan saksi dalam kasus pidana di Indonesia.
Saksi dalam kasus pidana masuk ke kelas ini.
Begitu juga hak perlindungan saksi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.07',
            'Sidang Pidana Kriminal, Prosedur Pengadilan Pidana',
            NULL,
            '345.07 Sidang Pidana Kriminal, Prosedur Pengadilan Pidana',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59807 untuk sidang pidana kriminal di"},{"type":"note","text":"Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":36,"raw_title":"345.07 Sidang Pidana Kriminal, Prosedur Pengadilan Pidana"}]'::jsonb,
            36,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59807 untuk sidang pidana kriminal di
Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.08',
            'Pengadilan Anak dan Remaja',
            NULL,
            '345.08 Pengadilan Anak dan Remaja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59808 untuk pengadilan anak dan remaja di"},{"type":"note","text":"Indonesia."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang pengadilan; kelaskan di 347.01."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":37,"raw_title":"345.08 Pengadilan Anak dan Remaja"}]'::jsonb,
            37,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.59808 untuk pengadilan anak dan remaja di
Indonesia.
Jangan digunakan untuk karya komprehensif tentang pengadilan; kelaskan di 347.01.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.023 - 345.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.023 - 345.028',
            'Hukum Kejahatan Tertentu, Hukum Tindak Pidana Tertentu',
            NULL,
            '345.023 - 345.028 Hukum Kejahatan Tertentu, Hukum Tindak Pidana Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan pada nomor dasar 345.02 dengan mengikuti angka 364.1 dalam 364.13 - 364.18."},{"type":"example","text":"Contoh: hukum pelanggaran politik 345.0231 (bukan 345.02364131), hukum terorisme 345.02317 (bukan 345.023641317), hukum"},{"type":"note","text":"tindak pidana korupsi 345.02323 (bukan 345.023641323), hukum genosida 345.0251 (bukan 345.02364151), hukum pembunuhan"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":34,"raw_title":"345.023 - 345.028 Hukum Kejahatan Tertentu, Hukum Tindak Pidana Tertentu"}]'::jsonb,
            34,
            'Tambahkan pada nomor dasar 345.02 dengan mengikuti angka 364.1 dalam 364.13 - 364.18.
Contoh: hukum pelanggaran politik 345.0231 (bukan 345.02364131), hukum terorisme 345.02317 (bukan 345.023641317), hukum
tindak pidana korupsi 345.02323 (bukan 345.023641323), hukum genosida 345.0251 (bukan 345.02364151), hukum pembunuhan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.0025',
            'Direktori Hukum Pidana',
            NULL,
            '345.0025 Direktori Hukum Pidana',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":33,"raw_title":"345.0025 Direktori Hukum Pidana"}]'::jsonb,
            33,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.598',
            'Hukum Acara Pidana Indonesia',
            NULL,
            '345.598 Hukum Acara Pidana Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"KUHP/Kitab Undang-Undang Hukum Pidana masuk ke kelas ini."},{"type":"note","text":"Hukum Privat, Hukum Perdata"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":37,"raw_title":"345.598 Hukum Acara Pidana Indonesia"}]'::jsonb,
            37,
            'KUHP/Kitab Undang-Undang Hukum Pidana masuk ke kelas ini.
Hukum Privat, Hukum Perdata'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.001',
            'Filsafat dan Teori Hukum Perdata',
            NULL,
            '346.001 Filsafat dan Teori Hukum Perdata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":38,"raw_title":"346.001 Filsafat dan Teori Hukum Perdata"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.01',
            'Hukum Pribadi dan Keluarga',
            NULL,
            '346.01 Hukum Pribadi dan Keluarga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":38,"raw_title":"346.01 Hukum Pribadi dan Keluarga"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.001 - 346.008'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.001 - 346.008',
            'Subdivisi Standar dari Hukum Perdata',
            NULL,
            '346.001 - 346.008 Subdivisi Standar dari Hukum Perdata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":38,"raw_title":"346.001 - 346.008 Subdivisi Standar dari Hukum Perdata"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.02',
            'Juristik Perdata',
            NULL,
            '346.02 Juristik Perdata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.59802 untuk juristik perdata di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":39,"raw_title":"346.02 Juristik Perdata"}]'::jsonb,
            39,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.59802 untuk juristik perdata di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.003',
            'Kamus Hukum Perdata, Ensiklopedia Hukum Perdata, Konkordans Hukum Perdata',
            NULL,
            '346.003 Kamus Hukum Perdata, Ensiklopedia Hukum Perdata, Konkordans Hukum Perdata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":38,"raw_title":"346.003 Kamus Hukum Perdata, Ensiklopedia Hukum Perdata, Konkordans Hukum Perdata"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.03',
            'Delik Hukum',
            NULL,
            '346.03 Delik Hukum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.59803 untuk delik hukum di Indonesia."},{"type":"note","text":"Kealpaan, kelalaian, kecelakaan, tuduhan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":40,"raw_title":"346.03 Delik Hukum"}]'::jsonb,
            40,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.59803 untuk delik hukum di Indonesia.
Kealpaan, kelalaian, kecelakaan, tuduhan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.3 - 346.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.3 - 346.9',
            'Jurisdiksi dan Wilayah Tertentu Hukum Perdata',
            NULL,
            '346.3 - 346.9 Jurisdiksi dan Wilayah Tertentu Hukum Perdata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan pada nomor dasar 346 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: hukum perdata Australia 346.94, hukum perdata Inggris 346.42."},{"type":"note","text":"Tambahkan pada nomor dasar 346 mengikuti 346.01 - 346.09."},{"type":"example","text":"Contoh: hukum perkawinan di Indonesia 345.598016, hukum hak cipta di Indonesia 346.5980482."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":44,"raw_title":"346.3 - 346.9 Jurisdiksi dan Wilayah Tertentu Hukum Perdata"}]'::jsonb,
            44,
            'Tambahkan pada nomor dasar 346 notasi 3 - 9 dari Tabel 2 .
Contoh: hukum perdata Australia 346.94, hukum perdata Inggris 346.42.
Tambahkan pada nomor dasar 346 mengikuti 346.01 - 346.09.
Contoh: hukum perkawinan di Indonesia 345.598016, hukum hak cipta di Indonesia 346.5980482.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.04',
            'Hukum Hak Milik Pribadi, Hukum Kepemilikan Pribadi',
            NULL,
            '346.04 Hukum Hak Milik Pribadi, Hukum Kepemilikan Pribadi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.59804 untuk hukum kepemilikan pribadi dan"},{"type":"note","text":"undang-undang hak milik pribadi di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":41,"raw_title":"346.04 Hukum Hak Milik Pribadi, Hukum Kepemilikan Pribadi"}]'::jsonb,
            41,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.59804 untuk hukum kepemilikan pribadi dan
undang-undang hak milik pribadi di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.005',
            'Terbitan Berseri Hukum Perdata, Terbitan Berkala Hukum Perdata',
            NULL,
            '346.005 Terbitan Berseri Hukum Perdata, Terbitan Berkala Hukum Perdata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Majalah hukum perdata, jurnal hukum perdata, buletin hukum perdata masuk ke kelas ini."},{"type":"note","text":"Hukum Pribadi dan Keluarga"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":38,"raw_title":"346.005 Terbitan Berseri Hukum Perdata, Terbitan Berkala Hukum Perdata"}]'::jsonb,
            38,
            'Majalah hukum perdata, jurnal hukum perdata, buletin hukum perdata masuk ke kelas ini.
Hukum Pribadi dan Keluarga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.05',
            'Hukum Waris, Hukum Warisan',
            NULL,
            '346.05 Hukum Waris, Hukum Warisan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.59805 untuk hukum hak waris dan undang-"},{"type":"note","text":"undang hak waris di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":42,"raw_title":"346.05 Hukum Waris, Hukum Warisan"}]'::jsonb,
            42,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.59805 untuk hukum hak waris dan undang-
undang hak waris di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.06',
            'Hukum Organisasi, Hukum Asosiasi',
            NULL,
            '346.06 Hukum Organisasi, Hukum Asosiasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum perusahaan, hukum korporasi masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.59806 untuk hukum organisasi dan undang-"},{"type":"note","text":"undang organisasi di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":42,"raw_title":"346.06 Hukum Organisasi, Hukum Asosiasi"}]'::jsonb,
            42,
            'Hukum perusahaan, hukum korporasi masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.59806 untuk hukum organisasi dan undang-
undang organisasi di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.07',
            'Hukum Kegiatan Komersial',
            NULL,
            '346.07 Hukum Kegiatan Komersial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.59807untuk hukum kegiatan komersial di"},{"type":"note","text":"Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":43,"raw_title":"346.07 Hukum Kegiatan Komersial"}]'::jsonb,
            43,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.59807untuk hukum kegiatan komersial di
Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.0025',
            'Direktori Hukum Perdata',
            NULL,
            '346.0025 Direktori Hukum Perdata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":38,"raw_title":"346.0025 Direktori Hukum Perdata"}]'::jsonb,
            38,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.082'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.082',
            'Hukum Bank, Hukum Perbankan',
            NULL,
            '346.082 Hukum Bank, Hukum Perbankan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598082 untuk hukum perbankan dan undang-"},{"type":"note","text":"undang perbankan di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":43,"raw_title":"346.082 Hukum Bank, Hukum Perbankan"}]'::jsonb,
            43,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598082 untuk hukum perbankan dan undang-
undang perbankan di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.086'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.086',
            'Hukum Asuransi Perbankan',
            NULL,
            '346.086 Hukum Asuransi Perbankan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598086 untuk hukum asuransi perbankan dan"},{"type":"note","text":"undang-undang asuransi perbankan di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":43,"raw_title":"346.086 Hukum Asuransi Perbankan"}]'::jsonb,
            43,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598086 untuk hukum asuransi perbankan dan
undang-undang asuransi perbankan di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.092',
            'Hukum Investasi',
            NULL,
            '346.092 Hukum Investasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598092 untuk hukum investasi dan undang-"},{"type":"note","text":"undang investasi di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":43,"raw_title":"346.092 Hukum Investasi"}]'::jsonb,
            43,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598092 untuk hukum investasi dan undang-
undang investasi di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.096'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.096',
            'Surat-surat Berharga',
            NULL,
            '346.096 Surat-surat Berharga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598096 untuk surat-surat berharga di"},{"type":"note","text":"Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":44,"raw_title":"346.096 Surat-surat Berharga"}]'::jsonb,
            44,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598096 untuk surat-surat berharga di
Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.598',
            'Hukum Perdata Indonesia',
            NULL,
            '346.598 Hukum Perdata Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum Acara Perdata dan Pengadilan"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":44,"raw_title":"346.598 Hukum Perdata Indonesia"}]'::jsonb,
            44,
            'Hukum Acara Perdata dan Pengadilan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.001',
            'Filsafat dan Teori Hukum Acara Perdata dan Pengadilan',
            NULL,
            '347.001 Filsafat dan Teori Hukum Acara Perdata dan Pengadilan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":45,"raw_title":"347.001 Filsafat dan Teori Hukum Acara Perdata dan Pengadilan"}]'::jsonb,
            45,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.01',
            'Pengadilan',
            NULL,
            '347.01 Pengadilan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Karya komprehensif tentang pengadilan dan lembaga pengadilan masuk ke kelas ini."},{"type":"note","text":"Begitu juga kejaksaan, lembaga pengacara."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59801 untuk pengadilan, kejaksaan, lembaga"},{"type":"note","text":"pengacara di indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":46,"raw_title":"347.01 Pengadilan"}]'::jsonb,
            46,
            'Karya komprehensif tentang pengadilan dan lembaga pengadilan masuk ke kelas ini.
Begitu juga kejaksaan, lembaga pengacara.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59801 untuk pengadilan, kejaksaan, lembaga
pengacara di indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.001 - 347.008'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.001 - 347.008',
            'Subdivisi Standar dari Hukum Acara Perdata dan Pengadilan',
            NULL,
            '347.001 - 347.008 Subdivisi Standar dari Hukum Acara Perdata dan Pengadilan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":45,"raw_title":"347.001 - 347.008 Subdivisi Standar dari Hukum Acara Perdata dan Pengadilan"}]'::jsonb,
            45,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.02',
            'Pengadilan Negeri',
            NULL,
            '347.02 Pengadilan Negeri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59802 untuk pengadilan negeri di indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":46,"raw_title":"347.02 Pengadilan Negeri"}]'::jsonb,
            46,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59802 untuk pengadilan negeri di indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.003',
            'Kamus Hukum Acara Perdata dan Pengadilan, Ensiklopedia Hukum Acara Perdata dan Pengadilan, Konkordans',
            NULL,
            '347.003 Kamus Hukum Acara Perdata dan Pengadilan, Ensiklopedia Hukum Acara Perdata dan Pengadilan, Konkordans',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Hukum Acara Perdata dan Pengadilan"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":45,"raw_title":"347.003 Kamus Hukum Acara Perdata dan Pengadilan, Ensiklopedia Hukum Acara Perdata dan Pengadilan, Konkordans"}]'::jsonb,
            45,
            'Hukum Acara Perdata dan Pengadilan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.03',
            'Pengadilan Tingkat Banding',
            NULL,
            '347.03 Pengadilan Tingkat Banding',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59803 untuk pengadilan tingkat banding di"},{"type":"note","text":"indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":46,"raw_title":"347.03 Pengadilan Tingkat Banding"}]'::jsonb,
            46,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59803 untuk pengadilan tingkat banding di
indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.3 - 347.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.3 - 347.9',
            'Jurisdiksi dan Wilayah Tertentu Hukum Acara Perdata dan Pengadilan',
            NULL,
            '347.3 - 347.9 Jurisdiksi dan Wilayah Tertentu Hukum Acara Perdata dan Pengadilan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan pada nomor dasar 347 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: hukum acara perdata Australia 347.94, hukum acara perdata Inggris 347.42."},{"type":"note","text":"Tambahkan pada nomor dasar 347 mengikuti 347.01 - 347.09."},{"type":"example","text":"Contoh: pengadilan di Indonesia 347.59801, arbitrase di Indonesia 347.59809."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":49,"raw_title":"347.3 - 347.9 Jurisdiksi dan Wilayah Tertentu Hukum Acara Perdata dan Pengadilan"}]'::jsonb,
            49,
            'Tambahkan pada nomor dasar 347 notasi 3 - 9 dari Tabel 2 .
Contoh: hukum acara perdata Australia 347.94, hukum acara perdata Inggris 347.42.
Tambahkan pada nomor dasar 347 mengikuti 347.01 - 347.09.
Contoh: pengadilan di Indonesia 347.59801, arbitrase di Indonesia 347.59809.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.005',
            'Terbitan Berseri Hukum Acara Perdata dan Pengadilan, Terbitan Berkala Hukum Acara Perdata dan Pengadilan',
            NULL,
            '347.005 Terbitan Berseri Hukum Acara Perdata dan Pengadilan, Terbitan Berkala Hukum Acara Perdata dan Pengadilan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Majalah hukum acara perdata dan pengadilan, jurnal hukum acara perdata dan pengadilan, buletin hukum acara perdata dan"},{"type":"note","text":"pengadilan masuk ke kelas ini."},{"type":"note","text":"Pengadilan"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":45,"raw_title":"347.005 Terbitan Berseri Hukum Acara Perdata dan Pengadilan, Terbitan Berkala Hukum Acara Perdata dan Pengadilan"}]'::jsonb,
            45,
            'Majalah hukum acara perdata dan pengadilan, jurnal hukum acara perdata dan pengadilan, buletin hukum acara perdata dan
pengadilan masuk ke kelas ini.
Pengadilan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.05',
            'Prosedur Hukum Perdata',
            NULL,
            '347.05 Prosedur Hukum Perdata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59805 untuk prosedur hukum perdata di"},{"type":"note","text":"indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":47,"raw_title":"347.05 Prosedur Hukum Perdata"}]'::jsonb,
            47,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59805 untuk prosedur hukum perdata di
indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.06',
            'Barang Bukti Perdata',
            NULL,
            '347.06 Barang Bukti Perdata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59806 untuk barang bukti perdata di indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":47,"raw_title":"347.06 Barang Bukti Perdata"}]'::jsonb,
            47,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59806 untuk barang bukti perdata di indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.07',
            'Sidang Perdata, Prosedur Pengadilan Perdata',
            NULL,
            '347.07 Sidang Perdata, Prosedur Pengadilan Perdata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59807 untuk sidang perdata di indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":48,"raw_title":"347.07 Sidang Perdata, Prosedur Pengadilan Perdata"}]'::jsonb,
            48,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59807 untuk sidang perdata di indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.08',
            'Banding',
            NULL,
            '347.08 Banding',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59808 untuk peninjauan kembali di indonesia."},{"type":"note","text":"Keputusan banding, pengajuan banding, peninjauan kembali/PK masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":48,"raw_title":"347.08 Banding"}]'::jsonb,
            48,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59808 untuk peninjauan kembali di indonesia.
Keputusan banding, pengajuan banding, peninjauan kembali/PK masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.09',
            'Arbitrase, Konsiliasi, Mediasi',
            NULL,
            '347.09 Arbitrase, Konsiliasi, Mediasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59809 untuk arbitrase, konsiliasi, mediasi di"},{"type":"note","text":"indonesia."},{"type":"note","text":"Badan arbitrase masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":48,"raw_title":"347.09 Arbitrase, Konsiliasi, Mediasi"}]'::jsonb,
            48,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.59809 untuk arbitrase, konsiliasi, mediasi di
indonesia.
Badan arbitrase masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.0025',
            'Direktori Hukum Acara Perdata dan Pengadilan',
            NULL,
            '347.0025 Direktori Hukum Acara Perdata dan Pengadilan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":45,"raw_title":"347.0025 Direktori Hukum Acara Perdata dan Pengadilan"}]'::jsonb,
            45,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.598',
            'Hukum Acara Perdata Indonesia',
            NULL,
            '347.598 Hukum Acara Perdata Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Kitab Undang-Undang Hukum Perdata/KUH Perdata masuk ke kelas ini."},{"type":"note","text":"Perundang-undangan, Regulasi, Perkara"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":49,"raw_title":"347.598 Hukum Acara Perdata Indonesia"}]'::jsonb,
            49,
            'Kitab Undang-Undang Hukum Perdata/KUH Perdata masuk ke kelas ini.
Perundang-undangan, Regulasi, Perkara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '349.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '349.2',
            'Perundang-undangan Antara Pemerintahan dari Organisasi Regional',
            NULL,
            '349.2 Perundang-undangan Antara Pemerintahan dari Organisasi Regional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '349' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan pada nmor dasar 349.2 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kumpulan perundang-undangan Uni Eropa 349.24, kumpulan perundang-undangan negara-negara ASEAN 349.259."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":52,"raw_title":"349.2 Perundang-undangan Antara Pemerintahan dari Organisasi Regional"}]'::jsonb,
            52,
            'Tambahkan pada nmor dasar 349.2 notasi 3 - 9 dari Tabel 2 .
Contoh: kumpulan perundang-undangan Uni Eropa 349.24, kumpulan perundang-undangan negara-negara ASEAN 349.259.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '349.4 - 349.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '349.4 - 349.9',
            'Jurisdiksi dan Wilayah Tertentu tentang Hukum',
            NULL,
            '349.4 - 349.9 Jurisdiksi dan Wilayah Tertentu tentang Hukum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '349' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Tambahkan pada nomor dasar 349 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: hukum dan undang-undang di Malaysia 349.5951, hukum dan undang-undang di Kalifornia Amerika Serikat 349.794."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":52,"raw_title":"349.4 - 349.9 Jurisdiksi dan Wilayah Tertentu tentang Hukum"}]'::jsonb,
            52,
            'Tambahkan pada nomor dasar 349 notasi 4 - 9 dari Tabel 2 .
Contoh: hukum dan undang-undang di Malaysia 349.5951, hukum dan undang-undang di Kalifornia Amerika Serikat 349.794.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '349.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '349.598',
            'Hukum di Indonesia',
            NULL,
            '349.598 Hukum di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '349' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Karya komprehensif tentang hukum dan peraturan pemerintah masuk ke kelas ini."},{"type":"note","text":"Begitu juga keputusan dan ketetapan MPR/TAP MPR, peraturan pemerintah pengganti undang-undang/perpu, peraturan"},{"type":"note","text":"pemerintah/PP, keputusan presiden/kepres, peraturan menteri/permen, peraturan gubernur/pergub, peraturan walikota/perwali,"},{"type":"note","text":"peraturan-peraturan daerah/perda."},{"type":"exclusion_note","text":"Jangan digunakan untuk Undang-Undang Dasar Republik Indonesia; kelaskan di 342.59802."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":52,"raw_title":"349.598 Hukum di Indonesia"}]'::jsonb,
            52,
            'Karya komprehensif tentang hukum dan peraturan pemerintah masuk ke kelas ini.
Begitu juga keputusan dan ketetapan MPR/TAP MPR, peraturan pemerintah pengganti undang-undang/perpu, peraturan
pemerintah/PP, keputusan presiden/kepres, peraturan menteri/permen, peraturan gubernur/pergub, peraturan walikota/perwali,
peraturan-peraturan daerah/perda.
Jangan digunakan untuk Undang-Undang Dasar Republik Indonesia; kelaskan di 342.59802.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.052'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.052',
            'Investigasi Kriminal, Penyelidikan Kriminal',
            NULL,
            '345.052 Investigasi Kriminal, Penyelidikan Kriminal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.598052 untuk penyelidikan kriminal di"},{"type":"note","text":"Indonesia."},{"type":"note","text":"Pengusutan perkara kriminal, penyidikan perkara kriminal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":35,"raw_title":"345.052 Investigasi Kriminal, Penyelidikan Kriminal"}]'::jsonb,
            35,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.598052 untuk penyelidikan kriminal di
Indonesia.
Pengusutan perkara kriminal, penyidikan perkara kriminal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.056'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.056',
            'Hak-Hak Tersangka',
            NULL,
            '345.056 Hak-Hak Tersangka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.598056 untuk hak-hak tersangka di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":36,"raw_title":"345.056 Hak-Hak Tersangka"}]'::jsonb,
            36,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.598056 untuk hak-hak tersangka di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.077'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.077',
            'Keputusan Pengadilan Pidana, Vonis Hukum Pidana',
            NULL,
            '345.077 Keputusan Pengadilan Pidana, Vonis Hukum Pidana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.598077 untuk vonis hukum pidana di Indonesia."},{"type":"note","text":"Pengampunan, rehabilitasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":36,"raw_title":"345.077 Keputusan Pengadilan Pidana, Vonis Hukum Pidana"}]'::jsonb,
            36,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.598077 untuk vonis hukum pidana di Indonesia.
Pengampunan, rehabilitasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.0527'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.0527',
            'Penahanan Tersangka',
            NULL,
            '345.0527 Penahanan Tersangka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345.052' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.5980527 untuk penahanan tersangka di"},{"type":"note","text":"Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":35,"raw_title":"345.0527 Penahanan Tersangka"}]'::jsonb,
            35,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.5980527 untuk penahanan tersangka di
Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.0752'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.0752',
            'Juri Pengadilan Pidana',
            NULL,
            '345.0752 Juri Pengadilan Pidana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":36,"raw_title":"345.0752 Juri Pengadilan Pidana"}]'::jsonb,
            36,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.0773'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.0773',
            'Hukuman Mati, Vonis Mati',
            NULL,
            '345.0773 Hukuman Mati, Vonis Mati',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345.077' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.5980773 untuk hukuman mati di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":37,"raw_title":"345.0773 Hukuman Mati, Vonis Mati"}]'::jsonb,
            37,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.5980773 untuk hukuman mati di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '345.02523'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '345.02523',
            '(bukan 345.023641523).',
            NULL,
            '345.02523 (bukan 345.023641523).',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '345.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.598023 - 345.598028 untuk hukum kejahatan"},{"type":"note","text":"tertentu dan undang-undang tindak pidana tertentu di Indonesia."},{"type":"example","text":"Contoh: hukum terorisme di Indonesia 345.59802317, undang-undang tindak pidana korupsi di Indonesia 345.59802323."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":34,"raw_title":"345.02523 (bukan 345.023641523)."}]'::jsonb,
            34,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 345.598023 - 345.598028 untuk hukum kejahatan
tertentu dan undang-undang tindak pidana tertentu di Indonesia.
Contoh: hukum terorisme di Indonesia 345.59802317, undang-undang tindak pidana korupsi di Indonesia 345.59802323.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.012'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.012',
            'Hukum Pribadi',
            NULL,
            '346.012 Hukum Pribadi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598012 untuk hukum pribadi di indonesia."},{"type":"note","text":"Hukum kapasitas dan status pribadi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":39,"raw_title":"346.012 Hukum Pribadi"}]'::jsonb,
            39,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598012 untuk hukum pribadi di indonesia.
Hukum kapasitas dan status pribadi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.015'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.015',
            'Hukum Keluarga',
            NULL,
            '346.015 Hukum Keluarga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598015 untuk hukum keluarga dan undang-"},{"type":"note","text":"undang keluarga di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":39,"raw_title":"346.015 Hukum Keluarga"}]'::jsonb,
            39,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598015 untuk hukum keluarga dan undang-
undang keluarga di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.016'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.016',
            'Hukum Pernikahan, Hukum Perkawinan',
            NULL,
            '346.016 Hukum Pernikahan, Hukum Perkawinan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598016 untuk hukum perkawinan dan undang-"},{"type":"note","text":"undang perkawinan di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":39,"raw_title":"346.016 Hukum Pernikahan, Hukum Perkawinan"}]'::jsonb,
            39,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598016 untuk hukum perkawinan dan undang-
undang perkawinan di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.022',
            'Hukum Kontrak, Liabilitas, Jaminan Hukum',
            NULL,
            '346.022 Hukum Kontrak, Liabilitas, Jaminan Hukum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598022 untuk hukum kontrak di Indonesia."},{"type":"note","text":"Karya komprehensif tentang jaminan hukum masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":40,"raw_title":"346.022 Hukum Kontrak, Liabilitas, Jaminan Hukum"}]'::jsonb,
            40,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598022 untuk hukum kontrak di Indonesia.
Karya komprehensif tentang jaminan hukum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.029'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.029',
            'Agen Hukum, Lembaga Hukum',
            NULL,
            '346.029 Agen Hukum, Lembaga Hukum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598029 untuk lembaga hukum di Indonesia."},{"type":"note","text":"Lembaga bantuan hukum/LBH masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":40,"raw_title":"346.029 Agen Hukum, Lembaga Hukum"}]'::jsonb,
            40,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598029 untuk lembaga hukum di Indonesia.
Lembaga bantuan hukum/LBH masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.033'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.033',
            'Malapraktik',
            NULL,
            '346.033 Malapraktik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598033 untuk hukum malpraktik dan undang-"},{"type":"note","text":"undang malpraktik di Indonesia."},{"type":"note","text":"Kesalahan tindakan medis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":40,"raw_title":"346.033 Malapraktik"}]'::jsonb,
            40,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598033 untuk hukum malpraktik dan undang-
undang malpraktik di Indonesia.
Kesalahan tindakan medis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.044'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.044',
            'Hukum Pengawasan dan Regulasi Pemerintah Tentang Properti',
            NULL,
            '346.044 Hukum Pengawasan dan Regulasi Pemerintah Tentang Properti',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Undang-undang pertanahan, undang-undang agraria, undang-undang kepemilikan tanah masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598044 untuk hukum pengawasan properti,"},{"type":"note","text":"undang-undang pengawasan properti, hukum pertanahan, undang-undang pertanahan, hukum agraria, undang-undang agraria, hukum"},{"type":"note","text":"kepemilikan tanah, undang-undang kepemilikan tanah di indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":41,"raw_title":"346.044 Hukum Pengawasan dan Regulasi Pemerintah Tentang Properti"}]'::jsonb,
            41,
            'Undang-undang pertanahan, undang-undang agraria, undang-undang kepemilikan tanah masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598044 untuk hukum pengawasan properti,
undang-undang pengawasan properti, hukum pertanahan, undang-undang pertanahan, hukum agraria, undang-undang agraria, hukum
kepemilikan tanah, undang-undang kepemilikan tanah di indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.052'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.052',
            'Hukum Suksesi',
            NULL,
            '346.052 Hukum Suksesi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598052 untuk hukum suksesi di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":42,"raw_title":"346.052 Hukum Suksesi"}]'::jsonb,
            42,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598052 untuk hukum suksesi di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.054'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.054',
            'Surat Waris, Surat Wasiat',
            NULL,
            '346.054 Surat Waris, Surat Wasiat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598054 untuk surat wasiat di Indonesia."},{"type":"note","text":"Karya komprehensif tentang surat wasiat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":42,"raw_title":"346.054 Surat Waris, Surat Wasiat"}]'::jsonb,
            42,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.598054 untuk surat wasiat di Indonesia.
Karya komprehensif tentang surat wasiat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.0178'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.0178',
            'Hukum Adopsi Anak',
            NULL,
            '346.0178 Hukum Adopsi Anak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.5980178 untuk hukum adopsi anak dan"},{"type":"note","text":"undang-undang adopsi anak di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":39,"raw_title":"346.0178 Hukum Adopsi Anak"}]'::jsonb,
            39,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.5980178 untuk hukum adopsi anak dan
undang-undang adopsi anak di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.0482'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.0482',
            'Hukum Hak Cipta',
            NULL,
            '346.0482 Hukum Hak Cipta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.5980482 untuk hukum hak cipta dan undang-"},{"type":"note","text":"undang hak cipta di Indonesia."},{"type":"note","text":"Undang-undang hak cipta, Undang-Undang Hak Atas Karya Intelektual/UU HAKI masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":41,"raw_title":"346.0482 Hukum Hak Cipta"}]'::jsonb,
            41,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.5980482 untuk hukum hak cipta dan undang-
undang hak cipta di Indonesia.
Undang-undang hak cipta, Undang-Undang Hak Atas Karya Intelektual/UU HAKI masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.0486'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.0486',
            'Hukum Hak Paten',
            NULL,
            '346.0486 Hukum Hak Paten',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.5980486 untuk hukum hak paten dan undang-"},{"type":"note","text":"undang hak paten di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":41,"raw_title":"346.0486 Hukum Hak Paten"}]'::jsonb,
            41,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.5980486 untuk hukum hak paten dan undang-
undang hak paten di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.0488'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.0488',
            'Hukum Merk Dagang',
            NULL,
            '346.0488 Hukum Merk Dagang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346.04' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.5980488 untuk hukum merk dagang dan"},{"type":"note","text":"undang-undang merk dagang di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":42,"raw_title":"346.0488 Hukum Merk Dagang"}]'::jsonb,
            42,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.5980488 untuk hukum merk dagang dan
undang-undang merk dagang di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '346.0668'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '346.0668',
            'Hukum Koperasi',
            NULL,
            '346.0668 Hukum Koperasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '346.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.5980668 untuk hukum koperasi dan undang-"},{"type":"note","text":"undang koperasi di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":43,"raw_title":"346.0668 Hukum Koperasi"}]'::jsonb,
            43,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 346.5980668 untuk hukum koperasi dan undang-
undang koperasi di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.014'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.014',
            'Hakim, Kehakiman',
            NULL,
            '347.014 Hakim, Kehakiman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.598014 untuk kehakiman di indonesia."},{"type":"exclusion_note","text":"Jangan digunakan untuk menteri kehakiman; kelaskan di 348.05."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":46,"raw_title":"347.014 Hakim, Kehakiman"}]'::jsonb,
            46,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.598014 untuk kehakiman di indonesia.
Jangan digunakan untuk menteri kehakiman; kelaskan di 348.05.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.016'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.016',
            'Petugas Hukum Lainnya, Penegak Hukum Lainnya',
            NULL,
            '347.016 Petugas Hukum Lainnya, Penegak Hukum Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Jaksa, penyidik, notaris masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":46,"raw_title":"347.016 Petugas Hukum Lainnya, Penegak Hukum Lainnya"}]'::jsonb,
            46,
            'Jaksa, penyidik, notaris masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.035'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.035',
            'Pengadilan Tinggi',
            NULL,
            '347.035 Pengadilan Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347.03' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.598035 untuk pengadilan tinggi di indonesia."},{"type":"note","text":"Pengadilan Tata Usaha Negara/PTUN masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":47,"raw_title":"347.035 Pengadilan Tinggi"}]'::jsonb,
            47,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.598035 untuk pengadilan tinggi di indonesia.
Pengadilan Tata Usaha Negara/PTUN masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.052'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.052',
            'Advokasi, Pembelaan',
            NULL,
            '347.052 Advokasi, Pembelaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347.05' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.598052 untuk pembelaan perdata di indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":47,"raw_title":"347.052 Advokasi, Pembelaan"}]'::jsonb,
            47,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.598052 untuk pembelaan perdata di indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.066'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.066',
            'Saksi dalam Kasus Perdata',
            NULL,
            '347.066 Saksi dalam Kasus Perdata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347.06' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.598066 untuk saksi dalam kasus perdata di"},{"type":"note","text":"indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":47,"raw_title":"347.066 Saksi dalam Kasus Perdata"}]'::jsonb,
            47,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.598066 untuk saksi dalam kasus perdata di
indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.077'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.077',
            'Keputusan Pengadilan Perdata, Vonis Hukum Perdata',
            NULL,
            '347.077 Keputusan Pengadilan Perdata, Vonis Hukum Perdata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.598077 untuk vonis hukum perdata di"},{"type":"note","text":"indonesia."}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":48,"raw_title":"347.077 Keputusan Pengadilan Perdata, Vonis Hukum Perdata"}]'::jsonb,
            48,
            'Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 2 halaman 553 - 558: gunakan 347.598077 untuk vonis hukum perdata di
indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '347.0752'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '347.0752',
            'Juri Pengadilan Perdata',
            NULL,
            '347.0752 Juri Pengadilan Perdata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '347.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hukum"}]'::jsonb,
            '[{"file":"Kelas 340-349.pdf","page":48,"raw_title":"347.0752 Juri Pengadilan Perdata"}]'::jsonb,
            48,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 345–349 (Hukum Pidana, Acara & Hukum Wilayah Tertentu) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
